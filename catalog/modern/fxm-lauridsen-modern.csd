<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-lauridsen-modern.csd: Stereo from Mono: Lauridsen
// Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode lauridsen(ain:a, kdelay:k):(a, a)

  maxdel:i = 30
  kdelay = limit:k(kdelay, 0.001, maxdel)
  adelay1:a = vdelay3(ain, kdelay, maxdel)
  left:a = -ain + adelay1
  right:a = ain + adelay1

  xout left * 0.5, right * 0.5
endop

instr 1                                            // Inputs and control
  ginput@global:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // gainput diskin2 "file.wav", 1
  gon_lauridsen@global:k init 1                    // on_lauridsen, 0 to 1
  gdelay_lauridsen@global:k init 2.16              // delay_lauridsen, 0.1 to 18
  glevel_lauridsen@global:k init 0.97              // level_lauridsen, 0 to 1
endin

instr 11                                           // Lauridsen method
  if gon_lauridsen == 1 then
  out1:a, out2:a lauridsen ginput, gdelay_lauridsen
  else
  out1 = ginput
  out2 = ginput
  endif
  outs out1 * glevel_lauridsen, out2 * glevel_lauridsen
endin
</CsInstruments>
<CsScore>
i 1  0 30
i 11 0 30
</CsScore>
</CsoundSynthesizer>
