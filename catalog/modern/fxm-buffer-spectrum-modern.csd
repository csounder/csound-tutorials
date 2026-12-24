<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-buffer-spectrum-modern.csd: Play a Spectrum from Memory
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

opcode FileToPvsBuf(Sfile:S, ifftsize:i, ioverlap:i, iwinsize:i, iwinshape:i):(i, i, k)

  // [writes an audio file at the first k-cycle to a fft-buffer (via pvsbuffer)]
  ktimek:k = timeinstk()

  if ktimek == 1 then
  len:i = filelen(Sfile)
  cycles:k = len * kr             // number of k-cycles to write the fft-buffer
  kcount:k init 0

loop:
  ain:a = soundin(Sfile)
  fftin:f = pvsanal(ain, ifftsize, ioverlap, iwinsize, iwinshape)
  buf:i, tim:k pvsbuffer fftin, len + (ifftsize / sr)
  loop_lt kcount, 1, cycles, loop
  xout buf, len, tim

  endif

endop

instr 1

  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                  // von-Hann window
  buffer:i, len:i, k0:k FileToPvsBuf "fox.wav", fftsize, overlap, winsize, winshape
  tmpnt:k = linseg:k(len, p3, 0)  // reads the buffer backwards in p3 seconds
  fread:f = pvsbufread(tmpnt, buffer)
  aout:a = pvsynth(fread)
  outall aout

endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
