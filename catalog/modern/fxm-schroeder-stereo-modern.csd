<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-schroeder-stereo-modern.csd: Stereo from Mono: Schroeder
// Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode schroeder(ain:a, kdelay:k):(a, a)

  maxdel:i = 30
  kdelay = limit:k(kdelay, 0.001, maxdel)
  adelay1:a = vdelay3(ain, kdelay, maxdel)
  delay2:a = vdelay3(adelay1, kdelay, maxdel)
  left:a = -ain + (2 * adelay1) - delay2
  right:a = ain + (2 * adelay1) + delay2

  xout left * 0.5, right * 0.5
endop

instr 1                                            // Inputs and control
  ginput@global:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // gainput diskin2 "file.wav", 1
  gon_schroeder@global:k init 1                    // on_schroeder, 0 to 1
  gdelay_schroeder@global:k init 2.165             // delay_schroeder, 0.1 to 10
  glevel_schroeder@global:k init 0.9               // level_schroeder, 0 to 1
endin

instr 12                                           // Schroeder method
  if gon_schroeder == 1 then
  out1:a, out2:a schroeder ginput, gdelay_schroeder
  else
  out1 = ginput
  out2 = ginput
  endif
  outs (out1 * glevel_schroeder) * 0.41, (out2 * glevel_schroeder) * 0.41

endin
</CsInstruments>
<CsScore>
i 1  0 30
i 12 0 30
</CsScore>
</CsoundSynthesizer>
