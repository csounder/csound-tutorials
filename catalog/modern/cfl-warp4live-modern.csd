<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-warp4live-modern.csd: Warp4Live
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gwarp@global:i = ftgen(1000, 0, 32768, -7, 0, 32768, 49152) // bin n moves to bin 1.5n

opcode warp(numbins:i, ampin:i, ampout:i, iwarp:i, freqout:i, freqin:i, icount:i):void

  // make sure we start with an empty table
  iclear:i = ftgen(0, 0, numbins, -2, 0)

  tablecopy ampout, iclear
  tablecopy freqout, freqin
  tablecopy icount, iclear

  index:k = 0

loop:

  kwarp:k = tab:k(index, iwarp)
  kwarp = round(kwarp)
  Amp:k = tab:k(index, ampin)

  Freq:k = tab:k(index, freqin)

  AmpTest:k = tab:k(kwarp, ampout)
  test:k = tab:k(kwarp, icount)
  tablew 1 / (test + 1), kwarp, icount

  AmpAdd:k = AmpTest

  if (test=0) then
  tablew Freq, kwarp, freqout
  tablew Amp, kwarp, ampout
  elseif (Amp > AmpTest) then
  tablew Freq, kwarp, freqout
  tablew Amp + AmpAdd, kwarp, ampout
  else
  tablew Amp + AmpAdd, kwarp, ampout
  endif

  index = index + 1

  if (index < numbins) kgoto loop

  vmultv ampout, icount, numbins

endop

instr 1

  Count1:i = ftgen(0, 0, 32768, 2, 0)
  ampin:i = ftgen(0, 0, 32768, 2, 0)
  ampout:i = ftgen(0, 0, 32768, 2, 0)
  freqin:i = ftgen(0, 0, 32768, 2, 0)
  freqout:i = ftgen(0, 0, 32768, 2, 0)

  Count2:i = ftgen(0, 0, 32768, 2, 0)
  ampin2:i = ftgen(0, 0, 32768, 2, 0)
  ampout2:i = ftgen(0, 0, 32768, 2, 0)
  freqin2:i = ftgen(0, 0, 32768, 2, 0)
  freqout2:i = ftgen(0, 0, 32768, 2, 0)

  kfftsize:k init 2048
  kol:k init 2
  windmult:k init 2
  kwindtype:k init 1

  kfftsize init 2048                     // fftsize
  kol init 2                             // ol
  windmult init 2                        // window
  kwindtype init 0                       // windtype

  trig:k = changed(kfftsize, kol, windmult, kwindtype)
  if trig=1 then
  reinit pass
  endif

pass:

  ifftsize:i = i(kfftsize)
  iol:i = i(kol)
  NumBins:i = ifftsize / 2 + 1
  hop:i = ifftsize / iol
  iwindow:i = ifftsize * i(windmult)
  iwindtype:i = i(kwindtype)

  if (hop >= ifftsize) then
  hop = hop / 2
  endif

  if (hop < 16) then
  hop = 16
  endif

  dry:k = 0                              // chnget "dry"
  // kdry port kdry, 0.01
  wet:k = 1                              // chnget "wet"
  // kwet port kwet, 0.01
  in1:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  in2:a = in1
  // ain1 diskin2 "/Applications/Max5/examples/sounds/cherokee.aif", 1, 0, 1

  lock:k init 0                          // lock
  freez:k init 0                         // freez
  denorm in1
  denorm in2

  fsig1:f = pvsanal(in1, ifftsize, hop, iwindow, iwindtype)
  fsig2:f = pvsanal(in2, ifftsize, hop, iwindow, iwindtype)

  fsigfreez:f = pvsfreeze(fsig1, freez, freez)
  fsigfreez2:f = pvsfreeze(fsig2, freez, freez)

  del:i = iwindow / sr
  out3:a = delay(in1, del)
  out4:a = delay(in2, del)

  // export fsig to tables
  flag:k = pvsftw(fsigfreez, ampin, freqin)
  if (flag > 0) then                     // only proc when frame is ready

  // warp
  warp NumBins, ampin, ampout, gwarp, freqout, freqin, Count1

  // read modified data back to fsrc
  pvsftr fsigfreez, ampout, freqout

  endif

  // export fsig to tables
  flag = pvsftw(fsigfreez2, ampin2, freqin2)
  if (flag > 0) then                     // only proc when frame is ready

  // warp
  warp NumBins, ampin2, ampout2, gwarp, freqout2, freqin2, Count2

  // read modified data back to fsrc
  pvsftr fsigfreez2, ampout2, freqout2

  endif

  out1:a = pvsynth(fsigfreez)
  out2:a = pvsynth(fsigfreez2)

  outs (out1 * wet) + (out3 * dry), (out2 * wet) + (out4 * dry)
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
