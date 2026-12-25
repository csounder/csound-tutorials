<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-notes-from-notes.csd: A Note That Calls the Next
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0
          instr     1
k1        expon     1, p3, 0.001
a1        oscili    p4, p5
          outall    (a1*k1)*3.4
          if times:i() < 20 then  ; the chain ends after 20 seconds
          schedule(1,.1,.5,linrand(0dbfs/10),750+linrand(500))
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 1 .25 300
e 21
</CsScore>
</CsoundSynthesizer>
