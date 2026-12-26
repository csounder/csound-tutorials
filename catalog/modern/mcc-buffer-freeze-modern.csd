<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-buffer-freeze-modern.csd: Freeze a Moment
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

gDispBuffer@global:i = ftgen(1, 0, -600, 2, 0)  // define live audio buffer table for display. It makes sense if this corresponds to the display size in pixels.
gAudBuffer@global:i = ftgen(2, 0, 2^18, 10, 0)  // define live audio buffer table

instr 1
  aL:a = diskin2:a("fox.wav", 1, 0, 1)          // the live input
  aR:a = aL
  freeze:k = lfo:k(1, 0.4, 3)                   // the freeze button goes on and off by itself

  offset:k init 0
  InGain:k init 1                               // Input gain, 0 to 8
  aL *= InGain
  aR *= InGain
  DryGain:k init 1                              // Dry gain, 0 to 8
  FreezeGain:k init 1                           // Freeze gain, 0 to 8

  if freeze == 0 then                           // if writing to table mode...

  // write audio to table
  aptr:a = phasor:a(sr / ftlen(gAudBuffer))
  tablew aL, aptr, gAudBuffer, 1

  offset = downsamp(aptr)                       // amount of offset added to freeze read pointer (NB. audio buffer does not scroll)

  if metro(sr * ftlen(gDispBuffer) / ftlen(gAudBuffer)) == 1 then // update according to size of display table and size of audio buffer
  tablew k(aL), ftlen(gDispBuffer), gDispBuffer // write current audio sample value (as a downsampled krate value) to table

  // shunt entire table contents one step to the right
  kcount:k = 0
loop:
  val:k = table:k(kcount + 1, gDispBuffer)
  tablew val, kcount, gDispBuffer
  loop_lt kcount, 1, ftlen(gDispBuffer), loop

  chnset "tablenumber(1)", "table"              // update table display

  endif
  outs (aL * DryGain) * 0.85, (aR * DryGain) * 0.85

  else                                          // otherwise freeze/read mode

  kptr:k = 1                                    // Pointer, 0 to 1
  porttime:k = linseg:k(0, 0.001, 0.01)
  kptr = portk(kptr, porttime)
  kptr = wrap:k(kptr + offset, 0, 1)
  sig:a = mincer:a(a(kptr * (ftlen(gAudBuffer) / sr)), 1, 1, gAudBuffer, 0, 1024)
  outs (sig * FreezeGain) * 0.85, (sig * FreezeGain) * 0.85

  endif

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
