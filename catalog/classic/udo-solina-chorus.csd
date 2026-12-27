<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-solina-chorus.csd: The Chorus of the Solina
; Steven Yi. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gi_solina_parabola ftgen     0, 0, 65537, 19, .5, 1, 180, 1
          opcode    sol_lfo_3, aaa, kk
kfreq, kamp xin
aphs      phasor    kfreq
a0        =         tablei:a(aphs, gi_solina_parabola, 1, 0, 1)
a120      =         tablei:a(aphs, gi_solina_parabola, 1, 0.333, 1)
a240      =         tablei:a(aphs, gi_solina_parabola, 1, -0.333, 1)
          xout      (a0 * kamp), (a120 * kamp), (a240 * kamp)
          endop
          opcode    solina_chorus, a, akkkk
aLeft, klfo_freq1, klfo_amp1, klfo_freq2, klfo_amp2 xin
imax      =         100
; ; slow lfo
as1, as2, as3 sol_lfo_3 klfo_freq1, klfo_amp1
; ; fast lfo
af1, af2, af3 sol_lfo_3 klfo_freq2, klfo_amp2
at1       =         limit(as1 + af1 + 5, 0.0, imax)
at2       =         limit(as2 + af2 + 5, 0.0, imax)
at3       =         limit(as3 + af3 + 5, 0.0, imax)
a1        vdelay3   aLeft, at1, imax
a2        vdelay3   aLeft, at2, imax
a3        vdelay3   aLeft, at3, imax
          xout      (a1 + a2 + a3) / 3
          endop

          instr     1
kSlow     init      0.18                       ; Slow speed in Hz, 0.05 to 2
kSlowDepth init      0.6                       ; Slow depth in ms, 0 to 4
kFast     init      6                          ; Fast speed in Hz, 1 to 12
kFastDepth init      0.2                       ; Fast depth in ms, 0 to 2
kMix      init      0.75                       ; Mix, 0 to 1
ain       diskin2   "drb-chords.wav", 1, 0, 1  ; the live input
awet      solina_chorus ain, kSlow, kSlowDepth, kFast, kFastDepth
aout      =         ain*(1-kMix)+awet*kMix
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
