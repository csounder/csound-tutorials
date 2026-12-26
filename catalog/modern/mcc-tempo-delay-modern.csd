<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-tempo-delay-modern.csd: Echoes in Tempo
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

instr 1
  fback:k init 0.8                   // Feedback, 0 to 1
  damp:k init 20000                  // Damping, 20 to 20000
  mix:k init 0.5                     // Mix, 0 to 1
  level:k init 1                     // Level, 0 to 1
  bpm:k = chnget:k("HOST_BPM")
  RhyMlt:k init 4                    // Rhy mult, 1 to 16
  ClockSource:k init 0               // Internal
  DelType:k init 1                   // Simple
  width:k init 1                     // Width, 0 to 1
  if ClockSource == 0 then           // if internal clock source has been chosen...
  ktempo:k = 90                      // Tempo, 40 to 500
  else
  ktempo = chnget:k("bpm")           // tempo taken from host BPM
  ktempo = limit:k(ktempo, 40, 500)  // limit range of possible tempo values. i.e. a tempo of zero would result in a delay time of infinity.
  endif

  ktime:k = (60 * RhyMlt) / (ktempo * 8) // derive delay time. 8 in the denominator indicates that kRhyMult will be in demisemiquaver divisions
  atime:a = interp(ktime)            // interpolate k-rate delay time to create an a-rate version which will give smoother results when tempo is modulated

  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  if DelType == 0 then               // if 'simple' delay type is chosen...
  buf:a delayr 5
  tapL:a = deltap3(atime)
  tapL = tone(tapL, damp)
  delayw inL + (tapL * fback)

  buf delayr 5
  tapR:a = deltap3(atime)
  tapR = tone(tapR, damp)
  delayw inR + (tapR * fback)
  else                               // otherwise 'ping-pong' delay type must have been chosen
  // offset delay (no feedback)
  buf delayr 5
  first:a = deltap3(atime)
  first = tone(first, damp)
  delayw inL

  // left channel delay (note that 'atime' is doubled)
  buf delayr 10
  tapL = deltap3(atime * 2)
  tapL = tone(tapL, damp)
  delayw first + (tapL * fback)

  // right channel delay (note that 'atime' is doubled)
  buf delayr 10
  tapR = deltap3(atime * 2)
  tapR = tone(tapR, damp)
  delayw inR + (tapR * fback)

  // create width control. note that if width is zero the result is the same as 'simple' mode
  tapL = first + tapL + (tapR * (1 - width))
  tapR = tapR + (tapL * (1 - width))

  endif

  mixL:a = ntrpol:a(inL, tapL, mix)  // create a dry/wet mix between the dry and the effect signal
  mixR:a = ntrpol:a(inR, tapR, mix)  // create a dry/wet mix between the dry and the effect signal
  outs mixL * level, mixR * level
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
