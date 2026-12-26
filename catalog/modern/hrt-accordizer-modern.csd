<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-accordizer-modern.csd: Accordizer
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// live accordizer
// example for qutecsound
// written by joachim heintz
// may 2011
// please send bug reports and suggestions
// to jh at joachimheintz.de

gfftsiz@global:i = 1024         // fft size
govlap@global:i = gfftsiz / 4   // overlap
gwinsiz@global:i = gfftsiz * 2  // window size
gwintyp@global:i = 1            // von hann window

opcode ShowLED_a(Soutchan:S, asig:a, ktrig:k, kdb:k, kdbrange:k):void
  // shows an audiosignal in an outvalue channel, in dB or raw amplitudes
  // Soutchan: string as name of the outvalue channel
  // asig: audio signal to be shown
  // kdispfreq: refresh frequency of the display (Hz)
  // kdb: 1 = show as db, 0 = show as raw amplitudes (both in the range 0-1)
  // kdbrange: if idb=1: which dB range is shown
  dispval:k = max_k(asig, ktrig, 1)
  if kdb != 0 then
  kdb = dbfsamp(dispval)
  val:k = (kdbrange + kdb) / kdbrange
  else
  val = dispval
  endif
  if ktrig == 1 then

  endif
endop

opcode ShowOver_a(Soutchan:S, asig:a, ktrig:k, hold:k):void
  // shows if asig has been larger than 1 and stays khold seconds
  // Soutchan: string as name of the outvalue channel
  // kdispfreq: refresh frequency of the display (Hz)
  kon:k init 0
  tim:k = times:k()
  kstart:k init 0
  end:k init 0
  hold = (hold < 0.01 ? 0.01 : hold) // avoiding too short hold times
  kmax:k = max_k(asig, ktrig, 1)
  if kon == 0 && kmax > 1 && ktrig == 1 then
  kstart = tim
  end = kstart + hold

  kon = 1
  endif
  if kon == 1 && tim > end && ktrig == 1 then

  kon = 0
  endif
endop

opcode Y_x4p_k(kx:k, kx1:k, kx2:k, ky1:k, ky2:k):k
  // calculates y from two given points in x dimension, two in y dimension, and an x input, at i-rate
  kmm:k = (ky2 - ky1) / (kx2 - kx1)
  knn:k = ky1 - kmm * kx1
  ky:k = kmm * kx + knn
  xout ky
endop

instr 1                         // master instrument
  // ;get live input
  inchnl:k init 1               // inchnl, 1 to 1e+12
  LiveInPre:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  ingaindb:k init 0.276923      // Input gain, -40 to 12
  LiveInGain:k = ampdb(ingaindb)
  LiveInPost:a = LiveInPre * LiveInGain

  // ;show live input
  gTrigDisp@global:k = metro(10)
  gshowdb@global:k init 1       // Range, 0 to 1: raw amps | dB
  gdbrange@global:k init 50     // dbrange, 1 to 1e+12
  ShowLED_a "LiveInPre", LiveInPre, gTrigDisp, gshowdb, gdbrange
  ShowOver_a "LiveInPreOver", LiveInPre, gTrigDisp, 2
  ShowLED_a "LiveInPost", LiveInPost, gTrigDisp, gshowdb, gdbrange
  ShowOver_a "LiveInPostOver", LiveInPost, gTrigDisp, 2

  // ;get values for transpositions
  rmstim:k init 0.001           // Accordizer: Current RMS, 0.001 to 1
  threshup:k init -20           // Accordizer: Upper threshold, -50 to 0
  centup:k init 50              // centup, 0 to 1e+12
  threshlow:k init -40          // Accordizer: Lower threshold, -50 to 0
  centlow:k init 450            // centlow, 0 to 1e+12

  // ;analyze rms and show it
  trig:k = metro(1)
  krms:k = rms(LiveInPost, 1)
  kdb:k = dbamp(krms)
  meanamp:k = max_k(LiveInPost, trig, 1)

  // ;calculate transposition values from current rms
  kcent:k = Y_x4p_k(kdb, threshlow, threshup, centlow, centup)
  if centup < centlow then      // change names if kcentlow is larger than kcentup
  centupcp:k = centup
  centup = centlow
  centlow = centupcp
  endif
  kcent = (kcent < centlow ? centlow : (kcent > centup ? centup : kcent))

  // ;perform fft and create 6 transposition values
  fbas:f = pvsanal(LiveInPost, gfftsiz, govlap, gwinsiz, gwintyp)
  ftrans1:f = pvscale(fbas, cent(kcent))
  ftrans2:f = pvscale(fbas, cent(2 * kcent))
  ftrans3:f = pvscale(fbas, cent(3 * kcent))
  ftrans4:f = pvscale(fbas, cent(-kcent))
  ftrans5:f = pvscale(fbas, cent(-2 * kcent))
  ftrans6:f = pvscale(fbas, cent(-3 * kcent))

  // ;resynthesize and mix
  trans1:a = pvsynth(ftrans1)
  trans2:a = pvsynth(ftrans2)
  trans3:a = pvsynth(ftrans3)
  trans4:a = pvsynth(ftrans4)
  trans5:a = pvsynth(ftrans5)
  trans6:a = pvsynth(ftrans6)
  mix:a = trans1 + trans2 + trans3 + trans4 + trans5 + trans6

  // ;output
  outgaindb:k init -0.696774    // Output gain, -40 to 12
  aout:a = mix * ampdb(outgaindb)
  outs aout * 0.38, aout * 0.38

  // ;show output
  ShowLED_a "out", aout, gTrigDisp, gshowdb, gdbrange
  ShowOver_a "outover", aout, gTrigDisp, 2

endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
