<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-inverted-chorus-modern.csd: Stereo from Mono: Chorus Upside Down
// Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0)

opcode modulate(ain:a, freq:k, amp:k, type:k, kdelay:k, maxtime:i):a
  if type == 0 then
  mod:a = jspline:a(amp, freq, freq)
  elseif type == 1 then
  mod = poscil:a(amp, freq, 1)
  elseif type == 2 then
  mod = poscil:a(amp, freq, 2)
  endif

  aout:a = vdelay3(ain, kdelay * (1.00001 + mod), maxtime)
  xout aout
endop

instr 1                              // Inputs and control
  ginput@global:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  // gainput diskin2 "file.wav", 1
  gflutter_type@global:k init 0      // flutter_type, 0 to 2: Jitter | Sine | Triangle
  gflutter_freq@global:k init 0.694  // flutter_freq, 0.1 to 10
  gflutter_amt@global:k init 0.007   // flutter_amt, 0 to 0.05
  gdelay_adt@global:k init 3.852     // delay_adt, 0.1 to 15
  gwidth_adt@global:k init 0.77      // width_adt, 0 to 1
  gon_adt@global:k init 1            // on_adt, 0 to 1
  glevel_adt@global:k init 1         // level_adt, 0 to 1
endin

instr 17                             // Phase inverted chorus
  if gon_adt == 1 then
  flutter:a = modulate(ginput, gflutter_freq, gflutter_amt, gflutter_type, gdelay_adt, 100)

  out1:a = (ginput + (flutter * gwidth_adt)) * glevel_adt
  out2:a = (ginput - (flutter * gwidth_adt)) * glevel_adt
  else
  out1 = ginput * glevel_adt
  out2 = ginput * glevel_adt
  endif
  outs out1 * 0.36, out2 * 0.36
endin
</CsInstruments>
<CsScore>
i 1  0 30
i 17 0 30
</CsScore>
</CsoundSynthesizer>
