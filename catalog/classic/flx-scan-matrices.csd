<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-scan-matrices.csd: Scanned Synthesis: Who Is Tied to Whom
; Christopher Saunders. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ipos      ftgen     1, 0, 128, 10, 1
irate     =         .005
ifnvel    ftgen     6, 0, 128, -7, 0, 128, 0
ifnmass   ftgen     2, 0, 128, -7, 1, 128, 1
ifnstif   ftgen     3, 0, 16384, -23, "circularstring-128"
ifncentr  ftgen     4, 0, 128, -7, 0, 128, 2
ifndamp   ftgen     5, 0, 128, -7, 1, 128, 1
imass     =         2
istif     =         1.1
icentr    =         .1
idamp     =         -0.01
ileft     =         0.
iright    =         .5
ipos      =         0.
istrngth  =         0.
ain       =         0
idisp     =         0
id        =         8
          scanu     1, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, imass, istif, icentr, idamp, ileft, iright, \
                      ipos, istrngth, ain, idisp, id
          scanu     1, .007, 6, 2, 3, 4, 5, 2, 1.10, .10, 0, .1, .5, 0, 0, ain, 1, 2 ;
iamp      =         .2
ifreq     =         200
a1        scans     iamp, ifreq, 7, id
          outs      a1*3.4, a1*3.4
          endin
</CsInstruments>
<CsScore>
f 7 0 128 -7 0 128 128
i 1 0 5
f 7 5 128 -23 "spiral-8x16x128x2x1over2"
i 1 5 5
f 7 10 128 -7 127 64 0 64 127
i 1 10 5
</CsScore>
</CsoundSynthesizer>
