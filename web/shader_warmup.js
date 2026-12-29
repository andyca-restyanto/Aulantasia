/*
 * Menyusun shader game sebelum Godot membutuhkannya, supaya peta tidak membeku saat pertama kali dibuka.
 *
 * Godot menyusun shader satu per satu tepat saat dipakai, dan di browser itu menghentikan game. Di sini shader yang
 * sama (daftarnya direkam tools/web_shaders/record.mjs) disusun lebih dulu secara paralel di canvas yang akan dipakai
 * Godot. Saat Godot meminta sebuah program yang sudah ada, ia menerima hasil jadinya. Shader yang tidak ada di daftar
 * tetap disusun seperti biasa, jadi daftar yang usang tidak merusak apa pun.
 */
const ShaderWarmup = (function () {
	const IN_FLIGHT_LOADING = Math.max(2, Math.min(8, (navigator.hardwareConcurrency || 4) - 2));
	const IN_FLIGHT_PLAYING = 2;
	const POLL_MS = 30;
	// Setelah selama ini game tetap dimulai; yang belum jadi disusun saat dipakai, seperti biasa.
	const LONGEST_WAIT_MS = 180000;
	const SKIPPED_EXTENSIONS = /lose_context|debug|WEBGL_polygon_mode/;
	// Metode yang menerima program sebagai argumen pertama.
	const PROGRAM_METHODS = [
		'useProgram', 'getProgramParameter', 'getProgramInfoLog', 'getUniformLocation', 'getUniformBlockIndex',
		'uniformBlockBinding', 'getActiveUniform', 'getActiveUniforms', 'getActiveUniformBlockParameter',
		'getActiveUniformBlockName', 'getAttribLocation', 'getActiveAttrib', 'getUniformIndices', 'getUniform',
		'getTransformFeedbackVarying', 'getFragDataLocation', 'getUniformSubroutineIndex'];

	let gl = null;
	let parallel = null;
	let entries = [];
	let isPlaying = false;
	let inFlight = [];
	let nextIndex = 0;
	// Teks shader ke nomornya, supaya teks yang besar hanya disimpan sekali.
	const sourceIds = new Map();
	const byKey = new Map();
	const stats = { reused: 0, missed: 0 };

	// --- Daftar shader ---

	async function read(url) {
		const response = await fetch(url);
		if (!response.ok) {
			throw new Error(`${url}: ${response.status}`);
		}
		let content = new Uint8Array(await response.arrayBuffer());
		// Sebagian server sudah membukanya lewat Content-Encoding.
		if (content[0] === 0x1f && content[1] === 0x8b) {
			const stream = new Blob([content]).stream().pipeThrough(new DecompressionStream('gzip'));
			content = await new Response(stream).arrayBuffer();
		}
		const data = JSON.parse(new TextDecoder().decode(content));
		const sources = data.sources.map((lines) => lines.map((index) => data.lines[index]).join('\n'));
		sources.forEach((source, id) => sourceIds.set(source, id));
		return data.programs.map(([vertexId, fragmentId, varyings, mode, group]) => ({
			key: getKey(vertexId, fragmentId, varyings), vertex: sources[vertexId], fragment: sources[fragmentId],
			varyings, mode, group, program: null, isReady: false }));
	}

	function getKey(vertexId, fragmentId, varyings) {
		return `${vertexId} ${fragmentId} ${(varyings || []).join()}`;
	}

	// --- Penyusunan di awal ---

	function submit(entry) {
		const program = native.createProgram.call(gl);
		for (const [type, source] of [[gl.VERTEX_SHADER, entry.vertex], [gl.FRAGMENT_SHADER, entry.fragment]]) {
			const shader = native.createShader.call(gl, type);
			native.shaderSource.call(gl, shader, source);
			native.compileShader.call(gl, shader);
			native.attachShader.call(gl, program, shader);
			// Baru benar-benar dihapus bersama programnya.
			native.deleteShader.call(gl, shader);
		}
		if (entry.varyings.length > 0) {
			native.transformFeedbackVaryings.call(gl, program, entry.varyings, entry.mode);
		}
		native.linkProgram.call(gl, program);
		entry.program = program;
		inFlight.push(entry);
	}

	function pump() {
		if (gl.isContextLost()) {
			return;
		}
		inFlight = inFlight.filter((entry) => {
			// `program` kosong berarti sudah diambil Godot.
			entry.isReady = entry.program === null || !parallel
				|| native.getProgramParameter.call(gl, entry.program, parallel.COMPLETION_STATUS_KHR);
			return !entry.isReady;
		});
		// Tanpa penyusunan paralel, menyusun di tengah permainan justru membuat game tersendat.
		const limit = isPlaying ? (parallel ? IN_FLIGHT_PLAYING : 0) : IN_FLIGHT_LOADING;
		while (inFlight.length < limit && nextIndex < entries.length) {
			const entry = entries[nextIndex];
			nextIndex += 1;
			if (entry.program === null && !entry.isReady) {
				submit(entry);
			}
		}
		if (inFlight.length > 0 || (nextIndex < entries.length && limit > 0)) {
			setTimeout(pump, POLL_MS);
		}
	}

	// --- Menyerahkan hasilnya kepada Godot ---

	const prototype = WebGL2RenderingContext.prototype;
	const native = {};
	for (const name of PROGRAM_METHODS.concat([
		'createProgram', 'createShader', 'shaderSource', 'compileShader', 'attachShader', 'detachShader', 'deleteShader',
		'deleteProgram', 'linkProgram', 'transformFeedbackVaryings', 'getShaderParameter', 'getShaderInfoLog',
		'bindAttribLocation', 'validateProgram'])) {
		native[name] = prototype[name];
	}

	function resolve(program) {
		return (program && program.warmed) || program;
	}

	function compileLate(shader) {
		if (shader.isPostponed) {
			shader.isPostponed = false;
			native.compileShader.call(gl, shader);
		}
	}

	function install() {
		gl.shaderSource = function (shader, source) {
			shader.sourceId = sourceIds.get(source);
			native.shaderSource.call(gl, shader, source);
		};
		// Shader yang dikenal baru disusun bila pasangannya ternyata tidak ada di daftar.
		gl.compileShader = function (shader) {
			shader.isPostponed = shader.sourceId !== undefined;
			if (!shader.isPostponed) {
				native.compileShader.call(gl, shader);
			}
		};
		gl.getShaderParameter = function (shader, name) {
			return shader.isPostponed && name === gl.COMPILE_STATUS
				? true : native.getShaderParameter.call(gl, shader, name);
		};
		gl.attachShader = function (program, shader) {
			(program.stages = program.stages || []).push(shader);
			native.attachShader.call(gl, program, shader);
		};
		gl.transformFeedbackVaryings = function (program, varyings, mode) {
			program.varyings = varyings;
			native.transformFeedbackVaryings.call(gl, program, varyings, mode);
		};
		gl.bindAttribLocation = function (program, index, name) {
			program.isCustom = true;
			native.bindAttribLocation.call(gl, program, index, name);
		};
		gl.linkProgram = function (program) {
			const stages = program.stages || [];
			const isPair = stages.length === 2 && !program.isCustom;
			const [vertex, fragment] = isPair && stages[0].isVertex ? stages : [stages[1], stages[0]];
			const entry = isPair ? byKey.get(getKey(vertex.sourceId, fragment.sourceId, program.varyings)) : null;
			if (entry && entry.program) {
				program.warmed = entry.program;
				entry.program = null;
				stats.reused += 1;
				return;
			}
			if (entry) {
				entry.isReady = true;
			}
			stats.missed += 1;
			stages.forEach(compileLate);
			native.linkProgram.call(gl, program);
		};
		gl.createShader = function (type) {
			const shader = native.createShader.call(gl, type);
			if (shader) {
				shader.isVertex = type === gl.VERTEX_SHADER;
			}
			return shader;
		};
		gl.deleteProgram = function (program) {
			if (program && program.warmed) {
				native.deleteProgram.call(gl, program.warmed);
			}
			native.deleteProgram.call(gl, program);
		};
		for (const name of PROGRAM_METHODS) {
			if (native[name]) {
				gl[name] = function (program, ...rest) {
					return native[name].call(gl, resolve(program), ...rest);
				};
			}
		}
	}

	/** Mulai menyusun. Janjinya selesai (juga saat gagal) tanpa menunggu shadernya jadi. */
	async function start(canvas, url) {
		try {
			const list = await read(url);
			gl = canvas.getContext('webgl2', CONTEXT_ATTRIBUTES);
			if (!gl) {
				return;
			}
			for (const name of gl.getSupportedExtensions()) {
				if (!SKIPPED_EXTENSIONS.test(name)) {
					gl.getExtension(name);
				}
			}
			parallel = gl.getExtension('KHR_parallel_shader_compile');
			entries = list;
			for (const entry of entries) {
				byKey.set(entry.key, entry);
			}
			install();
			pump();
		} catch (error) {
			console.warn('ShaderWarmup: dilewati,', error);
		}
	}

	// Harus sama dengan yang diminta Godot, karena canvas hanya punya satu konteks.
	const CONTEXT_ATTRIBUTES = {
		alpha: false, depth: true, stencil: false, antialias: false, premultipliedAlpha: true,
		preserveDrawingBuffer: true, powerPreference: 'default', failIfMajorPerformanceCaveat: false };

	/** Menunggu semua shader kelompok awal (`group` 0); `onProgress(selesai, semua)`. */
	function waitForStart(onProgress) {
		const needed = entries.filter((entry) => entry.group === 0);
		const begin = performance.now();
		return new Promise((done) => {
			(function check() {
				const ready = needed.filter((entry) => entry.isReady).length;
				onProgress(ready, needed.length);
				if (ready >= needed.length || gl.isContextLost() || performance.now() - begin > LONGEST_WAIT_MS) {
					done();
				} else {
					setTimeout(check, 100);
				}
			}());
		});
	}

	/** Game sudah berjalan: sisanya disusun pelan-pelan supaya FPS tidak terganggu. */
	function play() {
		isPlaying = true;
	}

	return { start, waitForStart, play, stats, getRemaining: () => entries.length - nextIndex + inFlight.length };
}());
