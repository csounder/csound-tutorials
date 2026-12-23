<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-12voicechorus-modern.csd: Twelve-Voice Chorus
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, .05)  // Slow & fast sines
Tab3@global:i = ftgen(3, 0, 8193, 7, -1, 4096, 1, 4096, -1)  // Triangle

instr 1               // 12 Voice Chorus with random LFO rates and spread pan

  levl:i = p4 * 0.3   // Output level
  idelay:i = p5 / 1000 // Delay in ms
  dpth:i = p6 / 1000  // Depth in ms
  imax:i = p7 - p8    // Maximum LFO rate
  imin:i = p8         // Minimum LFO rate
  wave:i = p9         // LFO waveform

  ain:a = soundin("marimba.aif")

  ain = ain * levl
  i01:i = rnd(imax)
  i02:i = rnd(imax)
  i03:i = rnd(imax)
  i04:i = rnd(imax)
  i05:i = rnd(imax)
  i06:i = rnd(imax)
  i07:i = rnd(imax)
  i08:i = rnd(imax)
  i09:i = rnd(imax)
  i10:i = rnd(imax)
  i11:i = rnd(imax)
  i12:i = rnd(imax)
  lfo01:a = oscil:a(dpth, i01 + imin, wave)
  lfo02:a = oscil:a(dpth, i02 + imin, wave, 0.08)
  lfo03:a = oscil:a(dpth, i03 + imin, wave, 0.17)
  lfo04:a = oscil:a(dpth, i04 + imin, wave, 0.25)
  lfo05:a = oscil:a(dpth, i05 + imin, wave, 0.33)
  lfo06:a = oscil:a(dpth, i06 + imin, wave, 0.42)
  lfo07:a = oscil:a(dpth, i07 + imin, wave, 0.50)
  lfo08:a = oscil:a(dpth, i08 + imin, wave, 0.58)
  lfo09:a = oscil:a(dpth, i09 + imin, wave, 0.67)
  lfo10:a = oscil:a(dpth, i10 + imin, wave, 0.75)
  lfo11:a = oscil:a(dpth, i11 + imin, wave, 0.83)
  lfo12:a = oscil:a(dpth, i12 + imin, wave, 0.92)
  temp:a delayr idelay + dpth + 0.1
  a01:a = deltapi(idelay + lfo01)
  a02:a = deltapi(idelay + lfo02)
  a03:a = deltapi(idelay + lfo03)
  a04:a = deltapi(idelay + lfo04)
  a05:a = deltapi(idelay + lfo05)
  a06:a = deltapi(idelay + lfo06)
  a07:a = deltapi(idelay + lfo07)
  a08:a = deltapi(idelay + lfo08)
  a09:a = deltapi(idelay + lfo09)
  a10:a = deltapi(idelay + lfo10)
  a11:a = deltapi(idelay + lfo11)
  a12:a = deltapi(idelay + lfo12)
  delayw ain
  outs1 a01 + a02 * 0.95 + a03 * 0.9 + a04 * 0.85 + a05 * 0.79 + a06 * 0.74 + a07 * 0.67 + a08 * 0.6 + a09 * 0.52 + a10 * 0.42 + a11 * 0.3
  outs2 a02 * 0.3 + a03 * 0.42 + a04 * 0.52 + a05 * 0.6 + a06 * 0.67 + a07 * 0.74 + a08 * 0.79 + a09 * 0.85 + a10 * 0.9 + a11 * 0.95 + a12

endin
</CsInstruments>
<CsScore>
// Delay and Depth in ms
// Max and Min in Hz

// LFOs
//  Strt Leng Levl Delay Depth Max  Min  Wave
i 1 0.00 1.47 1.00 10.0  5.00  0.75 0.50 3
e
</CsScore>
</CsoundSynthesizer>
