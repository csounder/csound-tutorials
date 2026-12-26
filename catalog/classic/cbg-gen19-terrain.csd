<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-gen19-terrain.csd: GEN19: A Ball on a Wave
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

          seed      0                          ; seed random number generators for the system clock
          opcode    scale_i, i, iii
ival, imax, imin xin
ival      =         (ival * (imax-imin)) + imin
          xout      ival
          endop

          instr     1
kPhsrSpd  =         0.1                        ; initial phasor speed
kSpeed    init      1                          ; Speed, 0.1 to 16
kphasor   phasor    kPhsrSpd                   ; phasor that moves the 'ball'
kAmpMod   init      0.2                        ; Amplitude rate, 0.1 to 5
kPhsMod   init      0.2                        ; Phase rate, 0.1 to 5
kDCMod    init      0.2                        ; DC rate, 0.1 to 5
kNorm     init      1                          ; Norm
kSound    init      1                          ; Sound
kFriction init      0.03                       ; Friction, 0 to 1
kDensity  init      50                         ; Density, 10 to 200

; define a macro to read in and process attributes for each partial

; expand macro for each partial required
kOn1      chnget    "On1"
kPN1      chnget    "PN1"
kamp      chnget    "Amp1"
kphs      chnget    "Phs1"
kDC       chnget    "DC1"
kamp1     rspline   0, kamp, kAmpMod, kAmpMod
kamp1     limit     kamp1, -1, 1
kphs1     rspline   -kphs, kphs, kPhsMod, kPhsMod
kDC1      rspline   -kDC, kDC, kDCMod, kDCMod
kDC1      limit     kDC1, -1, 1
kOn2      chnget    "On2"
kPN2      chnget    "PN2"
kamp      chnget    "Amp2"
kphs      chnget    "Phs2"
kDC       chnget    "DC2"
kamp2     rspline   0, kamp, kAmpMod, kAmpMod
kamp2     limit     kamp2, -1, 1
kphs2     rspline   -kphs, kphs, kPhsMod, kPhsMod
kDC2      rspline   -kDC, kDC, kDCMod, kDCMod
kDC2      limit     kDC2, -1, 1
kOn3      chnget    "On3"
kPN3      chnget    "PN3"
kamp      chnget    "Amp3"
kphs      chnget    "Phs3"
kDC       chnget    "DC3"
kamp3     rspline   0, kamp, kAmpMod, kAmpMod
kamp3     limit     kamp3, -1, 1
kphs3     rspline   -kphs, kphs, kPhsMod, kPhsMod
kDC3      rspline   -kDC, kDC, kDCMod, kDCMod
kDC3      limit     kDC3, -1, 1
kOn4      chnget    "On4"
kPN4      chnget    "PN4"
kamp      chnget    "Amp4"
kphs      chnget    "Phs4"
kDC       chnget    "DC4"
kamp4     rspline   0, kamp, kAmpMod, kAmpMod
kamp4     limit     kamp4, -1, 1
kphs4     rspline   -kphs, kphs, kPhsMod, kPhsMod
kDC4      rspline   -kDC, kDC, kDCMod, kDCMod
kDC4      limit     kDC4, -1, 1
kOn5      chnget    "On5"
kPN5      chnget    "PN5"
kamp      chnget    "Amp5"
kphs      chnget    "Phs5"
kDC       chnget    "DC5"
kamp5     rspline   0, kamp, kAmpMod, kAmpMod
kamp5     limit     kamp5, -1, 1
kphs5     rspline   -kphs, kphs, kPhsMod, kPhsMod
kDC5      rspline   -kDC, kDC, kDCMod, kDCMod
kDC5      limit     kDC5, -1, 1
kOn6      chnget    "On6"
kPN6      chnget    "PN6"
kamp      chnget    "Amp6"
kphs      chnget    "Phs6"
kDC       chnget    "DC6"
kamp6     rspline   0, kamp, kAmpMod, kAmpMod
kamp6     limit     kamp6, -1, 1
kphs6     rspline   -kphs, kphs, kPhsMod, kPhsMod
kDC6      rspline   -kDC, kDC, kDCMod, kDCMod
kDC6      limit     kDC6, -1, 1
kOn7      chnget    "On7"
kPN7      chnget    "PN7"
kamp      chnget    "Amp7"
kphs      chnget    "Phs7"
kDC       chnget    "DC7"
kamp7     rspline   0, kamp, kAmpMod, kAmpMod
kamp7     limit     kamp7, -1, 1
kphs7     rspline   -kphs, kphs, kPhsMod, kPhsMod
kDC7      rspline   -kDC, kDC, kDCMod, kDCMod
kDC7      limit     kDC7, -1, 1
kOn8      chnget    "On8"
kPN8      chnget    "PN8"
kamp      chnget    "Amp8"
kphs      chnget    "Phs8"
kDC       chnget    "DC8"
kamp8     rspline   0, kamp, kAmpMod, kAmpMod
kamp8     limit     kamp8, -1, 1
kphs8     rspline   -kphs, kphs, kPhsMod, kPhsMod
kDC8      rspline   -kDC, kDC, kDCMod, kDCMod
kDC8      limit     kDC8, -1, 1

kmetro    metro     16                         ; a metronome trigger used to restrict the rate of updates
          if kmetro==1 then                    ; if trigger is generated...
          reinit    REBUILD_TABLE              ; ... do a reinit in order to rebuild the table
          endif
REBUILD_TABLE:
iNorm     =         (i(kNorm) * 2) -1          ; Normalise value: 0 to 1 mapped to -1 to 1
; create the new updated table
gifun     ftgen     1, 0, 512, 19*iNorm, i(kPN1), i(kamp1)*i(kOn1), i(kphs1), i(kDC1)*i(kOn1), i(kPN2), \
                      i(kamp2)*i(kOn2), i(kphs2), i(kDC2)*i(kOn2), i(kPN3), i(kamp3)*i(kOn3), i(kphs3), \
                      i(kDC3)*i(kOn3), i(kPN4), i(kamp4)*i(kOn4), i(kphs4), i(kDC4)*i(kOn4), i(kPN5), \
                      i(kamp5)*i(kOn5), i(kphs5), i(kDC5)*i(kOn5), i(kPN6), i(kamp6)*i(kOn6), i(kphs6), \
                      i(kDC6)*i(kOn6), i(kPN7), i(kamp7)*i(kOn7), i(kphs7), i(kDC7)*i(kOn7), i(kPN8), \
                      i(kamp8)*i(kOn8), i(kphs8), i(kDC8)*i(kOn8)
          rireturn                             ; out of reinit
          if kmetro==1 then                    ; if trigger was '1' (i.e. and table was updated...

kndx      =         ftlen(gifun)*kphasor       ; convert phasor (0 to 1) to raw index (0 to 512(table size))
kval      table     kphasor, gifun, 1          ; read value from table (used to calculate ball graphical height
k1        table     kndx-1, gifun              ; read the value before the widget location
k2        table     kndx+1, gifun              ; read the value after the widget location
kDlta     =         k2 - k1                    ; difference between the next table value and the previous table value to the ball location. This indicates slope (magnitude) and direction (sign)
kPhsrSpd  =         kPhsrSpd - (kDlta*kSpeed)  ; acceleration/deceleration due to gravity
kPhsrSpd  =         kPhsrSpd * (1-(0.1*kFriction*(kSpeed^0.25))) ; friction

; move the 'ball' widget (account for ball size, n.b. widget location refers to the top left hand corner)

          endif

ktrig     metro     abs(kPhsrSpd)*kDensity     ; trigger for sound pulses. Density depends on ball speed (regardless of direction (abs)) and Density slider
          schedkwhen ktrig*kSound, 0, 0, 2, 0, 0.3, kval, abs(kPhsrSpd), kphasor ; trigger a sound pulse and send it table value (height), widget speed and y position as p4,p5 and p6

          endin

          instr     2                          ; sound pulse
ispd      limit     p5, 0.05, 0.4              ; limit speed values. Otherwise when the ball move very fast the sound sound gets too loud.
asig      mpulse    0.2*(ispd^2), 0            ; generate a click
icfoct    scale_i   (p4*0.5)+1, 10, 5          ; derive a pitch value (in oct) from ball height
icfoct    limit     icfoct, 4, 12              ; convert to CPS (and limit - use of unnormalised GEN19 can result in tables that extend way beyond the graphical limits)
iLevel    =         1                          ; Level, 0 to 2
asig      reson     asig*100*iLevel, cpsoct(icfoct), cpsoct(icfoct)*0.05, 2 ; filter the click to produce a note
aL, aR    pan2      asig, p6                   ; pan the click
aL        delay     aL, 0.0001+0.01*(1-p6)     ; spatialise
aR        delay     aR, 0.0001+0.01*p6         ;
          outs      aL*30, aR*30
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
