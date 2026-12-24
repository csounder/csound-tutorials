<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-toot22.csd: Toot 22: Two Ways to Read a Table
; Haddad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     22
istart    =         .9                        ; vib.start
isus      =         istart+.9                 ; vib.sus
irel      =         .7                        ; vib.rel
iattack   =         .5
iseed     =         p8                        ; iseed=emph.
iamp      =         ampdb(p4)                 ; p4=amp in db
kdirect   =         p5                        ; p5=pitch
imeth     =         p6                        ; p6=method being used
ilforate  =         p7                        ; p7=lfo rate,random rate
itab      =         2
itablesize =         8
ibalance  =         p10

          if (ibalance==1) kgoto lefttoright
          if (ibalance== 0) kgoto righttoleft
          if (ibalance==.5) kgoto center

lefttoright:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin
righttoleft:
k4        linseg    ibalance, p3*.333, 1, p3*.333, 0, p3*.333, .5
          kgoto contin
center:
k4        linseg    ibalance, p3*.333, 0, p3*.333, 1, p3*.333, .5
          kgoto contin

contin:
kindex    phasor    ilforate
kpitch    table     kindex * itablesize, itab

k2        linseg    0, istart, isus, irel, p4
k1        oscili    k2, p9, 1                 ; P9=VIB RATE
kamp      linseg    0, p3*.1, iamp, p3*.9, 0  ; AMP ENV.
asig      oscili    kamp, cpspch(kpitch)+k1, 1 ; AUDIO OSC
          outs      ((asig + iattack)*k4)/6183, ((asig+iattack)*(1-k4))/6183
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; SINE
f 2 0 8 -2 8.03 8.05 8.07 8.08 8.10 9.00 9.02 9.03

; METHOD 2- LFO INDEX OF TABLES
; ins start dur amp index method lfort. rndseed vib.rt. ibalance
i 22  0     3   77  0     2      5      0       0       1
i 22  2.4   2   73  3     2      3      .
i 22  3.9   3   77  2     2      10     .
i 22  6.4   2   69  0     2      7      .

e
</CsScore>
</CsoundSynthesizer>
