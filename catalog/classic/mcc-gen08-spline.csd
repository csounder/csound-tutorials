<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen08-spline.csd: GEN08: The Smoothest Line
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   16, 16

; default waveform
giwave    ftgen     1, 0, 512, 8, 0, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, \
                      rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, \
                      rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, \
                      rnd(2)-1, 512/16, 0

          instr     1
; read in widgets
gknodes   init      16                                          ; nodes, 1 to 16
gknodes   init      16
kwrap     init      16                                          ; wrap, 2 to 16
kwrap     init      16
kspeed    init      1                                           ; speed, 1 to 5
gklevel   init      0.1                                         ; level, 0 to 1
gkreverb  init      0.1                                         ; reverb, 0 to 1
gkEnvShape init      0.5                                        ; EnvShape, 0 to 2

iftlen    =         ftlen(1)                                    ; length of function table

; define a macro that will be used create a random amplitude

; expand macro multiple times
kstr1     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr1, 1
kstr2     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr2, 2
kstr3     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr3, 3
kstr4     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr4, 4
kstr5     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr5, 5
kstr6     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr6, 6
kstr7     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr7, 7
kstr8     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr8, 8
kstr9     rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr9, 9
kstr10    rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr10, 10
kstr11    rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr11, 11
kstr12    rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr12, 12
kstr13    rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr13, 13
kstr14    rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr14, 14
kstr15    rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr15, 15
kstr16    rspline   -0.9, 0.9, 0.1*kspeed, 1*kspeed
          zkw       kstr16, 16

; define macro for reading random amplitude values

; expand macro multiple times
kndx      wrap      1, 1, kwrap
kstr1     zkr       kndx
kndx      wrap      2, 1, kwrap
kstr2     zkr       kndx
kndx      wrap      3, 1, kwrap
kstr3     zkr       kndx
kndx      wrap      4, 1, kwrap
kstr4     zkr       kndx
kndx      wrap      5, 1, kwrap
kstr5     zkr       kndx
kndx      wrap      6, 1, kwrap
kstr6     zkr       kndx
kndx      wrap      7, 1, kwrap
kstr7     zkr       kndx
kndx      wrap      8, 1, kwrap
kstr8     zkr       kndx
kndx      wrap      9, 1, kwrap
kstr9     zkr       kndx
kndx      wrap      10, 1, kwrap
kstr10    zkr       kndx
kndx      wrap      11, 1, kwrap
kstr11    zkr       kndx
kndx      wrap      12, 1, kwrap
kstr12    zkr       kndx
kndx      wrap      13, 1, kwrap
kstr13    zkr       kndx
kndx      wrap      14, 1, kwrap
kstr14    zkr       kndx
kndx      wrap      15, 1, kwrap
kstr15    zkr       kndx
kndx      wrap      16, 1, kwrap
kstr16    zkr       kndx

          if metro(200)==1 then                                 ; peg rate of update. Tables updated at this rate. If too slow, glitching will be heard in the output, particularly if random movement speed is high. If too high CPU performance will suffer.
          reinit    UPDATE
          endif
UPDATE:

; generation of wave for each configuration of number of nodes
; 1 node

          if i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), 0

; 2 nodes
          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), i(kstr9), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), i(kstr9), iftlen/(16+1), i(kstr10), \
                      iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), i(kstr9), iftlen/(16+1), i(kstr10), \
                      iftlen/(16+1), i(kstr11), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), i(kstr9), iftlen/(16+1), i(kstr10), \
                      iftlen/(16+1), i(kstr11), iftlen/(16+1), i(kstr12), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), i(kstr9), iftlen/(16+1), i(kstr10), \
                      iftlen/(16+1), i(kstr11), iftlen/(16+1), i(kstr12), iftlen/(16+1), i(kstr13), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), i(kstr9), iftlen/(16+1), i(kstr10), \
                      iftlen/(16+1), i(kstr11), iftlen/(16+1), i(kstr12), iftlen/(16+1), i(kstr13), iftlen/(16+1), \
                      i(kstr14), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), i(kstr9), iftlen/(16+1), i(kstr10), \
                      iftlen/(16+1), i(kstr11), iftlen/(16+1), i(kstr12), iftlen/(16+1), i(kstr13), iftlen/(16+1), \
                      i(kstr14), iftlen/(16+1), i(kstr15), iftlen/(16+1), 0

          elseif i(gknodes)==16 then
giwave    ftgen     1, 0, iftlen, 8, 0, iftlen/(16+1), i(kstr1), iftlen/(16+1), i(kstr2), iftlen/(16+1), i(kstr3), \
                      iftlen/(16+1), i(kstr4), iftlen/(16+1), i(kstr5), iftlen/(16+1), i(kstr6), iftlen/(16+1), \
                      i(kstr7), iftlen/(16+1), i(kstr8), iftlen/(16+1), i(kstr9), iftlen/(16+1), i(kstr10), \
                      iftlen/(16+1), i(kstr11), iftlen/(16+1), i(kstr12), iftlen/(16+1), i(kstr13), iftlen/(16+1), \
                      i(kstr14), iftlen/(16+1), i(kstr15), iftlen/(16+1), i(kstr16), iftlen/(16+1), 0

          endif

          rireturn

          if metro(15)==1 then                                  ; peg table display rate. Audio quality is unaffected by this.
          chnset    "tablenumber(1)", "table1"                  ; update table display
          endif
          endin

gaSendL, gaSendR init      0                                    ; initialise reverb send variables

          instr     3
icps      =         cpsmidinn(p4)                               ; CPS from midi note played
iamp      =         1*p5/127                                    ; amplitude from midi note velocity

a1        oscili    iamp*gklevel, icps/4, giwave                ; audio oscillator read GEN08 wave created

a2        delay     -a1, 0.01

aenv      transegr  0, 2*i(gkEnvShape), -4, 1, 4*i(gkEnvShape), -4, 0 ; amplitude envelope

a1        =         a1 * aenv                                   ; apply envelope
a2        =         a2 * aenv                                   ; apply envelope

gaSendL   =         gaSendL + (a1*gkreverb)
gaSendR   =         gaSendR + (a2*gkreverb)
          outs      (a1*(1-gkreverb))*10, (a2*(1-gkreverb))*10  ; send audio to outputs
          endin

          instr     Reverb
a1, a2    reverbsc  gaSendL, gaSendR, 0.85, 8000
          outs      a1*10, a2*10
          clear     gaSendL, gaSendR
          endin
</CsInstruments>
<CsScore>
i 1        0 40
i "Reverb" 0 40
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
