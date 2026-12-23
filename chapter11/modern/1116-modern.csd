<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1116-modern.csd: A Cloud of Grains
// Rajmil Fischman, 1997. From The Csound Book, chapter 11. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i      = ftgen(1, 0, 8192, 10, 1)  // grain waveform
CloudEnv@global:i  = ftgen(2, 0, 1024, 9, 0.5, 1, 0)  // overall amplitude, half sine
GrainDur@global:i  = ftgen(3, 0, 2048, 7, 1, 996, 0, 64, 0.3, 64, 0, 256, 0.3, 256, 0.7, 512, 0.52)  // grain duration
GrainEnv@global:i  = ftgen(4, 0, 1024, 9, 0.5, 1, 0)  // grain envelope, half sine
LowLimit@global:i  = ftgen(5, 0, 2048, 7, 1, 1024, 0.2, 256, 1, 512, 0, 256, 0.9)  // lower band limit
HighLimit@global:i = ftgen(6, 0, 2048, 7, 0, 1024, 0.8, 256, 0.5, 512, 1, 256, 0.8)  // upper band limit
Ratio@global:i     = ftgen(7, 0, 2048, 7, 0, 128, 1, 128, 0.16, 128, 0.637, 512, 0.23, 128, 0.24, 256, 0.8, 256, 0.3)  // c/m ratio
Index@global:i     = ftgen(8, 0, 2048, 7, 0, 256, 0.1, 256, 0.25, 256, 0.55, 128, 0.42, 128, 0.8, 256, 1, 512, 0.4, 256, 0.7)  // FM index
PanPath@global:i   = ftgen(9, 0, 2048, 9, 0.5, 0.3, 90, 0.7, 0.5, 90, 1.6, 0.7, 90, 2.3, 0.9, 90, 7.8, 1, 90)  // pan
Scatter@global:i   = ftgen(10, 0, 2048, 10, 1, 1)  // scatter

// gains for a position: -1 is the left speaker, 1 the right, and beyond them is allowed
opcode WidePan(pan:k):(k, k)
  left:k = 0
  right:k = 0
  if pan < -1 then
    left = 2 / (1 + pan * pan)
  elseif pan > 1 then
    right = 2 / (1 + pan * pan)
  else
    left = sqrt(0.5) * (1 - pan) / sqrt(1 + pan * pan)
    right = sqrt(0.5) * (1 + pan) / sqrt(1 + pan * pan)
  endif
  xout(left, right)
endop

// a value that follows a table from its lowest to its highest setting during the note
opcode Between(low:i, high:i, table:i):(k)
  xout(low + oscil1:k(0, high - low, p3, table))
endop

instr 1116
  amp:i = p4
  ampTable:i = p5
  waveTable:i = p9
  grainEnvTable:i = p10
  maxPan:i = p23
  panTable:i = p24
  maxScatter:i = p25
  scatterTable:i = p26
  seed:i = p27

  // the shape of the cloud
  env:k = oscil1(0, amp, p3, ampTable)
  grainDur:k = Between(p6 / 1000, p7 / 1000, p8)       // milliseconds to seconds
  rate:k = 1 / grainDur
  low:k = Between(p11, p12, p13)             // frequency band
  high:k = Between(p14, p15, p16)
  ratio:k = Between(p17, p18, p19)           // FM settings of the grains
  index:k = Between(p20, p21, p22)

  // position: a path, plus a random scatter for each grain
  scatter:k = randh(oscil1:k(0, maxScatter, p3, scatterTable), rate, seed / 5)
  pan:k = oscil1:k(0, maxPan, p3, panTable) + scatter
  left:k, right:k = WidePan(pan)

  // one stream of grains
  grainEnv:a = poscil(1, rate, grainEnvTable)
  grainFreq:k = low + (high - low) / 2 + randh:k((high - low) / 2, rate, seed)
  grainAmp:a = 0.75 - randh:a(0.25, grainFreq, seed / 3)
  grain:a = foscili(grainEnv, grainFreq, 1, ratio, index, waveTable)

  // a random delay, so that the grains do not line up
  wait:k = grainDur / 2 + randi:k(grainDur / 2, rate, seed / 2) + 1 / kr
  line1:a delayr p7 / 1000 + 2 / kr
  late:a = deltapi(wait)
  delayw(grainAmp * grain)

  // Doppler shift: speakers 10 meters apart, sound at 331.45 meters per second
  line2:a delayr (maxPan + maxScatter) * 5 / 331.45 + 2 / kr
  moving:a = deltapi(abs(pan) * 5 / 331.45 + 1 / kr)
  delayw(late)

  out(env * left * moving, env * right * moving)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  efun  dmin  dmax  dfun  wave  genv  lmin  lmax  lfun  umin  umax  ufun  cmin  cmax  cfun  imin  imax  ifun  pan  pfun  sct  sfun  seed
i 1116  0     20   0.3  2     10    30    3     1     4     1000  2500  5     2500  4670  6     1     4     7     1     8     8     1.5  9     1    10    0.5
</CsScore>
</CsoundSynthesizer>
