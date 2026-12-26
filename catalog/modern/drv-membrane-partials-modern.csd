<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-membrane-partials-modern.csd: Partials of a Box
// Reiner Zorn. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

gDry@global:a init 0

// instrument will be triggered by keyboard widget
instr 1

  frqs:i = ftgentmp(0, 0, 64, 7, 0, 64, 0)
  amps:i = ftgentmp(0, 0, 64, 7, 0, 64, 0)
  damp:i = ftgentmp(0, 0, 64, 7, 0, 64, 0)

  iBase:i = cpsmidinn(p4)
  Amp:i = (p5 / 127 * 0dbfs)
  iVexp:i = 1     // Velocity exp, 0 to 2
  Pbrange:i = 2   // P bend range, 0 to 12
  Vib:k init 0    // Vibrato, 0 to 1
  Fvib:k init 5   // Frequency vibrato, 0.1 to 20
  Trem:k init 0   // Tremolo, 0 to 5
  Ftrem:k init 5  // Frequency tremolo, 0.1 to 20
  Dim:i = 8       // Dimension, 2 to 8
  Seq1:i = 4      // seq1
  Seq2:i = 3      // Seq 2, 1 to 3: all | 0 | odd
  Fexp:i = 1      // Exponent, 0 to 3
  Xmode:i = 0     // X mode, 0 to 1: off | on
  Xarat:i = 0     // Xarat, -0.99 to 0.99
  Arat:i = 1      // Arat, 0.001 to 999
  fdamp:i = 0     // P damp, 0 to 1
  Att:i = 0.02    // Envelope: Attack, 0.01 to 1
  Dec:i = 0.5     // Envelope: Decay, 0 to 1
  Xdec:i = 0      // X decay, 0 to 1
  Sus:i = 0.1     // Envelope: Sustain, 0 to 1
  iRel:i = 0.1    // Envelope: Release, 0 to 5
  Relv:i = 1      // Relv, 0 to 1
  Xlow:i = 0      // Low, 0 to 48
  Xhigh:i = 0     // High, 0 to 48
  Fcent:i = 1000  // Center, 10 to 20000

  // print iBase

  // During the release phase get release velocity:
  data2:k init 0
  krel:k = release()
  if (krel == 1) && (data2 == 0) then
  status:k, chan:k, data1:k, data2 midiin
  Envexp:k = 1 / (1 - (1 - Relv) * (data2 - 1) / 126)
  endif

  // Modify velocity curve (gamma correction):
  Amp = Amp^iVexp

  // Appply pitch bend:
  kpb:k init 0
  kBase:k = iBase * 1.059463^kpb

  // Calculate the partials:
  Index1:i = 0
  Tindex:i = 0
  sumamp:i = 0
  if (Seq1 > 1) && (Seq2 > 1) then
  Rebase:i = sqrt(1 + Arat^2)
  else
  Rebase = min:i(1, Arat)
  endif
loop1:
  Indx1:i = (Seq1 > 2 ? 2 * Index1 : Index1)
  Indx1 = (Seq1 > 1 ? Indx1 + 1 : Indx1)
  Index2:i = 0
loop2:
  Indx2:i = (Seq2 > 2 ? 2 * Index2 : Index2)
  Indx2 = (Seq2 > 1 ? Indx2 + 1 : Indx2)
  freq:i = sqrt(Indx1^2 + (Arat * Indx2)^2) / Rebase
  pfreq:i = freq * iBase
  if (freq > 0) && (pfreq <= (sr / 2)) then
  if (Xmode == 0) then
  pamp:i = (freq^(-Fexp)) * ((1 + (Fcent / pfreq))^(-Xlow / 12)) * ((1 + (pfreq / Fcent))^(-Xhigh / 12))
  else
  pamp = ((max(1, Indx1) * max(1, Indx2))^(-Fexp)) * ((1 + (Fcent / pfreq))^(-Xlow / 12)) * ((1 + (pfreq / Fcent))^(-Xhigh / 12))
  endif
  sumamp = sumamp + pamp^2
  tablew freq, Tindex, frqs
  tablew pamp, Tindex, amps
  dmp:i = exp(-(ksmps / sr) * fdamp * (pfreq - iBase))
  tablew dmp, Tindex, damp
  // print iIndx1, iIndx2, ifreq, ipamp, idmp
  Tindex = Tindex + 1
  endif
  loop_lt Index2, 1, Dim, loop2
  loop_lt Index1, 1, Dim, loop1
  Npart:i = Tindex

  // Dampen higher partials over time:
  index:k = 0
loopk:
  amp1:k = table:k(index, amps)
  dmp1:k = table:k(index, damp)
  tablew amp1 * dmp1, index, amps
  loop_lt index, 1, Npart, loopk

  // Calculate vibrato and tremolo:
  Vibo:k = lfo:k(Vib, Fvib)
  Tremo:k = lfo:k(Trem, Ftrem)

  // Generate sound:
  sig:a = adsynt2(0.5 * Amp / sqrt(sumamp) * (1.122018^Tremo), kBase * (1.059463^Vibo), -1, frqs, amps, Npart)

  // Calculate envelope:
  Envraw:k = transegr:k(0, Att, 0, 1, 10 - Att, (Att - 10) / (Dec / ((iBase / 440)^Xdec)), Sus, iRel, -10, 0)

  // Modify envelope during release phase:
  StartRel:k init 0
  if krel == 0 then
  Env:k = Envraw
  else
  if Envraw == 0 then
  Env = 0
  else
  if StartRel == 0 then
  StartRel = Envraw
  endif
  Env = (Envraw / StartRel)^Envexp * StartRel
  endif
  endif

  // If used with reverb:
  gDry = gDry + sig * Env

  // If used without reverb:
  // outs gaDry, gaDry

endin

// This instrument sets the sliders from MIDI controls and controls the coupling of sliders:

instr 2

  Mvib:k init 0   // Modulator: Modulation vibrato
  Mtrem:k init 0  // Modulator: Modulation tremolo
  Fcouple:k init 0 // Mfcouple
  Fvib:k init 5   // Frequency vibrato, 0.1 to 20
  Ftrem:k init 5  // Frequency tremolo, 0.1 to 20
  Xarat:k init 0  // Xarat, -0.99 to 0.99
  CCarat:k init 0 // Carat
  Arat:k init 1   // Arat, 0.001 to 999

  if (Mvib != 0) then
  Vibm:k init 0   // controller 1, 0 to 1

  endif

  if (Mtrem != 0) then
  Tremm:k init 0  // controller 1, 0 to 5

  endif

  if (Fcouple != 0) then
  Cfvib:k = changed(Fvib)
  if (Cfvib == 1) then

  endif
  Cftrem:k = changed(Ftrem)
  if (Cftrem == 1) then

  endif
  endif

  Carat:k = changed(Arat)
  if (Carat == 1) then

  endif

  if (CCarat != 0) then
  Xarat init 0    // controller 10, -0.99 to 0.99

  endif

  Cxarat:k = changed(Xarat)
  if (Cxarat == 1) then

  endif

endin

// This instrument adds the reverb:

instr 10

  Room:k init 0.9 // Room size, 0 to 1
  Damp:k init 0.35 // Damping, 0 to 1
  Wet:k init 0.5  // Dry/wet, 0 to 1

  Lrev:a, Rrev:a freeverb gDry, gDry, Room, Damp, sr, 0
  Dry:k = 1 - Wet
  Ltot:a = Dry * gDry + Wet * Lrev
  Rtot:a = Dry * gDry + Wet * Lrev

  outs Ltot * 0.8, Rtot * 0.8

  clear gDry

endin
</CsInstruments>
<CsScore>
i 2  0 36
i 10 0 36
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
e
</CsScore>
</CsoundSynthesizer>
