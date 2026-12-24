<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-random-pan.csd: A Pan That Changes Its Mind
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                   ; Autopan with 'Random Triangle' LFO
ilevl     =         p4                  ; Output level
kramp     init      p5                  ; Initial position (0=L 1=R)
islope    =         p6/kr               ; LFO rate
irate     =         p7                  ; LFO reversing rate

ain       diskin2   "fox.wav", 1, 0, 1  ; the live input

iseed     =         rnd(1)
krnd      randi     1, irate, iseed
          if krnd > 0 goto up
kramp     =         kramp + islope
          goto lfo
up:
kramp     =         kramp - islope
          goto lfo
lfo:
klfo1     mirror    kramp, 0, 1
klfo2     =         1 - klfo1
          outs      ain*sqrt(klfo1), ain*sqrt(klfo2)
          endin
</CsInstruments>
<CsScore>
;   Strt Leng  Levl Init Rate Reverse
i 1 0.00 11.47 1.00 0.50 10.0 17.2
</CsScore>
</CsoundSynthesizer>
