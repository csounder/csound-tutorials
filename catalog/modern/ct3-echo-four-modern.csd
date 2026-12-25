<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-echo-four-modern.csd: Echoes in Four Dimensions
// Jens Groh, after Wolfgang Foag. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// global constants

// sampling rate related constants:
gsr2@global:i = sr * 0.5
gisr@global:i = 1.0 / sr
gikr@global:i = 1.0 / kr
giks@global:i = 1.0 / ksmps
giisr2@global:i = 2.0 / sr
gsr4@global:i = sr * 0.25
giisr4@global:i = 4.0 / sr

// other useful constants:
gipi@global:i = 3.1415926536
geps@global:i = 0.0000000001

// midi channels

gc01@global:k init 0.9   // Angle 1, -3.14 to 3.14
gc02@global:k init 0.5   // Angle 2, -3.14 to 3.14
gc03@global:k init -0.7  // Angle 3, -3.14 to 3.14
gc04@global:k init 0.4   // Time 1, -1 to 1
gc05@global:k init 1.2   // Angle 4, -3.14 to 3.14
gc06@global:k init 0.3   // Angle 5, -3.14 to 3.14
gc07@global:k init -0.4  // Angle 6, -3.14 to 3.14
gc08@global:k init 0.15  // Time 2, -1 to 1
gc09@global:k init 0
gc10@global:k init 0
gc11@global:k init 0
gc12@global:k init -0.2  // Time 3, -1 to 1
gc13@global:k init 0.6   // Damping, 0 to .95
gc14@global:k init 0.8   // Feedback, 0 to .95
gc15@global:k init 0.6   // Size, -1 to 1
gc16@global:k init -0.5  // Time 4, -1 to 1

// global instruments

// Mischer initialisieren / initialize mixer:
gbus1@global:a init 0.0
gbus2@global:a init 0.0

ggabfunc@global:i = ftgen(11, 0, 1024, 10, 1, 1, 1, 1, 1)

// Effektinstrument starten / start effect instrument:
turnon 98                // Luxusversion / luxury version
// turnon     99        ; Sparversion / "light" version
instr 1999               // the end
  event_i "e", 0, 16
endin

instr 1                  // --------- signal source (MIDI) --------------------------------------------;

  ampl:i = 0.412 * p5 / 127
  freq:i = cpsmidinn(p4)

  // Eingangssignal / input signal:
  // (eigenen Dateinamen einsetzen) / (insert own file name)
  // ainl,ainr  diskin     "guitar.wav", 1.0
  inl:a = oscili:a(ampl, freq, 11)
  inr:a = oscili:a(ampl, freq * 1.5, 11)
  // Klickunterdrueckung / click suppression:
  xtratim gikr
  rls:k = release()
  rlsenv:a = interp(1.0 - rls)

  // Ausgang zum Mischer / output to mixer:
  gbus1 = gbus1 + inl * rlsenv
  gbus2 = gbus2 + inr * rlsenv

endin

instr 98                 // -------- 4-D echo --------------------------------------------------------;

  // Raumgroesse grob / room size coarse:
  nomdly:i = 0.03
  maxdly:i = nomdly * 40.0
  size:k = (10.0^gc15) * nomdly

  // Verzoegerungszeiten fein / delay times fine:
  tdly1:a = interp((4.0^gc04) * size - gikr)
  tdly2:a = interp((4.0^gc08) * size - gikr)
  tdly3:a = interp((4.0^gc12) * size - gikr)
  tdly4:a = interp((4.0^gc16) * size - gikr)

  // Verzoegerungen / delays:
  sig1:a init 0.0
  dummy:a delayr maxdly - gikr
  dsig1:a = deltap3(tdly1)
  delayw sig1
  sig2:a init 0.0
  dummy delayr maxdly - gikr
  dsig2:a = deltap3(tdly2)
  delayw sig2
  sig3:a init 0.0
  dummy delayr maxdly - gikr
  dsig3:a = deltap3(tdly3)
  delayw sig3
  sig4:a init 0.0
  dummy delayr maxdly - gikr
  dsig4:a = deltap3(tdly4)
  delayw sig4

  // Drehmatrix / rotation matrix:
  ccd:k = cos(gc01)
  cad:k = cos(gc02)
  cac:k = cos(gc03)
  cbd:k = cos(gc05)
  cbc:k = cos(gc06)
  cab:k = cos(gc07)
  scd:k = sin(gc01)
  sad:k = sin(gc02)
  sac:k = sin(gc03)
  sbd:k = sin(gc05)
  sbc:k = sin(gc06)
  sab:k = sin(gc07)
  a11:a = interp(cab * cbc * cbd + sab * sad * sbd)
  a12:a = interp(-sab * cad * cac - cab * sbc * sac)
  a13:a = interp(sab * cad * sac - cab * sbc * cac)
  a14:a = interp(-cab * cbc * sbd + sab * sad * cbd)
  a21:a = interp(sab * cbc * cbd - cab * sad * sbd)
  a22:a = interp(cab * cad * cac - sab * sbc * sac)
  a23:a = interp(-cab * cad * sac - sab * sbc * cac)
  a24:a = interp(-sab * cbc * sbd - cab * sad * cbd)
  a31:a = interp(ccd * sbc * cbd - scd * cad * sbd)
  a32:a = interp(-scd * sad * cac + ccd * cbc * sac)
  a33:a = interp(scd * sad * sac + ccd * cbc * cac)
  a34:a = interp(-ccd * sbc * sbd - scd * cad * cbd)
  a41:a = interp(scd * sbc * cbd + ccd * cad * sbd)
  a42:a = interp(ccd * sad * cac + scd * cbc * sac)
  a43:a = interp(-ccd * sad * sac + scd * cbc * cac)
  a44:a = interp(-scd * sbc * sbd + ccd * cad * cbd)

  // Rueckkopplungsmatrix / feedback matrix:
  fdbk:a = interp(gc14)
  sig1 = fdbk * (a11 * dsig1 + a12 * dsig2 + a13 * dsig3 + a14 * dsig4)
  sig2 = fdbk * (a21 * dsig1 + a22 * dsig2 + a23 * dsig3 + a24 * dsig4)
  sig3 = fdbk * (a31 * dsig1 + a32 * dsig2 + a33 * dsig3 + a34 * dsig4)
  sig4 = fdbk * (a41 * dsig1 + a42 * dsig2 + a43 * dsig3 + a44 * dsig4)

  // Hoehendaempfung / treble damping:
  damp:k = (1.0 - gc13) * gsr2
  sig1 = tone(sig1, damp)
  sig2 = tone(sig2, damp)
  sig3 = tone(sig3, damp)
  sig4 = tone(sig4, damp)

  // Addiere Eingang / add input:
  dry:a = interp(1.0 - gc14 * gc14)
  sig1 = sig1 + dry * gbus1
  sig2 = sig2 + dry * gbus2

  // Ausgangssignal mit Pegelausgleich / output signal with level compensation:
  again:a = interp(1.0 + gc14 * gc14)
  outs sig1 * again, sig2 * again

  // Mischer initialisieren / initialize mixer:
  gbus1 = 0.0
  gbus2 = 0.0

endin
</CsInstruments>
<CsScore>
i 1999 0 16  // stops after 16 seconds
// allow midi realtime playing for 24 hours:
// f 0 86400

// stop after 30 seconds when writing file:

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
