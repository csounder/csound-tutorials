<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-note-with-partials.csd: A Note That Hires Two Helpers
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          if p6 = 0 then
          iamp[]fillarray p4*0.1, p4*0.5
ifr[]     fillarray p5*2.7, p5*3.1
icnt      =         0
          while icnt < lenarray(iamp) && icnt < lenarray(ifr) do
          schedule(1,0,p3,iamp[icnt],ifr[icnt],1)
icnt      +=        1
          od
          endif
k1        expon     1, p3, 0.001
a1        oscili    p4, p5
          outall    (a1*k1)*2.2
          endin
</CsInstruments>
<CsScore>
i 1 0 2 .25 300 0
i 1 1 2 .25 400 0
i 1 2 2 .25 337 0
i 1 3 4 .25 200 0
e
</CsScore>
</CsoundSynthesizer>
