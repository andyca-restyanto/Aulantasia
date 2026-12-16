"""Membuat musik latar sementara di assets/audio/bgm/ (bgm_{nama}.wav, berulang mulus).

Semua nadanya disintesis di sini. Untuk memakai musik jadi, cukup taruh bgm_{nama}.ogg atau .mp3
di folder yang sama: AudioManager mendahulukannya. Butuh numpy. Jalankan:
    python tools/build_bgm.py
"""
import wave
from pathlib import Path

import numpy as np

OUTPUT = Path(__file__).resolve().parent.parent / 'assets/audio/bgm'
SR=22050; rng=np.random.default_rng(7)
N={'C':0,'D':2,'E':4,'F':5,'G':7,'A':9,'B':11}
def midi(n):
    k=N[n[0]]; o=n[1:]
    if o[0]=='#': k+=1; o=o[1:]
    elif o[0]=='b': k-=1; o=o[1:]
    return 12*(int(o)+1)+k
def hz(n): return 440*2**((midi(n)-69)/12)
class Song:
    def __init__(s,bpm,beats): s.b=60/bpm; s.n=int(round(beats*s.b*SR)); s.x=np.zeros(s.n)
    def add(s,beat,sig,vol):
        i=(int(round(beat*s.b*SR))+np.arange(len(sig)))%s.n   # ekor nada membungkus ke awal: loop mulus
        np.add.at(s.x,i,sig*vol)
    def tone(s,beat,note,dur,kind,vol):
        f=hz(note); d=dur*s.b
        if kind=='pluck': L=min(2.2,d+1.2); t=np.arange(int(L*SR))/SR; y=sum(np.sin(2*np.pi*f*k*t)*np.exp(-t*(2.2+1.6*k))/k for k in (1,2,3,4)); 
        elif kind=='bell': t=np.arange(int(3*SR))/SR; y=np.sin(2*np.pi*f*t)*np.exp(-t*1.8)+.4*np.sin(2*np.pi*f*2.76*t)*np.exp(-t*4)
        else:
            rel=.25 if kind!='pad' else .9; L=d+rel; t=np.arange(int(L*SR))/SR
            at={'pad':.5,'flute':.06,'brass':.04,'bass':.01,'reed':.03}[kind]
            env=np.minimum(1,t/at)*np.clip((L-t)/rel,0,1)
            vib=.004*np.sin(2*np.pi*5.2*t)*np.clip((t-.2)*3,0,1) if kind in('flute','reed') else 0
            ph=2*np.pi*f*(t+vib/5)
            h={'pad':[1,.5,.28,.12],'flute':[1,.22,.08],'brass':[1,.7,.5,.35,.2,.12],'bass':[1,.6,.3,.12],'reed':[1,.3,.5,.15,.2]}[kind]
            y=sum(a*np.sin(ph*(k+1)) for k,a in enumerate(h))
            if kind=='pad': y+=sum(a*np.sin(ph*1.004*(k+1)) for k,a in enumerate(h)); y*=.5
            y*=env
        s.add(beat,y*np.minimum(1,np.arange(len(y))/60),vol)
    def line(s,start,txt,kind,vol):   # "G4:1 -:0.5 ..."
        b=start
        for w in txt.split():
            n,d=w.split(':'); d=float(d)
            if n!='-': s.tone(b,n,d*.95,kind,vol)
            b+=d
        return b
    def chord(s,b,notes,d,kind,vol):
        for n in notes.split(','): s.tone(b,n,d,kind,vol)
    def noise(s,beat,L,dec,lo,vol):
        t=np.arange(int(L*SR))/SR; y=rng.normal(size=len(t)); k=np.ones(lo)/lo
        y=np.convolve(y,k,'same') if lo>1 else np.diff(y,prepend=0)
        s.add(beat,y*np.exp(-t*dec),vol)
    def kick(s,b,vol=.6,f=55): t=np.arange(int(.35*SR))/SR; s.add(b,np.sin(2*np.pi*(f*t+30*(1-np.exp(-t*25))/25*2))*np.exp(-t*11),vol)
    def save(s,name,wet=.25,delay=.31):
        x=s.x.copy()
        for k,g in ((1,1),(2,.5),(3,.25)): x+=wet*g*np.roll(s.x,int(delay*k*SR))
        x=np.tanh(x/np.max(np.abs(x))*1.3); x=x/np.max(np.abs(x))*.85
        with wave.open(str(OUTPUT/f'bgm_{name}.wav'),'wb') as w: w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR); w.writeframes((x*32767).astype('<i2').tobytes())
        rms=np.sqrt(np.mean(x**2)); print(f'{name:17} {len(x)/SR:5.1f}s rms={20*np.log10(rms):.1f}dB sambungan={abs(x[0]-x[-1]):.3f} maks_langkah={np.max(np.abs(np.diff(x))):.3f}')
def arp(s,b,ch,beats,step,kind,vol,pat):
    c=ch.split(','); 
    for i in range(int(beats/step)): s.tone(b+i*step,c[pat[i%len(pat)]%len(c)],step,kind,vol)

# Desa damai: G mayor 3/4
s=Song(96,48); ch=['G3,B3,D4','E3,G3,B3','C3,E3,G3','D3,F#3,A3']*4
for i,c in enumerate(ch): s.chord(i*3,c,3,'pad',.10); arp(s,i*3,c.replace('3','4').replace('D4','D5') if i%4==0 else c.replace('3','4'),3,.5,'pluck',.16,[0,1,2,1,2,1]); s.tone(i*3,c.split(',')[0].replace('3','2'),1.4,'bass',.16)
s.line(0,'D5:1.5 B4:.5 G4:1 B4:2 A4:1 G4:1.5 A4:.5 C5:1 B4:1 A4:2 D5:1.5 E5:.5 D5:1 B4:2 G4:1 E5:1 D5:1 C5:1 A4:3','flute',.26)
s.line(24,'G5:1.5 F#5:.5 D5:1 E5:2 B4:1 C5:1 E5:1 D5:1 A4:2 F#4:1 B4:1.5 D5:.5 G5:1 E5:2 D5:1 C5:1 B4:1 A4:1 G4:3','flute',.26)
s.save('ishwara_peaceful')
# Desa terbakar: D minor cepat
s=Song(138,64); R=['D','D','Bb','C','D','D','G','A']*2
for i,r in enumerate(R):
    b=i*4
    for k in range(8): s.tone(b+k*.5,r+'2',.4,'bass',.28 if k%4==0 else .18)
    tr={'D':'D4,F4,A4','Bb':'Bb3,D4,F4','C':'C4,E4,G4','G':'G3,Bb3,D4','A':'A3,C#4,E4'}[r]
    s.chord(b,tr,4,'pad',.10)
    for k in (0,1.5,3): s.chord(b+k,tr,.4,'brass',.05)
    for k in (0,1,2,2.5,3): s.kick(b+k,.45)
    for k in (1,3): s.noise(b+k,.25,18,3,.22)
s.line(0,'A4:3 F4:1 D5:2 C5:1 A4:1 Bb4:3 D5:1 C5:2 G4:2 A4:3 F4:1 D5:2 F5:2 D5:2 Bb4:2 C#5:2 E5:2','brass',.13)
s.line(32,'F5:2 E5:1 D5:1 A4:3 D5:1 F5:2 D5:1 Bb4:1 E5:2 C5:2 F5:2 E5:1 D5:1 A5:4 G5:2 F5:1 D5:1 E5:2 C#5:2','brass',.13)
s.save('ishwara_siege',.18,.22)
# Pelabuhan: D mixolydian 6/8 (ketukan = seperdelapan)
s=Song(208,96); ch=['D3,F#3,A3','C3,E3,G3','G3,B3,D4','D3,F#3,A3','D3,F#3,A3','C3,E3,G3','A3,C4,E4','D3,F#3,A3']*2
for i,c in enumerate(ch):
    b=i*6; r=c.split(',')[0].replace('3','2'); s.tone(b,r,1.5,'bass',.24); s.tone(b+3,r,1.5,'bass',.18)
    for k in (1,2,4,5): s.chord(b+k,c.replace('3','4').replace('D4','D4'),.6,'reed',.028)
    s.kick(b,.4); s.noise(b+3,.12,30,2,.10); s.chord(b,c,6,'pad',.06)
s.line(0,'A4:2 D5:1 F#5:2 E5:1 E5:2 C5:1 G4:3 B4:2 D5:1 G5:2 F#5:1 F#5:3 D5:3 A4:2 D5:1 F#5:2 A5:1 G5:2 E5:1 C5:3 E5:2 D5:1 C5:2 B4:1 D5:6','reed',.13)
s.line(48,'A5:3 F#5:2 D5:1 G5:3 E5:3 D5:2 B4:1 G4:2 B4:1 A4:6 F#5:2 G5:1 A5:2 F#5:1 E5:2 C5:1 G4:2 C5:1 E5:2 C5:1 A4:2 C5:1 D5:6','reed',.13)
s.save('oakhaven_port',.18,.27)
# Jalur berbahaya dan gua: E frigia, lambat
s=Song(54,24); ch=['E2,B2,G3','F2,C3,A3','E2,B2,G3','D2,A2,F3','C3,G3,E4','B2,F#3,E4']
for i,c in enumerate(ch): s.chord(i*4,c,4,'pad',.2)
for b,n in ((.5,'B5'),(1.75,'E6'),(3,'G5'),(4.5,'C6'),(6,'A5'),(8.25,'B5'),(9,'E6'),(10.5,'F5'),(12.5,'A5'),(14,'D6'),(16.5,'G5'),(17.25,'C6'),(18.5,'E6'),(20.5,'F#5'),(22,'B5')): s.tone(b,n,1,'bell',.10)
s.line(8,'E4:2 F4:1 E4:1 D4:3 -:1 G4:2 E4:2 F#4:4','flute',.12)
for b in (2.6,7.3,11.4,15.2,19.6): s.noise(b,.06,90,2,.05)
s.save('dungeon_tension',.5,.55)
# Tambang: C minor, denting palu
s=Song(92,32); ch=['C3,Eb3,G3','Ab2,C3,Eb3','F3,Ab3,C4','G2,B2,D3']*2
for i,c in enumerate(ch):
    b=i*4; r=c.split(',')[0]; r=r[:-1]+'2'; s.chord(b,c,4,'pad',.13)
    for k,d in ((0,1),(1.5,.5),(2,1),(3.5,.5)): s.tone(b+k,r,d,'bass',.26)
    s.kick(b,.6); s.kick(b+2,.6); s.noise(b+1,.2,22,4,.2); s.noise(b+3,.2,22,4,.2)
    for k in (1,3,3.5) if i%2 else (1,3): s.tone(b+k,'G6',.3,'bell',.05); s.tone(b+k,'C#7',.3,'bell',.03)
s.line(0,'G4:2 Eb4:1 D4:1 C4:3 Eb4:1 F4:2 Ab4:1 G4:1 D4:4 C5:2 G4:1 Ab4:1 Eb5:2 C5:2 Ab4:1.5 G4:.5 F4:1 C5:1 B4:2 G4:2','reed',.14)
s.save('brindle_mine',.25,.33)
# Pertarungan: E minor cepat
s=Song(160,64); R=['E','E','C','D','E','G','A','B']*2
T={'E':'E4,G4,B4','C':'C4,E4,G4','D':'D4,F#4,A4','G':'G3,B3,D4','A':'A3,C4,E4','B':'B3,D#4,F#4'}
for i,r in enumerate(R):
    b=i*4; lo=r+('1' if r in 'AB' else '2'); hi=r+('2' if r in 'AB' else '3')
    for k,n in enumerate((lo,lo,hi,lo,lo,hi,lo,hi)): s.tone(b+k*.5,n,.42,'bass',.26)
    arp(s,b,T[r].replace('4','5').replace('3','4'),4,.25,'pluck',.06,[0,1,2,1])
    s.chord(b,T[r],.5,'brass',.06); s.chord(b+2.5,T[r],.5,'brass',.05)
    for k in (0,.75,2,2.5): s.kick(b+k,.5)
    for k in (1,3): s.noise(b+k,.22,20,2,.2)
    for k in range(8): s.noise(b+k*.5,.05,80,1,.05)
s.line(0,'B4:1.5 E5:1.5 G5:1 F#5:2 E5:1 B4:1 C5:1.5 E5:1.5 G5:1 F#5:3 D5:1 B5:1.5 A5:1.5 G5:1 D5:2 B4:2 C5:1.5 E5:1.5 A5:1 F#5:2 D#5:2','brass',.14)
s.line(32,'E5:.5 F#5:.5 G5:1 B5:2 A5:1 G5:1 F#5:1 E5:1 G5:1.5 E5:1.5 C5:1 A5:2 F#5:2 G5:.5 A5:.5 B5:1 E5:2 D5:1.5 G5:1.5 B5:1 C5:1 E5:1 A5:2 B5:2 D#5:2','brass',.14)
s.save('battle_normal',.14,.19)
# World Map: C mayor, langkah petualangan
s=Song(112,64); ch=['C3,E3,G3','G3,B3,D4','A3,C4,E4','F3,A3,C4','C3,E3,G3','E3,G3,B3','F3,A3,C4','G3,B3,D4']*2
for i,c in enumerate(ch):
    b=i*4; r=c.split(',')[0]; lo=r[:-1]+'2'
    s.chord(b,c,4,'pad',.10); arp(s,b,c.replace('4','5').replace('3','4'),4,.5,'pluck',.11,[0,1,2,1,2,1,0,1])
    for k,d in ((0,1.5),(1.5,.5),(2,1),(3,1)): s.tone(b+k,lo,d,'bass',.2)
    s.kick(b,.4); s.kick(b+2,.4)
    for k in (1,3,3.5): s.noise(b+k,.12,28,2,.08)
s.line(0,'G4:1 C5:1.5 D5:.5 E5:1 D5:1.5 B4:.5 G4:2 C5:1 E5:1.5 D5:.5 C5:1 A4:3 -:1 E5:1 G5:1.5 F5:.5 E5:1 B4:1.5 C5:.5 D5:1 E5:1 A4:1 C5:1 F5:1 E5:1 D5:4','flute',.22)
s.line(32,'G5:1.5 E5:.5 C5:1 E5:1 D5:1.5 E5:.5 G5:2 A5:1.5 G5:.5 E5:1 C5:1 F5:3 E5:.5 D5:.5 E5:1 G5:1 C6:1.5 B5:.5 B5:2 G5:2 A5:1.5 G5:.5 F5:1 C5:1 D5:2 B4:2','flute',.22)
s.line(32,'C4:4 B3:4 C4:4 A3:4 C4:4 B3:4 A3:4 B3:4','brass',.07)
s.save('world_map',.25,.4)
# Kota diduduki: C minor, barisan pelan dan melodi pelabuhan yang murung
s=Song(66,32); ch=['C3,Eb3,G3','C3,Eb3,G3','Ab2,C3,Eb3','G2,B2,D3','C3,Eb3,G3','F3,Ab3,C4','Db3,F3,Ab3','G2,B2,D3']
for i,c in enumerate(ch):
    b=i*4; r=c.split(',')[0][:-1]+'2'
    s.chord(b,c,4,'pad',.17); s.tone(b,r.replace('Ab2','Ab1').replace('G2','G1'),3.6,'bass',.2)
    s.kick(b,.5,48); s.kick(b+2,.35,48)
    for k in (1,3,3.25,3.5,3.75): s.noise(b+k,.14,26,3,.09 if k==1 or k==3 else .05)
s.line(0,'-:1 G4:1 C5:1 Eb5:1 D5:2 C5:2 Eb5:1.5 D5:.5 C5:1 Ab4:1 B4:3 -:1 G4:1 C5:1 Eb5:1 G5:1 F5:2 Eb5:1 C5:1 Db5:1.5 C5:.5 Ab4:2 G4:3 -:1','reed',.10)
for b in (7.5,15.5,23.5,31): s.tone(b,'C5',1,'bell',.05)
s.save('occupied_town',.4,.45)
# Boss: C minor frigia, berat dan cepat
s=Song(172,96); R=['C','C','Db','C','C','Eb','Ab','G','F','F','Db','C','Ab','Bb','G','G']+['C','Db','C','Db','F','Eb','Db','G']
T={'C':'C4,Eb4,G4','Db':'Db4,F4,Ab4','Eb':'Eb4,G4,Bb4','Ab':'Ab3,C4,Eb4','G':'G3,B3,D4','F':'F3,Ab3,C4','Bb':'Bb3,D4,F4'}
for i,r in enumerate(R):
    b=i*4; lo=r+('1' if r in ('Ab','G','Bb') else '2'); hi=lo[:-1]+str(int(lo[-1])+1)
    for k,n in enumerate((lo,lo,lo,hi,lo,lo,hi,lo)): s.tone(b+k*.5,n,.4,'bass',.28)
    s.chord(b,T[r],4,'pad',.09)
    for k in (0,1.5,3): s.chord(b+k,T[r],.4,'brass',.07)
    for k in (0,.5,1.5,2,2.5,3.5): s.kick(b+k,.5)
    for k in (1,3): s.noise(b+k,.28,16,2,.22)
    if i%8==7:
        for k in (2,2.25,2.5,2.75,3.25,3.5,3.75): s.noise(b+k,.15,22,3,.16)
    if i>=16: arp(s,b,T[r].replace('4','5').replace('3','4'),4,.25,'pluck',.07,[0,1,2,1])
    if i%8==0: s.tone(b,'C5',2,'bell',.10); s.noise(b,1.6,2.5,1,.07)
s.line(0,'C5:3 Db5:1 C5:2 G4:2 Ab4:3 F4:1 G4:4 C5:2 Eb5:2 G5:3 F5:1 Eb5:2 C5:2 D5:2 B4:2','brass',.15)
s.line(32,'F5:3 Eb5:1 C5:2 Ab4:2 Db5:2 F5:2 Eb5:4 C5:2 Eb5:1 Ab5:1 F5:2 D5:2 G5:4 F5:1 Eb5:1 D5:1 B4:1','brass',.15)
s.line(64,'G5:4 Ab5:4 G5:2 Eb5:2 F5:2 Db5:2 C5:2 F5:2 G5:2 Bb5:2 Ab5:3 F5:1 G5:2 B4:2','brass',.14)
s.save('battle_boss',.14,.2)
# Menang bertarung: terompet C mayor yang cepat, sekali putar. Ketukan kosong di akhir menampung
# gema supaya tidak membungkus ke awal (audio.json: "loops": false).
s=Song(152,18)
s.line(0,'G4:.5 G4:.25 G4:.25 C5:1 E5:.5 D5:.5 E5:.5 G5:1.5 A5:.5 G5:.5 C6:3','brass',.20)
s.line(0,'E4:.5 E4:.25 E4:.25 G4:1 C5:.5 B4:.5 C5:.5 E5:1.5 F5:.5 D5:.5 G5:3','brass',.12)
for b,c,d in ((0,'C4,E4,G4',1),(1,'C4,E4,G4',2),(3,'A3,C4,E4',1.5),(4.5,'F3,A3,C4',.5),(5,'G3,B3,D4',.5),(6,'C4,E4,G4',3)): s.chord(b,c,d,'pad',.12); s.tone(b,c.split(',')[0][:-1]+'2',d,'bass',.24)
for b in (0,1,3,4.5,5,6): s.kick(b,.5)
for b in (.5,.75,2,2.5,4,5.25,5.5,5.75): s.noise(b,.14,24,3,.13)
s.noise(6,1.3,3,1,.12); arp(s,6,'C5,E5,G5,C6',2,.25,'bell',.07,[0,1,2,3])
s.save('victory',.10,.17)
# Menang War Battle: mars D mayor yang lebih lebar, genderang lalu paduan terompet, sekali putar.
s=Song(116,20)
for b in (0,.25,.5,.75): s.noise(b,.16,20,3,.12+.05*b)
s.line(1,'A4:.75 A4:.25 D5:1.5 E5:.5 F#5:1 E5:.5 F#5:.5 G5:1 A5:1 D6:4','brass',.20)
s.line(1,'F#4:.75 F#4:.25 A4:1.5 C#5:.5 D5:1 C#5:.5 D5:.5 B4:1 C#5:1 F#5:4','brass',.13)
s.line(8,'A4:.5 D5:.5 F#5:.5 A5:2.5','flute',.12)
for b,c,d in ((1,'D3,F#3,A3',1),(2,'D3,F#3,A3',2),(4,'B3,D4,F#4',2),(6,'G3,B3,D4',1),(7,'A3,C#4,E4',1),(8,'D3,F#3,A3,D4',4)): s.chord(b,c,d,'pad',.14); s.chord(b,c,d,'brass',.04); s.tone(b,c.split(',')[0][:-1]+'2',d,'bass',.26)
for b in (1,2,3,4,5,6,7,8,9,10): s.kick(b,.6 if b in (1,2,4,6,7,8) else .35,50)
for b in (1.5,2.5,3,3.5,4.5,5,5.5,6.5,7.25,7.5,7.75,9,9.5,10): s.noise(b,.2,18,3,.12)
s.noise(1,1.2,3.5,1,.07); s.noise(8,1.8,2.2,1,.13)
s.save('victory_war',.16,.24)
