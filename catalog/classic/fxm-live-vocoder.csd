<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-live-vocoder.csd: A Vocoder for the Keyboard
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MIDI vocoder
; instr 1 - channel dispatcher, input receiver
; instr 2 - MIDI-controlled synth source
; instr 3 - channel bands and output

          instr     1  ; dispatch
icf       =         p4
iband     =         3
          while icf < p5 do
          schedule(iband, 0, -1, icf, p6)
iband     =         iband+0.001
icf       =         icf*2^(p7/12)
          od
; chnset(diskin:a("fox.wav",1,0,1), "input")
          chnset(diskin2:a("fox.wav",1,0,1),"input")
          chnclear("excite")
          endin

          schedule(1, 0, -1, 80, 8000, 8, 4)

          instr     2  ; MIDI synth
kfo       =         cpsmidinn(p4)
aenv      linenr    8*p5/127, 0.01, 0.1, 0.01
asaw1     vco2      1, kfo*0.99
asaw2     vco2      1, kfo*1.01
          chnmix    aenv*(asaw1+asaw2), "excite"

          endin

          instr     3  ; vocoder band
aband     =         butterbp(butterbp(chnget:a("excite"), p4, p4/p5), p4, \
                      p4/p5) *      rms(butterbp(butterbp(chnget:a("input"), p4, p4/p5), p4, p4/p5))
          outall    aband*.55
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
