<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-zhang-scanned-modern.csd: Scanned Pad
// Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// generating all bunch of tables needed
tmp:i = ftgen(1, 0, 128, 7, 0, 64, 1, 64, 0)
tmp = ftgen(2, 0, 128, -7, 1, 128, 1)
tmp = ftgen(3, 0, 16384, -23, "string-128.matrix")
tmp = ftgen(4, 0, 128, -7, 0.5, 128, 0)
tmp = ftgen(5, 0, 128, -7, 1, 128, 1)
tmp = ftgen(6, 0, 128, -7, 0, 128, 0)
tmp = ftgen(7, 0, 128, -7, 0.001, 128, 128)

// getting reverb and delay ready
gal@global:a init 0
gar@global:a init 0
gavl@global:a init 0
gavr@global:a init 0

instr 1
  kpan:k = randh:k(1, 3)                 // random panning
  kpan = port(kpan, 0.05)                // make the panning change not so quick
  kpitch:k = cpsmidinn(p4)
  ipitch:i = cpsmidinn(p4)
  envm:k = madsr:k(0.02, 0.6, 0.2, 1)
  env2:k = madsr:k(0.1, 0.6, 0.8, 1)
  env3:k = madsr:k(0.8, 0.6, 0.8, 1)
  vib:k = lfo:k(1, 5)
  fnvel:i = 1
  fnmass:i = 2
  fnstif:i = 3
  fncentr:i = 4
  fndamp:i = 5
  stif:k = 0.3 + 0.1 * vib * env3
  mass:k = 10 - (5 * envm)               // modulated mass
  centr:k = 0.1
  damp:k = -0.02
  left:i = 0.2
  right:i = 0.8
  pos:k = 0.2
  strngth:k = 0.005
  // setups for scan synthesis
  a2:a = madsr:a(0.002, 0.01, 0.001, 0)  // get a initial pick, but seemed like not working
  scanu 1, 0.1, fnvel, fnmass, fnstif, fncentr, fndamp, mass, stif, centr, damp, left, right, pos, strngth, a2 * 0.5, 0.2, 1
  a1:a = scans(200 * env2, kpitch + kpitch * vib * env3 * 0.01, 7, 1)
  a1 = dcblock(a1)
  a1 = butterlp(a1, kpitch * 8)
  a1 = butterlp(a1, kpitch * 12)
  al:a = a1 * kpan
  ar:a = a1 * (1 - kpan)
  outs al / 10923, ar / 10923
  vincr gal, al
  vincr gar, ar
  vincr gavl, al
  vincr gavr, ar
endin

instr 2
  buf:a delayr 5
  adl:a = deltap(0.3)
  delayw gal + (adl * 0.2)

  buf delayr 5
  adr:a = deltap(0.4)
  delayw gal + (adr * 0.2)
  outs adl / 10923, adr / 10923
  clear gal
  clear gar
endin

instr 3
  adl:a, adr:a reverbsc gavl, gavr, 0.85, 12000
  outs adl / 10923, adr / 10923
  clear gavl
  clear gavr
endin
</CsInstruments>
<CsScore>
i 2 0 14
i 3 0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
