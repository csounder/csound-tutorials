<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-rndtripan.csd: Pan with a Random Triangle
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1      ; Autopan with 'Random Triangle' LFO

ilevl     =         p4     ; Output level
kramp     init      p5     ; Initial position (0=L 1=R)
islope    =         p6/kr  ; LFO rate
irate     =         p7     ; LFO reversing rate

ain       soundin   "marimba.aif"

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
          outs1     ain*sqrt(klfo1)
          outs2     ain*sqrt(klfo2)

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl Init Rate Reverse
i 1 0.00 1.47 1.00 0.50 10.0 17.2
e
</CsScore>
</CsoundSynthesizer>
