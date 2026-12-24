<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsbufread-modern.csd: A Drum Loop Backwards, Band by Band
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; example written by joachim heintz 2009
// additions by Menno Knevel 2021

opcode FileToPvsBuf(Sfile:S, ifftsize:i, ioverlap:i, iwinsize:i, iwinshape:i, ilength:i):(i, i, k)
  // ;writes an audio file at the first k-cycle to a fft-buffer (via pvsbuffer)
  ktimek:k = timeinstk()
  if ktimek == 1 then
  len:i = filelen(Sfile)
  cycles:k = len * kr                          // number of k-cycles to write the fft-buffer
  kcount:k init 0
loop:
  ain:a = soundin(Sfile)
  fftin:f = pvsanal(ain, ifftsize, ioverlap, iwinsize, iwinshape)
  bufln:i = len + (ifftsize / sr)
  buf:i, tim:k pvsbuffer fftin, bufln
  loop_lt kcount, 1, cycles, loop
  xout buf, len, tim
  endif
endop

instr 1
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                               // von-Hann window
  length:i = p4
  buffer:i, len:i, k0:k FileToPvsBuf "beats.wav", fftsize, overlap, winsize, winshape, length
  tmpnt:k = linseg:k(len, p3, 0)               // reads the buffer backwards in p3 seconds
  fread:f = pvsbufread(tmpnt, buffer, p4, p5)  // use the filter options
  aout:a = pvsynth(fread)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
//    low  high
i 1 0  5 100  1000  // filter to this range
i 1 5  5 1000 10000  // ...and to this range
i 1 10 5 0    0  // no filtering, equal to not using ilo and ihi at all!
e
</CsScore>
</CsoundSynthesizer>
