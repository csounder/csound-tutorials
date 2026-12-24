<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-swing-7.csd: Swing with One Percentage
; Jim Hearon. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 4096, 10, 1

; global var as percent
giaug     init      1.3
gidim     init      0.7

; global arrays
gipch[]   fillarray 7.05, 8.02, 7.10, 8.00, 7.08, 7.07, 7.08, 7.10, 7.11, 8.02, 8.01, 8.00, 7.10, 7.09, 7.07, 7.09, 7.10, 8.00, 8.01

gidurs[]  fillarray (.5 * gidim), (.5 * giaug), (.5 * gidim), (.5 * giaug), (.5 * gidim), (.5 * giaug), (.5 * gidim), \
                      (.5 * giaug), 3.35, (.5 * giaug), (.5 * gidim), (.5 * giaug), (.5 * gidim), (.5 * giaug), 1.0, \
                      (.5 * gidim), (.5 * giaug), 2.0, 2.0

; gidurs[] fillarray 0.35, 0.65, 0.35, 0.65, 0.35, 0.65, 0.35, 0.65, 2.35, 0.65, 0.35, 0.65, 0.35, 0.65, 1.0, 0.35, 0.65, 2.0, 2.0

gkchord[] fillarray 7.10, 8.02, 8.05, 8.07, 7.08, 8.00, 8.03, 8.05, 7.07, 7.11, 8.02, 8.04, 7.07, 7.11, 8.02, 8.04, \
                      7.10, 8.00, 8.04, 8.07, 7.09, 8.00, 8.03, 8.05, 7.10, 8.02, 8.05, 7.10, 7.09, 8.01, 8.03, 8.05

i1        lenarray  gipch
iscale    init      0.425                                       ; tempo scale
icnt      init      0
istart    init      0
idur      init      0
ipch      init      0
          until icnt > 18 do                                    ; until duration of the array
; istart = gistart[icnt%i1]
idur      =         gidurs[icnt%i1]
ipch      =         gipch[icnt%i1]
          schedule  1, istart * iscale, idur * iscale, ipch, 100, 0 ; melody inst
          schedule  2.1, 0.15, 18                               ; this one plays inst 2 for the duration of 18 ;harmony inst
istart    =         istart + idur
icnt      +=        1
          od

; Melody (swing) instrument
          instr     1999                                        ; the end
          event_i   "e", 0, 45
          endin

          instr     1
ifrq      =         p4
kv1       line      p5, p3, p6                                  ; filter Q
; the original plays the opcodes STKMoog and STKWurley; these two lines do without the Synthesis Toolkit
asig      vco2      1.5, cpspch(ifrq)
asig      moogladder asig*linsegr(0, .005, 1, .3, .6, .06, 0), cpspch(ifrq)*(1 + kv1/20*expsegr(1, .4, .2, .06, .2)), .4
asig      =         asig * .1
          outs      asig*.15, asig*.15
          endin

; Chords event trigger instrument 3
          instr     2
iscale    init      0.425                                       ; tempo scale (match mel inst 1)
idur      =         2.0 * iscale
kcnt      init      0
i1        lenarray  gkchord
; printf "****array length is: %d\n", 1, i1
          if metro(1/idur) == 1 then
          event     "i", 3, 0, idur, gkchord[kcnt], 75, 0, 20
          event     "i", 3, 0, idur, gkchord[kcnt+1], 75, 0, 20
          event     "i", 3, 0, idur, gkchord[kcnt+2], 75, 0, 20
          event     "i", 3, 0, idur, gkchord[kcnt+3], 75, 0, 20
kcnt      =         (kcnt >= i1-4 ? 0 : kcnt+4)                 ; count by 4
; printk2 kcnt
          endif
          endin

; Harmony (chords
          instr     3
ifrq      =         p4
kv1       line      p5, p3, p6                                  ; (FM) Modulator Index One
kv3       =         p7
kenv      expsegr   1, 2, .1, .06, .001
asig      foscil    .07*kenv, cpspch(p4), 1, 1, (.5 + kv1/60)*kenv, giSine
          outs      asig*.15, asig*.15
          endin
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
