<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsbuffer-modern.csd: A Buffer of Spectra
// Joachim Heintz. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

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
  cycles:k = len * kr             // number of k-cycles to write the fft-buffer
  kcount:k init 0
loop:
  ain:a = soundin(Sfile)
  fftin:f = pvsanal(ain, ifftsize, ioverlap, iwinsize, iwinshape)
  bufln:i = (len * ilength) + (ifftsize / sr)
  buf:i, tim:k pvsbuffer fftin, bufln

  loop_lt kcount, 1, cycles, loop
  xout buf, len, tim
  endif
endop

instr 1
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                  // von-Hann window
  length:i = p4
  buffer:i, len:i, k0:k FileToPvsBuf "fox.wav", fftsize, overlap, winsize, winshape, length
  tmpnt:k = linseg:k(len, p3, 0)  // reads the buffer backwards in p3 seconds
  fread:f = pvsbufread(tmpnt, buffer)
  aout:a = pvsynth(fread)
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0  5 .05  // buffer a small portion
i 1 6  5 .5  // half of total length
i 1 12 5 1  // buffer total length
e
</CsScore>
</CsoundSynthesizer>
