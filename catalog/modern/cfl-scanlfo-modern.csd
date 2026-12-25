<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-scanlfo-modern.csd: ScanLFO
// Christopher Saunders. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;;                  scanlfo
// ;;      Max4Live Control Effect
// ;;       8-1-12
// ;;     Scan4LiveLFO.csd
// ;;         for Csound~ & Max For Live
// ;;          by Christopher Saunders
// ;;           www.tophersaunders.com
// ;;             for Csound4Live
// ;;            www.csound4live.com
// ;; FONT: Courier NEW
// ;; size: 14
// ;; tab width: 40
// ;; line ending mode : unix
// ;; Key Opcodes:
// ;; SCANTABLE - Matt Gilliard
// ;; CHNSET - Istvan Varga
// ;;; Thanks to Takahiko Tsuchiya for help with the Live API

gLFO_Hz@global:k init 4  // Frequency, 0.01 to 20
seed 0

// ;S4L.h
// macro's

// Voicestealing instrument

// ;udos

// tuningBlock
// usage
// kfrq1, kfrq2 tuningBlock, ksemi, kcenttmp, kdetune, kpoff , kpdec

opcode tuningBlock(semi:k, centtmp:k, detune:k, poff:k, kpdec:k):(k, k)

  bend:k init 0
  midinn:i = p4

  kcent:k = centtmp * 0.01

  frq1:k = cpsmidinn(midinn + semi + centtmp + bend)
  frqdif:k = cpsmidinn((midinn + semi + kcent + bend + poff) - (midinn + semi + kcent + bend))
  frq2:k = cpsmidinn(midinn + semi + centtmp + detune + bend)

  patt:i = 0.001
  ipdec:i = i(kpdec)
  psus:i = 0.001
  prel:i = 0.001
  kpe:k = madsr:k(patt, ipdec, psus, prel)
  penv:k = frq1 + kpe * frqdif
  penv2:k = frq2 + kpe * frqdif

  xout penv, penv2

endop

// smartBalance
// usage
// aout smartBalance, a1, a2, katt

opcode smartBalance(a1:a, a2:a, katt:k):a

  iatt:i = i(katt)

  a1 = dcblock(a1)
  ab:a = balance(a1, a2)
  mix:a = linseg:a(0.001, iatt + 0.0000001, 1, 1, 1)
  aout:a = ab * (mix) + a1 * (1 - mix)

  xout aout

endop

// makeRate
// usage
// irate makeRate, imidinn, krate

opcode makeRate(midinn:i, krate:k):i
  if midinn > 84 then
  irate:i = i(krate)
  else
  frq1:i = cpsmidinn(midinn)
  irate = 1 / frq1
  endif

  xout irate

endop

// stereoPolyphony
// usage
// aL, aR stereoPolyphony, a1, a2, gicount,kmode

opcode stereoPolyphony(a1:a, a2:a, gcount:i, kmode:k):(a, a)

  if (kmode == 1) then

  cnt:i = gcount % 2

  iactive:i = active:i(1)

  if (iactive > 1.) then

  if (cnt == 1) then     // Right

  aL:a = a1 * 0.5
  aR:a = a(0)

  else                   // Left

  aR = a1 * 0.5
  aL = 0

  endif

  else                   // Center

  aL = a1
  aR = a2

  endif

  else
  aL = a1
  aR = a2

  endif

  gcount = gcount + 1

  xout aL, aR

endop

chn_k "kLFOout", 2
chn_k "kLFOout2", 2

gInitPosition@global:i = ftgen(1, 0, 128, 10, 1)
gMassProfile@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
gStiffnessProfile@global:i = ftgen(3, 0, 128, -7, 0, 64, 100, 64, 0)
gDampingProfile@global:i = ftgen(4, 0, 128, -7, 1, 128, 1)
gVelocityProfile@global:i = ftgen(5, 0, 128, -7, 0, 128, 0)

turnon 10
instr 1999               // the end
  event_i "e", 0, 8
endin

instr 10
  kswitch:k init 1       // Enable, 0 to 1
  if kswitch == 1 then
  turnon 2
  endif
endin

instr 2

  aLFO:a = scantable(1, gLFO_Hz, gInitPosition, gMassProfile, gStiffnessProfile, gDampingProfile, gVelocityProfile)
  // aLFO butlp aLFO , 4
  // aLFO dcblock2 aLFO

  LFOout:k = downsamp(aLFO)

  chnset LFOout, "kLFOout"

endin

instr 1
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL

  outs aL * 0.85, aR * 0.85

endin

turnon 1
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 10 0   0.57 48 100
i 10 0.6 0.57 55 80
i 10 1.2 0.57 60 90
i 10 1.8 0.57 63 85
i 10 2.4 0.57 67 95
i 10 3   0.57 72 110
i 10 3.6 0.57 70 90
i 10 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
