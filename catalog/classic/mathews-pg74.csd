<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mathews-pg74.csd: Page 74: Attack and Decay in Seconds
; Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     4

idur      =         p3
iamp      =         10^(p4 / 20)         ; amplitude in dB
ipch      =         int( cpspch( p5 ) )  ; pitch
iattack   =         p6                   ; attack time
idecay    =         p7                   ; decay time
ivib      =         p8                   ; rate of vibrato in Hz
iamt      =         ipch * p9            ; amount of vibrato

isteady   =         idur - iattack - idecay

          if( isteady < 0 ) goto nosteady
a2        linseg    0, iattack, 127, idur - iattack - idecay, 255, idecay, 383
a2        table     a2, 1
          goto resume

nosteady:
iscale    =         1 - ( ( -1 * isteady ) / ( iattack + idecay ) )
a2        linseg    0, iattack * iscale, 127, 0, 256, idecay * iscale, 383
a2        table     a2, 1

resume:
a2        =         a2 * iamp
a3        oscil     iamt, ivib, 3
a3        =         ipch + a3
a2        oscil     a2, a3, 2
          outall    (a2 * 8)/9362

          endin
</CsInstruments>
<CsScore>
f 1 0 512 -7 0 96 1 32 .7 22 1 25 .6 25 1 25 .7 31 1 64 .3 64 0 127 0  ; GEN7
f 2 0 512 -7 0 50 .999 155 .999 101 -.999 155 -.999 50 0  ; GEN7
f 3 0 8192 -10 .999  ; GEN10

t 0 30
; t 0 300 ; * NOTE: The book says quarter note should equal 300.
i 4 0  .1  54 8.05 .050 .100 5.87 .0075
i 4 .2 .1  54 8.07 .    .    .    .
i 4 .5 .13 54 8.09 .    .    .    .
i 4 .6 .2  54 8.05 .    .    .    .
i 4 0  .8  54 8.00 .    .    .    .
</CsScore>
</CsoundSynthesizer>
