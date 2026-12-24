<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-convolve-live-modern.csd: Live Convolution
// Øyvind Brandtsegg, Sigurd Saue. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// create IR table
gIR_record@global:i = ftgen(0, 0, 131072, 2, 0)

instr Input

  ain:a = diskin:a("beats.wav", 1, 0, 1)
  chnset ain, "input"
  if timeinsts() < 2 then
  outch 2, ain * 0.35
  endif
endin

instr Record_IR

  // set p3 to table duration
  p3 = ftlen(gIR_record) / sr
  skip:i = p4
  rlen:i = p5

  // mimic live input for impulse response
  snd:a = diskin:a("fox.wav", 1, skip)
  amp:a = linseg:a(0, 0.01, 1, rlen, 1, 0.01, 0)
  snd *= amp

  // fill IR table
  ndx_IR:a = line:a(0, p3, ftlen(gIR_record))
  tablew snd, ndx_IR, gIR_record

  // send 1 at first k-cycle, otherwise 0
  trig:k init 1
  chnset trig, "conv_update"
  trig = 0

  // output the IR for reference
  outch 1, snd * 0.7

endin

instr Convolver

  // receive information about updating the table
  update:k = chnget:k("conv_update")

  // different dB values for the different IR
  kdB:k[] = fillarray:k(-34, -35, -40, -28, -40, -40, -40)
  indx:k init -1
  if update == 1 then
  indx += 1
  endif

  // apply live convolution
  ain:a = chnget:a("input")
  conv:a = liveconv(ain, gIR_record, 2048, update, 0)
  outch 2, conv * ampdb(kdB[indx]) * 0.7

endin
</CsInstruments>
<CsScore>
// play input sound alone first
i "Input" 0 15.65

// record impulse response multiple times
//                   skip  IR_dur
i "Record_IR" 2  1 0.17 0.093
i .           4  . 0.50 0.13
i .           6  . 0.76 0.19
i .           8  . 0.97 0.12
i .           10 . 1.72 0.12
i .           12 . 2.06 0.12
i .           14 . 2.37 0.27

// convolve continuously
i "Convolver" 2 13.65
</CsScore>
</CsoundSynthesizer>
