<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-twelve-voice-chorus-modern.csd: Multichorus, Twelve Voices
// Matthew Hines and Colman O'Reilly. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 8193, 7, -1, 4096, 1, 4096, -1)  // Triangle

instr 1
  trig:k = metro(100)
  if (trig == 1) then
  gdelay@global:k init 20                    // Delay in ms, 10 to 50
  gdepth@global:k init 4                     // Depth in ms, 0 to 9
  gmax@global:k init 0.3                     // Speed, 0.05 to 4

  grandon@global:k init 0
  endif
endin

instr 2

  kmax:k = tonek(gmax, 20)
  depth:k = tonek(gdepth / 1000, 20)
  kdelay:k = tonek(gdelay / 1000, 20)

  levl:k = 1 * 0.3                           // Output level

  in1:a = diskin2:a("zGuitar.wav", 1, 0, 1)  // the sound that goes in
  in2:a = in1

  ain:a = (in1 + in2) * 0.5
  ain = ain * levl

  lfo01:a = oscili:a(depth, kmax, 3)
  lfo02:a = oscili:a(depth, kmax, 3, 0.08)
  lfo03:a = oscili:a(depth, kmax, 3, 0.17)
  lfo04:a = oscili:a(depth, kmax, 3, 0.25)
  lfo05:a = oscili:a(depth, kmax, 3, 0.33)
  lfo06:a = oscili:a(depth, kmax, 3, 0.42)
  lfo07:a = oscili:a(depth, kmax, 3, 0.50)
  lfo08:a = oscili:a(depth, kmax, 3, 0.58)
  lfo09:a = oscili:a(depth, kmax, 3, 0.67)
  lfo10:a = oscili:a(depth, kmax, 3, 0.75)
  lfo11:a = oscili:a(depth, kmax, 3, 0.83)
  lfo12:a = oscili:a(depth, kmax, 3, 0.92)

  temp:a delayr 5                            // (i(kdelay) + i(kdepth) +.1)
  a01:a = deltapi(kdelay + lfo01)
  a02:a = deltapi(kdelay + lfo02)
  a03:a = deltapi(kdelay + lfo03)
  a04:a = deltapi(kdelay + lfo04)
  a05:a = deltapi(kdelay + lfo05)
  a06:a = deltapi(kdelay + lfo06)
  a07:a = deltapi(kdelay + lfo07)
  a08:a = deltapi(kdelay + lfo08)
  a09:a = deltapi(kdelay + lfo09)
  a10:a = deltapi(kdelay + lfo10)
  a11:a = deltapi(kdelay + lfo11)
  a12:a = deltapi(kdelay + lfo12)
  delayw ain
  // rireturn

  outL:a = (a01 + a02 * 0.95 + a03 * 0.9 + a04 * 0.85 + a05 * 0.79 + a06 * 0.74 + a07 * 0.67 + a08 * 0.6 + a09 * 0.52 + a10 * 0.42 + a11 * 0.3)
  outR:a = (a02 * 0.3 + a03 * 0.42 + a04 * 0.52 + a05 * 0.6 + a06 * 0.67 + a07 * 0.74 + a08 * 0.79 + a09 * 0.85 + a10 * 0.9 + a11 * 0.95 + a12)

  outs outL, outR

endin
</CsInstruments>
<CsScore>
i 1 0 12
i 2 0 12
e
</CsScore>
</CsoundSynthesizer>
