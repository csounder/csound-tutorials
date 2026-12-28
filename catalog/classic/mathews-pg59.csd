<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mathews-pg59.csd: Page 59: Swells
; Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3

if1       =         p4
if2       =         p5
ipch      =         int( cpspch( p6 ) )

a2        oscil     if1, 1 / p3, 3
a3        oscil     if2, 1 / p3, 4
a2        =         a2 + a3
a2        oscil     a2, ipch, 2, -1
          outall    a2 * 8

          endin
</CsInstruments>
<CsScore>
f 2 0 512 -7 0 50 .999 155 .999 101 -.999 155 -.999 50 0  ; GEN7
f 3 0 512 -7 .999 512 0  ; GEN7
f 4 0 512 -7 0 512 .999  ; GEN7

i 3 0 2 0    .061 8.00
i 3 2 1 .061 0    8.00
e 3
</CsScore>
</CsoundSynthesizer>
