<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-spectral-buffer-modern.csd: A Circular Spectral Buffer
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)
// http://iainmccurdy.org/csound.html

// FFT attribute tables
gFFTattributes1@global:i = ftgen(0, 0, 4, -2, 64, 32, 64, 1)
gFFTattributes2@global:i = ftgen(0, 0, 4, -2, 128, 64, 128, 1)
gFFTattributes3@global:i = ftgen(0, 0, 4, -2, 256, 128, 256, 1)
gFFTattributes4@global:i = ftgen(0, 0, 4, -2, 512, 128, 512, 1)
gFFTattributes5@global:i = ftgen(0, 0, 4, -2, 1024, 256, 1024, 1)
gFFTattributes6@global:i = ftgen(0, 0, 4, -2, 2048, 512, 2048, 1)
gFFTattributes7@global:i = ftgen(0, 0, 4, -2, 4096, 1024, 4096, 1)
gFFTattributes8@global:i = ftgen(0, 0, 4, -2, 8192, 2048, 8192, 1)

opcode pvsbuffer_module(ain:a, speed:k, kbuflen:k, kscale:k, feedback:k, kmix:k, lev:k, FFTsize:i, overlap:i, winsize:i, wintype:i):(a, k, k)
  PhOffset:k = 0
  trig:k = changed(kbuflen)
  ibuflen:i = 1
  speed init 1
  kscale init 1
  if trig == 1 then
  reinit UPDATE
  endif
UPDATE:
  ibuflen = i(kbuflen)
  iphasor:i = ftgen(0, 0, 65536, 7, 0, 65536, 1)  // wave shape for a moving phase pointer
  aread:a = osciliktp(speed / ibuflen, iphasor, PhOffset) // create moving pointer to read from buffer
  kread:k = downsamp(aread)
  kread = kread * ibuflen
  aFB:a init 0
  f_anal:f = pvsanal(ain + aFB, FFTsize, overlap, winsize, wintype) // analyse the audio signal that was created in instrument 1. output an f-signal.
  buffer:i, time:k pvsbuffer f_anal, ibuflen      // buffer fsig
  rireturn
  handle:k init buffer                            // initialise handle to buffer
  f_buf:f = pvsbufread(kread, handle)             // read buffer
  f_scale:f = pvscale(f_buf, kscale)              // rescale frequencies
  aresyn:a = pvsynth(f_scale)                     // resynthesize the f-signal as an audio signal
  aFB = dcblock2(aresyn * feedback)               // create feedback signal for next pass and block DC offset accumulation
  amix:a = ntrpol:a(ain, aresyn, kmix)            // create dry/wet mix
  xout amix * lev, time / ibuflen, kread / ibuflen
endop

instr 1
  inL:a = diskin2:a("fox.wav", 1, 0, 1)           // the live input
  inR:a = inL
  // ainL,ainR diskin "SynthPad.wav",1,0,1 ;USE FOR TESTING
  speed:k init 1                                  // speed, 0 to 4
  buflen:k init 5                                 // buflen, 0.1 to 20
  semis:k init 0                                  // semis, -24 to 24
  cents:k init 0                                  // cents, -100 to 100
  semis init 0
  cents init 0
  kscale:k = semitone(semis) * cent(cents)
  kscale init 1
  buflen init 1
  speed init 1
  mix:k init 1                                    // mix, 0 to 1
  feedback:k init 0                               // FB, 0 to 1.5
  lev:k init 0.5                                  // lev, 0 to 1
  mix init 1
  feedback init 0
  lev init 0.5

  // set FFT attributes
  att_table:k init 5                              // att_table, 1 to 8
  att_table init 5
  trig:k = changed(att_table)
  if trig == 1 then
  reinit update
  endif
update:
  FFTsize:i = table:i(0, gFFTattributes1 + i(att_table) - 1)
  overlap:i = table:i(1, gFFTattributes1 + i(att_table) - 1)
  winsize:i = table:i(2, gFFTattributes1 + i(att_table) - 1)
  wintype:i = table:i(3, gFFTattributes1 + i(att_table) - 1)

  outL:a, write:k, read:k pvsbuffer_module inL, speed, buflen, kscale, feedback, mix, lev, FFTsize, overlap, winsize, wintype
  outR:a, k1:k, k1 pvsbuffer_module inR, speed, buflen, kscale, feedback, mix, lev, FFTsize, overlap, winsize, wintype
  outs outL, outR

  trig = metro(kr / (ksmps * 2))
  if trig == 1 then
  Smsg:S = sprintfk("size(%d, 3)", write * 490)
  chnset Smsg, "RecIndic"
  Smsg = sprintfk("size(%d, 3)", read * 490)
  chnset Smsg, "PlayIndic"
  endif
endin
</CsInstruments>
<CsScore>
i 1 0.1 36
</CsScore>
</CsoundSynthesizer>
