<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-deltap3-modern.csd: A Tap with Cubic Interpolation
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsig@global:a init 0
gdel@global:i = 1               // delay time in seconds

instr 1

  ain:a = pluck(0.7, 440, 1000, 0, 1)
  outs ain, ain

  vincr gsig, ain               // send to global delay
endin

instr 2

  feedback:i = p4

  buf2:a delayr gdel
  delL:a = deltap3(0.4)         // first tap (on left channel)
  delM:a = deltap3(1)           // second tap (on middle channel)
  delayw gsig + (delL * feedback)

  buf3:a delayr gdel
  del:k = line:k(1, p3, 0.01)   // vary delay time
  delR:a = deltap3(0.65 * del)  // one pitch changing tap (on the right chn.)
  delayw gsig + (delR * feedback)
  // make a mix of all deayed signals
  outs delL + delM, delR + delM

  clear gsig
endin
</CsInstruments>
<CsScore>
i 1 0 1
i 1 3 1
i 2 0 3 0  // no feedback
i 2 3 8 .8  // lots of feedback
e
</CsScore>
</CsoundSynthesizer>
