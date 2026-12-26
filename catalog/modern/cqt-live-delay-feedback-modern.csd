<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-live-delay-feedback-modern.csd: Delay with Feedback, Played by Hand
// Joachim Heintz. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example for CsoundQt
// written by joachim heintz
// may 2011
// please send bug reports and suggestions
// to jh at joachimheintz.de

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
  hold = (hold < 0.01 ? 0.01 : hold)  // avoiding too short hold times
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

instr 1                               // master instrument
  // ;set maximum delay
  maxdel:i = 10
  // ;get live input
  inchnl:k init 1                     // inchnl, 1 to 1e+12
  LiveInPre:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  ingaindb:k init 0                   // Input gain, -40 to 12
  LiveInGain:k = ampdb(ingaindb)
  LiveInPost:a = LiveInPre * LiveInGain

  // ;show live input
  gTrigDisp@global:k = metro(10)
  gshowdb@global:k init 1             // Range, 0 to 1: raw amps | dB
  gdbrange@global:k init 0            // Range in dB, 1 to 1e+12
  ShowLED_a "LiveInPre", LiveInPre, gTrigDisp, gshowdb, gdbrange
  ShowOver_a "LiveInPreOver", LiveInPre, gTrigDisp, 2
  ShowLED_a "LiveInPost", LiveInPost, gTrigDisp, gshowdb, gdbrange
  ShowOver_a "LiveInPostOver", LiveInPost, gTrigDisp, 2

  // ;delay and feedback amount
  kdeltim:k init 0                    // Delay and feedback: Time, 0 to 10
  fbamnt:k init 0                     // Delay and feedback: Feedback amount, 0 to 1
  adeltim:a = kdeltim
  del:a init 0
  delin:a = LiveInPost + del * fbamnt
  del = vdelay3(delin, adeltim * 1000, maxdel * 1000)

  // ;mix and output
  kmix:k init 0                       // mix, 0 to 1
  outgaindb:k init 0                  // Output gain, -40 to 12
  kgain:k = ampdb(outgaindb)
  amix:a = del * kmix + LiveInPost * (1 - kmix)
  aout:a = amix * kgain
  outch 1, aout, 2, aout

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
