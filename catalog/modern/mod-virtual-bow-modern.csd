<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-virtual-bow-modern.csd: A String with a Bow in the Air
// Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // sine wave

tmp:i = ftgen(2, 0, 0, 1, "LANGHOF.WAV", 0, 0, 0)  // Body IR from a banjo body sample
gmidiin1@global:i = 0
greverb@global:a init 0

instr 1

  gbowscale@global:k = 63.5                        // controller 18, 0 to 127
  gbow1@global:k = 63.5                            // controller 16, 0 to 127
  gbows1@global:k = 63.5                           // controller 16, 0 to 127
  gbows1 = port(gbows1, 0.05)
  gbow1 = gbow1 - gbows1
  gbow1 = abs(gbow1) * 30
  gbow1 = port(gbow1, 0.01)
  gbow1 = limit:k(gbow1, 0, 127)
  gvel1@global:i = veloc()
  imidinn:i = p4
  gbowscale = scale(gbowscale, 0, 1)
  if gvel1 > 40 kgoto NOPORT

  kgoto PORT

NOPORT:

PORT:

  kmidinn:k = expon:k(imidinn, 127 / gvel1 / 100, imidinn)
  // pitch mod

  gbend1@global:k = pchbend:k(0, 12)
  gfrq1@global:k = cpsmidinn(kmidinn + gbend1)
  gbend1bow@global:k = gbend1 / 12
  gbend1bow = gbend1bow - 0.5

  gampmidi1@global:i = ampmidi(1)
  gporttime1@global:k = 0                          // Glide Time
  genv1@global:k = madsr:k(0.001, 1, 1, 0.2)
  schedkwhen 1, 0, 1, 2, 0, 3600
endin

instr 2
  envvib:k = adsr:k(3, 0, 1, 0)
  reltrig:k = release()
  ginstrcount1@global:k = active:k(1)
  if ginstrcount1 != 0 || reltrig == 1 kgoto PLAY
  turnoff
PLAY:
  amp:i = 10000 * p5 / 127
  pit:k = cpsmidinn(p4)
  bowfact:k = 0.005

  sig:a = wgbow(genv1 * 10000 * gbow1 / 200, gfrq1, gbow1 / 128 * 3*+gbend1bow * gbend1, 0.12, 4, 0.00001 * envvib, 1, 35)

  denorm sig
  ac:a = ftconv:a(sig, 2, 64)                      // convolution from body with 256 FFT size
  outs (ac / 2) / 2731, (ac / 2) / 2731
  vincr greverb, ac / 4

  gbow1 = 0
  rls:k = release()

  if rls=1 then
  gbowscalea@global:k = 0
  endif

endin

instr 10
  denorm greverb
  a1:a, a2:a reverbsc greverb, greverb, 0.85, 10000
  outs a1 / 2731, a2 / 2731
  clear greverb
endin

instr 999
endin
</CsInstruments>
<CsScore>
i 999 0 14
i 10  0 14

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 5.4 0.57 48 100
i 2 6   0.57 55 80
i 2 6.6 0.57 60 90
i 2 7.2 0.57 63 85
i 2 7.8 0.57 67 95
i 2 8.4 0.57 72 110
i 2 9   0.57 70 90
i 2 9.6 1.14 67 80
</CsScore>
</CsoundSynthesizer>
