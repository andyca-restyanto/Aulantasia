/*
 * Merekam semua shader yang dipakai versi web ke web/shaders.json.gz, yang disusun web/shader_warmup.js di awal game.
 *
 * Pemakaian: node tools/web_shaders/record.mjs <folder build web> [--only=teks] [--jobs=4]
 * Build-nya hasil tools/export_web_demo.py. Beberapa Chrome membuka semua peta dan arena, dan tiap program WebGL dicatat.
 * Jalankan lagi setelah mengubah shader, bahan, atau cahaya; daftar yang usang tidak merusak game, hanya kurang cepat.
 */
import fs from 'node:fs';
import http from 'node:http';
import os from 'node:os';
import path from 'node:path';
import zlib from 'node:zlib';
import { spawn } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(HERE, '../..');
const CHROME = process.env.CHROME || 'C:/Program Files/Google/Chrome/Application/chrome.exe';
const MAIN_SCENE = 'res://scenes/ui/TitleScreen.tscn';
// Panjangnya harus sama dengan MAIN_SCENE karena ditimpa langsung di pck.
const RECORD_SCENE = 'res://web_shaders/recording.tscn';
// Yang langsung terlihat di sini disusun sebelum game mulai (`group` 0); sisanya sambil bermain, menurut urutan
// daftar ini lalu urutan chapter.
const START = ['res://scenes/ui/TitleScreen.tscn', 'res://scenes/world/RaidenHouseInterior.tscn',
	'res://scenes/world/IshwaraPeaceful.tscn'];
const EARLY = ['battle', 'res://scenes/world/WorldMap.tscn', 'res://scenes/world/OakhavenPort.tscn',
	'res://scenes/world/IshwaraGate.tscn', 'res://scenes/world/NorthForestPath.tscn'];
// Teks shadernya sama di semua backend, tetapi Vulkan menyusunnya jauh lebih cepat daripada D3D11.
const ANGLE = 'vulkan';
const LIMIT_MS = 25 * 60 * 1000;

const options = Object.fromEntries(process.argv.slice(3).map((text) => text.replace(/^--/, '').split('=')));
const build = path.resolve(process.argv[2] || path.join(ROOT, 'build_web_demo'));
const sleep = (ms) => new Promise((done) => { setTimeout(done, ms); });

function listScenes() {
	const found = [];
	for (const folder of ['scenes/world', 'scenes/castle', 'scenes/battle']) {
		for (const name of fs.readdirSync(path.join(ROOT, folder), { recursive: true })) {
			const file = `${folder}/${name.replaceAll('\\', '/')}`;
			if (file.endsWith('.tscn') && !/\/(props|effects|backdrops|chapter6)\/|BattleArena\.tscn|BattleUnit|WarBattle(Frostgate|Vaelen|Misstown)/.test(file)) {
				found.push(file);
			}
		}
	}
	const texts = new Map(found.map((file) => [`res://${file}`, fs.readFileSync(path.join(ROOT, file), 'utf8')]));
	texts.set('res://scenes/battle/WarBattleArena.tscn', 'WorldEnvironment');
	// Peta utuh saja: punya WorldEnvironment sendiri atau mewarisi scene yang punya.
	const isMap = (id) => {
		const text = texts.get(id);
		if (text === undefined) {
			return false;
		}
		if (text.includes('type="WorldEnvironment"') || text === 'WorldEnvironment') {
			return true;
		}
		const root = /\[node name="[^"]*" instance=ExtResource\("([^"]+)"\)\]/.exec(text);
		const base = root && new RegExp(`path="([^"]+)" id="${root[1]}"`).exec(text);
		return Boolean(base) && isMap(base[1]);
	};
	const maps = [...texts.keys()].filter(isMap).sort((a, b) => getChapter(a) - getChapter(b) || a.localeCompare(b));
	const first = [...START, ...EARLY];
	return [...first, ...maps.filter((id) => !first.includes(id))];
}

function getChapter(id) {
	return id.includes('/castle/') ? 3 : Number(/chapter(\d)/.exec(id)?.[1] || 1);
}

// Dijalankan di halaman sebelum mesin game dimuat.
function hookPage() {
	const seen = window.recorded = new Map();
	let scene = '';
	let isLater = false;
	const log = console.log;
	console.log = (...parts) => {
		if (String(parts[0]).startsWith('REKAM res:') || parts[0] === 'REKAM battle') {
			scene = parts[0].slice(6);
			isLater = false;
		}
		isLater ||= parts[0] === 'REKAM nanti';
		log(...parts);
	};
	const getContext = HTMLCanvasElement.prototype.getContext;
	HTMLCanvasElement.prototype.getContext = function (type, attributes) {
		if (this.id === 'canvas' && !window.contextAttributes) {
			window.contextAttributes = attributes;
			log(`ATRIBUT ${JSON.stringify(attributes)}`);
		}
		return getContext.call(this, type, attributes);
	};
	const gl = WebGL2RenderingContext.prototype;
	const { attachShader, transformFeedbackVaryings, linkProgram, bindAttribLocation } = gl;
	gl.attachShader = function (program, shader) {
		(program.stages ||= []).push(shader);
		attachShader.call(this, program, shader);
	};
	gl.transformFeedbackVaryings = function (program, varyings, mode) {
		Object.assign(program, { varyings, mode });
		transformFeedbackVaryings.call(this, program, varyings, mode);
	};
	gl.bindAttribLocation = function (program, index, name) {
		log('PERINGATAN bindAttribLocation dipakai');
		bindAttribLocation.call(this, program, index, name);
	};
	gl.linkProgram = function (program) {
		const read = (type) => this.getShaderSource(program.stages.find((shader) => this.getShaderParameter(shader, this.SHADER_TYPE) === type));
		const item = [read(this.VERTEX_SHADER), read(this.FRAGMENT_SHADER), program.varyings || [], program.mode || 0];
		const key = JSON.stringify(item);
		if (!seen.has(key)) {
			seen.set(key, [...item, scene, isLater]);
		}
		linkProgram.call(this, program);
	};
}

function serve(scenes, port, state) {
	let page = fs.readFileSync(path.join(build, 'index.html'), 'utf8')
		.replace(/<script id="shader-warmup[\s\S]*?<\/script>/g, '')
		.replace('<head>', `<head><script>(${hookPage})()</script>`)
		.replace('"args":[]', `"args":${JSON.stringify(['--', `--scenes=${scenes.join(',')}`])}`);
	const call = 'engine.startGame({';
	if (page.split(call).length !== 2) {
		throw new Error('index.html tidak dikenal.');
	}
	page = page.replace('const engine = new Engine(GODOT_CONFIG);', `const engine = new Engine(GODOT_CONFIG);
const startGame = engine.startGame;
engine.startGame = async function (override) {
	for (const name of ['record.gd', 'recording.tscn']) {
		await engine.preloadFile(await (await fetch('/record/' + name)).arrayBuffer(), '/web_shaders/' + name);
	}
	return startGame.call(engine, override);
};`);
	const files = {
		'/': page,
		'/index.pck': state.pck,
		'/record/record.gd': fs.readFileSync(path.join(HERE, 'record.gd')),
		'/record/recording.tscn': '[gd_scene load_steps=2 format=3]\n\n[ext_resource type="Script" path="res://web_shaders/record.gd" id="1"]\n\n[node name="Record" type="Node"]\nscript = ExtResource("1")\n',
	};
	const types = { '.js': 'text/javascript', '.wasm': 'application/wasm' };
	const server = http.createServer((request, response) => {
		const url = request.url.split('?')[0];
		if (request.method === 'POST') {
			const parts = [];
			request.on('data', (part) => parts.push(part));
			request.on('end', () => {
				state.results.push(JSON.parse(Buffer.concat(parts)));
				response.end();
			});
			return;
		}
		const content = files[url] ?? (fs.existsSync(path.join(build, url)) ? fs.readFileSync(path.join(build, url)) : null);
		response.statusCode = content === null ? 404 : 200;
		response.setHeader('content-type', url === '/' ? 'text/html' : types[path.extname(url)] || 'application/octet-stream');
		response.end(content);
	});
	return new Promise((done) => { server.listen(port, '127.0.0.1', () => done(server)); });
}

async function record(scenes, index, state) {
	const port = 8300 + index;
	const server = await serve(scenes, port, state);
	const profile = fs.mkdtempSync(path.join(os.tmpdir(), 'rekam_shader_'));
	const chrome = spawn(CHROME, ['--headless=new', `--remote-debugging-port=${port + 100}`, `--user-data-dir=${profile}`,
		'--no-first-run', '--mute-audio', '--disable-gpu-vsync', '--disable-frame-rate-limit', '--window-size=480,270',
		`--use-angle=${ANGLE}`, 'about:blank']);
	try {
		let target = null;
		for (let attempt = 0; attempt < 60 && !target; attempt += 1) {
			await sleep(250);
			target = await fetch(`http://127.0.0.1:${port + 100}/json`).then((response) => response.json())
				.then((list) => list.find((item) => item.type === 'page')).catch(() => null);
		}
		const socket = new WebSocket(target.webSocketDebuggerUrl);
		await new Promise((done) => { socket.onopen = done; });
		let id = 0;
		const send = (method, params = {}) => socket.send(JSON.stringify({ id: id += 1, method, params }));
		const begin = Date.now();
		let isDone = false;
		socket.onmessage = (event) => {
			const message = JSON.parse(event.data);
			let text = '';
			if (message.method === 'Runtime.consoleAPICalled') {
				text = message.params.args.map((part) => part.value ?? part.description).join(' ');
			} else if (message.method === 'Runtime.exceptionThrown') {
				text = `GAGAL ${message.params.exceptionDetails.exception?.description}`;
			}
			isDone ||= text.startsWith('REKAM SELESAI');
			if (/^(REKAM res|REKAM b|REKAM S|GAGAL|ATRIBUT|PERINGATAN|SCRIPT ERROR|ERROR)/.test(text)) {
				console.log(`[${index}] ${((Date.now() - begin) / 1000).toFixed(0)}s ${text.slice(0, 300)}`);
			}
		};
		send('Runtime.enable');
		send('Page.enable');
		send('Page.navigate', { url: `http://127.0.0.1:${port}/` });
		while (!isDone && Date.now() - begin < LIMIT_MS) {
			await sleep(300);
		}
		if (!isDone) {
			throw new Error(`Chrome ${index} tidak selesai.`);
		}
		const before = state.results.length;
		send('Runtime.evaluate', { expression: "fetch('/', { method: 'POST', body: JSON.stringify([...recorded.values()]) })" });
		while (state.results.length === before) {
			await sleep(200);
		}
		send('Browser.close');
		await sleep(1500);
	} finally {
		chrome.kill();
		server.close();
		server.closeAllConnections();
		await sleep(500);
		fs.rmSync(profile, { recursive: true, force: true, maxRetries: 5, retryDelay: 500 });
	}
}

function write(results, order) {
	const position = new Map(order.map((scene, index) => [scene, index]));
	const merged = new Map();
	for (const [vertex, fragment, varyings, mode, scene, isLater] of results.flat()) {
		const key = JSON.stringify([vertex, fragment, varyings, mode]);
		const at = (position.get(scene) ?? 0) + (isLater ? START.length : 0);
		if (!merged.has(key) || merged.get(key).at > at) {
			merged.set(key, { vertex, fragment, varyings, mode, at });
		}
	}
	const programs = [...merged.values()].sort((a, b) => a.at - b.at);
	const lines = new Map();
	const sources = new Map();
	const getId = (map, key) => {
		if (!map.has(key)) {
			map.set(key, map.size);
		}
		return map.get(key);
	};
	const rows = programs.map(({ vertex, fragment, varyings, mode, at }) => [
		getId(sources, vertex), getId(sources, fragment), varyings, mode, at < START.length ? 0 : 1]);
	const data = { sources: [...sources.keys()].map((source) => source.split('\n').map((line) => getId(lines, line))), programs: rows };
	data.lines = [...lines.keys()];
	const output = path.resolve(options.out || path.join(ROOT, 'web/shaders.json.gz'));
	fs.writeFileSync(output, zlib.gzipSync(JSON.stringify(data), { level: 9 }));
	console.log(`${programs.length} program (${rows.filter((row) => row[4] === 0).length} di awal), ${sources.size} sumber, ${(fs.statSync(output).size / 1024).toFixed(0)} KB: ${output}`);
}

const order = listScenes();
const scenes = order.filter((scene) => !options.only || scene.includes(options.only) || START.includes(scene));
const pck = fs.readFileSync(path.join(build, 'index.pck'));
const setting = pck.indexOf('application/run/main_scene');
const start = pck.indexOf(MAIN_SCENE, setting);
if (setting < 0 || start < 0 || start - setting > 80) {
	throw new Error('Scene utama tidak ditemukan di index.pck.');
}
pck.write(RECORD_SCENE, start);
const jobs = Math.min(Number(options.jobs || 4), scenes.length);
const state = { pck, results: [] };
console.log(`${scenes.length} scene, ${jobs} Chrome`);
await Promise.all(Array.from({ length: jobs }, (_, index) => record(
	scenes.filter((_scene, position) => position % jobs === index), index, state)));
write(state.results, order);
