<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-mini-pops.csd: Mini Pops 7
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

; UDOs

          opcode    CabbageRadio2, k, SS ; change opcode name and number is string variable inputs
S1, S2    xin                            ; add string inputs for the required number of inputs
kon       =         1
koff      =         0
ksum      =         0
ktrigsum  =         0

kS1       chnget    S1
ksum      =         ksum + kS1
konS1     trigger   kS1, 0.5, 0
ktrigsum  =         ktrigsum + konS1
kS2       chnget    S2
ksum      =         ksum + kS2
konS2     trigger   kS2, 0.5, 0
ktrigsum  =         ktrigsum + konS2     ; add macro expansions for the required number of radio buttons

          if ktrigsum>0 then
          if konS1!=1 then
          chnset    koff, S1
          else
kval      =         1
          endif
          if konS2!=1 then
          chnset    koff, S2
          else
kval      =         2
          endif                          ; add macro expansions for the required number of radio buttons
          endif

koffS1    trigger   kS1, 0.5, 1
          if koffS1==1&&ksum==0 then
          chnset    kon, S1
          endif
koffS2    trigger   kS2, 0.5, 1
          if koffS2==1&&ksum==0 then
          chnset    kon, S2
          endif                          ; add macro expansions for the required number of radio buttons

kval      =         (ksum=0?0 : kval)
          xout      kval
          endop

gisine    ftgen     0, 0, 131072, 10, 1

gasend    init      0                    ; global audio send variable

giOn      =         1                    ; ivals for on and off values
giOff     =         0

; PRESET_RHYTHMS

; 1: WALTZ (in 3)
; instr    strt    dur    amp
giBD01    ftgen     0, 0, -12, -2, 101, 1, 1, 1, 101, 4, 1, 1, -1, 4, -1, -1

giSn201   ftgen     0, 0, -16, -2, 0, 1, 0, 1, 103, 2, 1, 1, 103, 3, 1, 1, -1, 4, -1, -1

giCy201   ftgen     0, 0, -12, -2, 106, 1, 1, 1, 106, 4, 1, 1, -1, 4, -1, -1

giGu01    ftgen     0, 0, -24, -2, 112, 1, 1, 0.7, 112, 2, 1, 0.7, 112, 3, 0.125, 1, 112, 3.5, 0.125, 1, 112, 4, 1, 0.7, -1, 4, -1, -1

giQu01    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 3, 1, 1, -1, 4, -1, -1

giTa01    ftgen     0, 0, -28, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, -1, 4, -1, -1

; 2: SAMBA (4/4)
; instr    strt    dur    amp
giBD02    ftgen     0, 0, -16, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giBo302   ftgen     0, 0, -12, -2, 0, 1, 0, 1, 109, 4, 1, 1, -1, 5, -1, -1

giCo02    ftgen     0, 0, -20, -2, 111, 1, .1, 1, 111, 2.5, .1, 1, 111, 4, .1, 1, 111, 5, .1, 0, -1, 5, -1, -1

giGu02    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu02    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa02    ftgen     0, 0, 40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 3: MAMBO (4/4)
; instr    strt    dur    amp
giBD03    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 0.5, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giBo303   ftgen     0, 0, 16, -2, 0, 1, 0, 1, 109, 4, 0.5, 1, 109, 4.5, 0.5, 1, -1, 5, -1, -1

giCo03    ftgen     0, 0, -24, -2, 111, 1, .1, 1, 111, 2, .1, 1, 111, 3, .1, 1, 111, 4, .1, 1, 111, 5, .1, 1, -1, 5, -1, -1

giGu03    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu03    ftgen     0, 0, 12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa03    ftgen     0, 0, 40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 4: RUMBA (4/4)
; instr    strt    dur    amp
giBD04    ftgen     0, 0, -20, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giCy104   ftgen     0, 0, -28, -2, 105, 1, 0.5, 1, 105, 1.75, 0.5, 1, 105, 2, 0.5, 1, 105, 3, 0.5, 1, 105, 4, 0.5, 1, 105, 5, 0.5, 1, -1, 5, -1, -1

giBo104   ftgen     0, 0, -12, -2, 0, 1, 0, 1, 107, 2, 0.5, 1, -1, 5, -1, -1

giBo204   ftgen     0, 0, -20, -2, 108, 1, 0, 1, 108, 2.5, 0.5, 1, 108, 3, 0.5, 1, 108, 5, 0.5, 1, -1, 5, -1, -1

giBo304   ftgen     0, 0, -16, -2, 0, 1, 0, 1, 109, 4, 0.5, 1, 109, 4.5, 0.5, 1, -1, 5, -1, -1

giCl04    ftgen     0, 0, -16, -2, 110, 1, .1, 1, 110, 3, .1, 1, 110, 5, .1, 1, -1, 5, -1, -1

giGu04    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu04    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa04    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 5: TANGO (4/4)
; instr    strt    dur    amp
giBD05    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giCy205   ftgen     0, 0, -12, -2, 0, 1, 1, 1, 106, 4.5, 1, 1, -1, 5, -1, -1

giGu05    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu05    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa05    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 6: BOSSANOVA (4/4)
; instr    strt    dur    amp
giBD06    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4.5, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giRS06    ftgen     0, 0, -12, -2, 104, 1, 1, 1, 104, 5, 1, 1, -1, 5, -1, -1

giGu06    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu06    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa06    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 7: ROCK 1 (4/4)
; instr    strt    dur    amp
giBD07    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4.5, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giSn107   ftgen     0, 0, -12, -2, 0, 1, 1, 1, 102, 2, 1, 1, -1, 5, -1, -1

giSn207   ftgen     0, 0, -12, -2, 0, 1, 1, 1, 103, 4, 1, 1, -1, 5, -1, -1

giGu07    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giMa07    ftgen     0, 0, -40, -2, 113, 1, 0.5, 1, 113, 1.5, 0.5, 1, 113, 2, 0.5, 1, 113, 2.5, 0.5, 1, 113, 3, 0.5, 1, \
                      113, 3.5, 0.5, 1, 113, 4, 0.5, 1, 113, 4.5, 0.5, 1, 113, 5, 0.5, 1, -1, 5, -1, -1

giQu07    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa07    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 8: ROCK 2 (4/4)
; instr    strt    dur    amp
giBD08    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4.5, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giSn108   ftgen     0, 0, -16, -2, 0, 1, 1, 1, 102, 2, 1, 1, 102, 4, 1, 1, -1, 5, -1, -1

giSn208   ftgen     0, 0, -16, -2, 0, 1, 1, 1, 103, 2.75, 1, 1, 103, 3.25, 1, 1, -1, 5, -1, -1

giGu08    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giMa08    ftgen     0, 0, -40, -2, 113, 1, 0.5, 1, 113, 1.5, 0.5, 1, 113, 2, 0.5, 1, 113, 2.5, 0.5, 1, 113, 3, 0.5, 1, \
                      113, 3.5, 0.5, 1, 113, 4, 0.5, 1, 113, 4.5, 0.5, 1, 113, 5, 0.5, 1, -1, 5, -1, -1

giQu08    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa08    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 9: MARCH 2/4 (12/8?!)
; instr    strt    dur    amp
giBD09    ftgen     0, 0, -16, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giSn209   ftgen     0, 0, -16, -2, 0, 1, 1, 1, 103, 2, 1, 1, 103, 4, 1, 1, -1, 5, -1, -1

giMa09    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.667, 0.5, 1, 115, 2, 0.5, 1, 115, 2.667, 0.5, 1, 115, 3, \
                      0.5, 1, 115, 3.667, 0.5, 1, 115, 4, 0.5, 1, 115, 4.667, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

giGu09    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.667, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.667, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu09    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

; 10: Swing (4/4)
; instr    strt    dur    amp
giBD10    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giCy110   ftgen     0, 0, -32, -2, 105, 1, 0.5, 1, 105, 2, 0.5, 1, 105, 2.75, 0.5, 1, 105, 3, 0.5, 1, 105, 4, 0.5, 1, \
                      105, 4.75, 0.5, 1, 105, 5, 0.5, 1, -1, 5, -1, -1

giGu10    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.75, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.75, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu10    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

; 11: Jazz Waltz (3/4)
; instr    strt    dur    amp
giBD11    ftgen     0, 0, -12, -2, 101, 1, 1, 1, 101, 4, 1, 1, -1, 4, -1, -1

giSn211   ftgen     0, 0, -16, -2, 0, 1, 0.5, 1, 103, 1.5, 0.5, 1, 103, 2, 0.5, 1, -1, 4, -1, -1

giCy211   ftgen     0, 0, -12, -2, 106, 1, 1, 1, 106, 4, 1, 1, -1, 4, -1, -1

giGu11    ftgen     0, 0, -20, -2, 112, 1, 1, 0.7, 112, 2.5, 0.125, 1, 112, 3.5, 0.125, 1, 112, 4, 1, 0.7, -1, 4, -1, -1

giQu11    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 3, 1, 1, -1, 4, -1, -1

giTa11    ftgen     0, 0, -32, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, -1, 4, -1, -1

; 12: Meringue (4/4)
; instr    strt    dur    amp
giBD12    ftgen     0, 0, -16, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, -1, 5, -1, -1

giBo312   ftgen     0, 0, -16, -2, 0, 1, 1, 1, 109, 4, 1, 1, 0, 5, 1, 1, -1, 5, -1, -1

giCo12    ftgen     0, 0, -16, -2, 111, 1, 1, 1, 111, 2.5, 1, 1, 111, 3, 1, 1, -1, 5, -1, -1

giGu12    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu12    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa12    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 13: Cha Cha (4/4)
; instr    strt    dur    amp
giBD13    ftgen     0, 0, -20, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, -1, 5, -1, -1

giBo313   ftgen     0, 0, -16, -2, 0, 1, 1, 1, 109, 4, 1, 1, 109, 4.5, 1, 1, -1, 5, -1, -1

giCo13    ftgen     0, 0, -28, -2, 111, 1, 1, 1, 111, 2, 1, 1, 111, 3, 0.5, 1, 111, 3.5, 0.5, 1, 111, 4, 1, 1, 111, 5, 1, 1, -1, 5, -1, -1

giGu13    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu13    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa13    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 14: Beguine (4/4)
; instr    strt    dur    amp
giBD14    ftgen     0, 0, -20, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, -1, 5, -1, -1

giCy214   ftgen     0, 0, -12, -2, 0, 1, 1, 1, 106, 1.5, 1, 1, -1, 5, -1, -1

giBo114   ftgen     0, 0, -24, -2, 0, 1, 1, 1, 107, 1.5, 1, 1, 107, 2.5, 1, 1, 107, 3.5, 1, 1, 107, 4.5, 1, 1, -1, 5, -1, -1

giBo214   ftgen     0, 0, -20, -2, 108, 1, 1, 1, 108, 3, 1, 1, 108, 4, 1, 1, 108, 5, 1, 1, -1, 5, -1, -1

giBo314   ftgen     0, 0, -16, -2, 0, 1, 1, 1, 109, 4, 0.5, 1, 109, 4.5, 0.5, 1, -1, 5, -1, -1

giGu14    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu14    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa14    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 15: Habanera (4/4)
; instr    strt    dur    amp
giBD15    ftgen     0, 0, -20, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, -1, 5, -1, -1

giCy215   ftgen     0, 0, -12, -2, 106, 1, 1, 1, 106, 5, 1, 1, -1, 5, -1, -1

giGu15    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu15    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa15    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 16: Slow Rock (4/4)
; instr    strt    dur    amp
giBD16    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2.667, 0.333, 1, 101, 3, 1, 1, 101, 4.667, 0.333, 1, 101, 5, 1, 1, -1, 5, -1, -1

giRS16    ftgen     0, 0, -16, -2, 0, 1, 1, 1, 104, 2, 1, 1, 104, 4, 1, 1, -1, 5, -1, -1

giCy216   ftgen     0, 0, -12, -2, 106, 1, 1, 1, 106, 5, 1, 1, -1, 5, -1, -1

giGu16    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu16    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa16    ftgen     0, 0, -(14*4), -2, 115, 1, 0.3, 1, 115, 1.333, 0.3, 1, 115, 1.667, 0.3, 1, 115, 2, 0.3, 1, 115, \
                      2.333, 0.3, 1, 115, 2.667, 0.3, 1, 115, 3, 0.3, 1, 115, 3.333, 0.3, 1, 115, 3.667, 0.3, 1, 115, \
                      4, 0.3, 1, 115, 4.333, 0.3, 1, 115, 4.667, 0.3, 1, 115, 5, 0.3, 1, -1, 5, -1, -1

; 17: Rock 3 (4/4)
; instr    strt    dur    amp
giBD17    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 0.5, 1, 101, 3, 1, 1, 101, 4.5, 0.5, 1, 101, 5, 1, 1, -1, 5, -1, -1

giSn117   ftgen     0, 0, -16, -2, 0, 1, 1, 1, 102, 2, 1, 1, 102, 3.5, 1, 1, -1, 5, -1, -1

giGu17    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu17    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa17    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 18: Rock 4 (4/4)
; instr    strt    dur    amp
giBD18    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 4, 0.5, 1, 101, 4.5, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giSn118   ftgen     0, 0, -16, -2, 0, 1, 1, 1, 102, 2, 1, 1, 102, 3.5, 1, 1, -1, 5, -1, -1

giSn218   ftgen     0, 0, -12, -2, 0, 1, 1, 1, 103, 2.75, 1, 1, -1, 5, -1, -1

giGu18    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu18    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa18    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1

; 19: March 6/8 (4/4)
; instr    strt    dur    amp
giBD19    ftgen     0, 0, -24, -2, 101, 1, 1, 1, 101, 2, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giCy119   ftgen     0, 0, -40, -2, 105, 1, 0.3, 1, 105, 1.667, 0.3, 1, 105, 2, 0.3, 1, 105, 2.667, 0.3, 1, 105, 3, \
                      0.3, 1, 105, 3.667, 0.3, 1, 105, 4, 0.3, 1, 105, 4.667, 0.3, 1, 105, 5, 0.3, 1, -1, 5, -1, -1

giGu19    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.667, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.667, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu19    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

; 20: Latin Swing (4/4)
; instr    strt    dur    amp
giBD20    ftgen     0, 0, -20, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1

giCy120   ftgen     0, 0, -32, -2, 105, 1, 0.3, 1, 105, 2, 0.3, 1, 105, 2.75, 0.3, 1, 105, 3, 0.3, 1, 105, 4, 0.3, 1, \
                      105, 4.75, 0.3, 1, 105, 5, 0.3, 1, -1, 5, -1, -1

giBo120   ftgen     0, 0, -12, -2, 0, 1, 0.3, 1, 107, 2, 0.3, 1, -1, 5, -1, -1

giBo320   ftgen     0, 0, -16, -2, 0, 1, 0.5, 1, 109, 4, 0.5, 1, 109, 4.75, 0.25, 1, -1, 5, -1, -1

giGu20    ftgen     0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, \
                      0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1

giQu20    ftgen     0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1

giTa20    ftgen     0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, \
                      115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1
          instr     1999                 ; the end
          event_i   "e", 0, 30
          endin

          instr     1                    ; read widgets
gktempo   init      115                  ; Tempo, 40 to 480

; volume controls
gkbassdrum init      0.6                 ; Bass drum, 0 to 1
gksnare1  init      0.6                  ; Snare 1, 0 to 1
gksnare2  init      0.6                  ; Snare 2, 0 to 1
gkrimshot init      0.6                  ; Rimshot, 0 to 1
gkcymbal1 init      0.6                  ; Cymbal 1, 0 to 1
gkcymbal2 init      0.6                  ; Cymbal 2, 0 to 1
gkbongo1  init      0.6                  ; Bongo 1, 0 to 1
gkbongo2  init      0.6                  ; Bongo 2, 0 to 1
gkbongo3  init      0.6                  ; Bongo 3, 0 to 1
gkclaves  init      0.6                  ; Claves, 0 to 1
gkcowbell init      0.6                  ; Cowbell, 0 to 1
gkguiro   init      0.6                  ; Guiro, 0 to 1
gkmaracas init      0.6                  ; Maracas, 0 to 1
gkquijada init      0.6                  ; Quijada, 0 to 1
gktambourine init      0.6               ; Tambourine, 0 to 1

; mute switches
gkmute1   init      0                    ; Mutes: 1
gkmute2   init      0                    ; Mutes: 2
gkmute3   init      0                    ; Mutes: 3
gkmute4   init      0                    ; Mutes: 4
gkmute5   init      0                    ; Mutes: 5
gkmute6   init      0                    ; Mutes: 6
gkmute7   init      0                    ; Mutes: 7
gkmute8   init      0                    ; Mutes: 8
gkmute9   init      0                    ; Mutes: 9
gkmute10  init      0                    ; Mutes: 10
gkmute11  init      0                    ; Mutes: 11
gkmute12  init      0                    ; Mutes: 12
gkmute13  init      0                    ; Mutes: 13
gkmute14  init      0                    ; Mutes: 14
gkmute15  init      0                    ; Mutes: 15

; solo switches
gksolo1   init      0                    ; Solos: 1
gksolo2   init      0                    ; Solos: 2
gksolo3   init      0                    ; Solos: 3
gksolo4   init      0                    ; Solos: 4
gksolo5   init      0                    ; Solos: 5
gksolo6   init      0                    ; Solos: 6
gksolo7   init      0                    ; Solos: 7
gksolo8   init      0                    ; Solos: 8
gksolo9   init      0                    ; Solos: 9
gksolo10  init      0                    ; Solos: 10
gksolo11  init      0                    ; Solos: 11
gksolo12  init      0                    ; Solos: 12
gksolo13  init      0                    ; Solos: 13
gksolo14  init      0                    ; Solos: 14
gksolo15  init      0                    ; Solos: 15

; add up all solo switch values (if greater than '1' then a solo button must be active)
kSoloSum  =         gksolo1+gksolo2+gksolo3+gksolo4+gksolo5+gksolo6+gksolo7+gksolo8+gksolo9+gksolo10+gksolo11+gksolo12+gksolo13+gksolo14+gksolo15

; macro in which the play/don't play status for each instrument is defined

; expand macro for each instrument
          if gksolo1==1 then
gkstatus1 =         1
          elseif kSoloSum>0 then
gkstatus1 =         0
          else
gkstatus1 =         (1-gkmute1)
          endif
          if gksolo2==1 then
gkstatus2 =         1
          elseif kSoloSum>0 then
gkstatus2 =         0
          else
gkstatus2 =         (1-gkmute2)
          endif
          if gksolo3==1 then
gkstatus3 =         1
          elseif kSoloSum>0 then
gkstatus3 =         0
          else
gkstatus3 =         (1-gkmute3)
          endif
          if gksolo4==1 then
gkstatus4 =         1
          elseif kSoloSum>0 then
gkstatus4 =         0
          else
gkstatus4 =         (1-gkmute4)
          endif
          if gksolo5==1 then
gkstatus5 =         1
          elseif kSoloSum>0 then
gkstatus5 =         0
          else
gkstatus5 =         (1-gkmute5)
          endif
          if gksolo6==1 then
gkstatus6 =         1
          elseif kSoloSum>0 then
gkstatus6 =         0
          else
gkstatus6 =         (1-gkmute6)
          endif
          if gksolo7==1 then
gkstatus7 =         1
          elseif kSoloSum>0 then
gkstatus7 =         0
          else
gkstatus7 =         (1-gkmute7)
          endif
          if gksolo8==1 then
gkstatus8 =         1
          elseif kSoloSum>0 then
gkstatus8 =         0
          else
gkstatus8 =         (1-gkmute8)
          endif
          if gksolo9==1 then
gkstatus9 =         1
          elseif kSoloSum>0 then
gkstatus9 =         0
          else
gkstatus9 =         (1-gkmute9)
          endif
          if gksolo10==1 then
gkstatus10 =         1
          elseif kSoloSum>0 then
gkstatus10 =         0
          else
gkstatus10 =         (1-gkmute10)
          endif
          if gksolo11==1 then
gkstatus11 =         1
          elseif kSoloSum>0 then
gkstatus11 =         0
          else
gkstatus11 =         (1-gkmute11)
          endif
          if gksolo12==1 then
gkstatus12 =         1
          elseif kSoloSum>0 then
gkstatus12 =         0
          else
gkstatus12 =         (1-gkmute12)
          endif
          if gksolo13==1 then
gkstatus13 =         1
          elseif kSoloSum>0 then
gkstatus13 =         0
          else
gkstatus13 =         (1-gkmute13)
          endif
          if gksolo14==1 then
gkstatus14 =         1
          elseif kSoloSum>0 then
gkstatus14 =         0
          else
gkstatus14 =         (1-gkmute14)
          endif
          if gksolo15==1 then
gkstatus15 =         1
          elseif kSoloSum>0 then
gkstatus15 =         0
          else
gkstatus15 =         (1-gkmute15)
          endif

; rhythm buttons
gkbut1    init      0                    ; Buttons: 1
gkbut2    init      1                    ; Buttons: 2
gkbut3    init      0                    ; Buttons: 3
gkbut4    init      0                    ; Buttons: 4
gkbut5    init      0                    ; Buttons: 5
gkbut6    init      0                    ; Buttons: 6
gkbut7    init      0                    ; Buttons: 7
gkbut8    init      0                    ; Buttons: 8
gkbut9    init      0                    ; Buttons: 9
gkbut10   init      0                    ; Buttons: 10

; derive a value for upper/lower row by using the two switches (r1 and r2) as radio buttons
gkUpperLower init      1                 ; Upper row 1 or lower row 2, 1 to 2

; miscellaneos controls
gkvolume  init      .4                   ; Volume, 0 to 1
gkdist    init      0                    ; Distortion, 0 to 1
gkcomp    init      0                    ; Compressor
gkfold    =         0                    ; Fold, 0 to 1
gkOnOff   init      1                    ; On
gkcutup   init      0                    ; Cut up

ktrig1    trigger   gkOnOff, 0.5, 0      ; if on/off switch is turned 'on' generate a '1'
ktrig2    trigger   gkcutup, 0.5, 0      ; if 'Mash' button is turned 'on' generate a '1'

          schedkwhen ktrig1+ktrig2, 0, 0, 3, 0, -1 ; start rhythm generater instrument (with a held note) whenever either the on/off or the 'Mash' button are turned on.

          schedkwhen ktrig2, 0, 0, 199, 0, -1 ; start bbcut instrument if Mash button is turned on.
          endin

          instr     2                    ; READ MIDI AND TRIGGER NOTES
inum      =         p4                   ; READ IN MIDI NOTE NUMBER
idb       =         -30+p5*(0-(-30))/127 ; READ IN MIDI NOTE VELOCITY (WILL BE USED AS A DECIBEL VALUE)
iinstr    wrap      inum, 0, 15          ; MAP MIDI NOTE NUMBERS (RANGE: 0 - 127) TO DRUM SOUND NUMBER (0 - 14)
          if iinstr==11 then             ; if this is instr 11 (guiro). i.e. sustains and responds to midi note release...
          event_i   "i", 101+iinstr, 0, 3600, ampdbfs(idb) ; CALL guiro INSTRUMENT AND SEND AMPLITUDE VALUE AS p4
krel      release                        ; sense not release
          if krel==1 then                ; if this note is released...
          turnoff2  101+iinstr, 0, 1     ; ...turn off the subinstrumet
          endif
          else                           ; otherwise (any instrument besides the guiro) i.e. no sustain and no midi release
          event_i   "i", 101+iinstr, 0, 0.956, ampdbfs(idb) ; CALL THE RELEVANT INSTRUMENT AND SEND AMPLITUDE VALUE AS p4
          endif
          endin

          instr     3                    ; rhythm sequencer instrument
          if gkOnOff==0 then             ; if on/off switch is off...
          turnoff                        ; turnoff this instrument
          endif

          if i(gkcutup)==1 then          ; start bbcut instr when sequencer is started (if Mash button is on)
          event_i   "i", 199, 0, -1
          endif

kBPS      =         gktempo/60           ; DERIVE BEATS-PER-SECOND

          if gkcutup==1 then             ; while bbcut is active...
ktrig     changed   gktempo              ; sense for changes in the tempo button
          if ktrig==1 then               ; if the tempo has changed...
          reinit    RESTART_PHASORS      ; restart the rhythm sequencer phasors
          event     "i", 199, 0, -1      ; restart bbcut instrument
          endif
RESTART_PHASORS:
          endif
kphase3   phasor    kBPS/3               ; 3/4 phasor (range 0 - 1)
kphase3   =         kphase3 * 3          ; reScale to the range 0 - 3
kphase4   phasor    kBPS/4               ; 4/4 phasor (range 0 - 1)
kphase4   =         kphase4 * 4          ; reScale tot he range 0 - 4
          rireturn

kphase    =         kphase4              ; default phase mode (4/4)

; lower buttons always take precedence so start with higher button in 'if' interrogations
          if gkbut10==1 then
kphase    =         kphase4
          endif
          if gkbut9==1 then
kphase    =         kphase4
          endif
          if gkbut8==1 then
kphase    =         kphase4
          endif
          if gkbut7==1 then
kphase    =         kphase4
          endif
          if gkbut6==1 then
kphase    =         kphase4
          endif
          if gkbut5==1 then
kphase    =         kphase4
          endif
          if gkbut4==1 then
kphase    =         kphase4
          endif
          if gkbut3==1 then
kphase    =         kphase4
          endif
          if gkbut2==1 then
kphase    =         kphase4
          endif
          if gkbut1==1 then
kphase    =         kphase3
          endif

; initialise the p fields (timedseqs p-field outputs are also input variables)
kpBD_1    init      0
kpBD_2    init      0
kpBD_3    init      0
kpBD_4    init      0

kpSn1_1   init      0
kpSn1_2   init      0
kpSn1_3   init      0
kpSn1_4   init      0

kpSn2_1   init      0
kpSn2_2   init      0
kpSn2_3   init      0
kpSn2_4   init      0

kpRS_1    init      0
kpRS_2    init      0
kpRS_3    init      0
kpRS_4    init      0

kpCy1_1   init      0
kpCy1_2   init      0
kpCy1_3   init      0
kpCy1_4   init      0

kpCy2_1   init      0
kpCy2_2   init      0
kpCy2_3   init      0
kpCy2_4   init      0

kpBo1_1   init      0
kpBo1_2   init      0
kpBo1_3   init      0
kpBo1_4   init      0

kpBo2_1   init      0
kpBo2_2   init      0
kpBo2_3   init      0
kpBo2_4   init      0

kpBo3_1   init      0
kpBo3_2   init      0
kpBo3_3   init      0
kpBo3_4   init      0

kpCl_1    init      0
kpCl_2    init      0
kpCl_3    init      0
kpCl_4    init      0

kpCo_1    init      0
kpCo_2    init      0
kpCo_3    init      0
kpCo_4    init      0

kpGu_1    init      0
kpGu_2    init      0
kpGu_3    init      0
kpGu_4    init      0

kpMa_1    init      0
kpMa_2    init      0
kpMa_3    init      0
kpMa_4    init      0

kpQu_1    init      0
kpQu_2    init      0
kpQu_3    init      0
kpQu_4    init      0

kpTa_1    init      0
kpTa_2    init      0
kpTa_3    init      0
kpTa_4    init      0

; initialise note triggers
ktriggerBD =         0
ktriggerSn1 =         0
ktriggerSn2 =         0
ktriggerRS =         0
ktriggerCy1 =         0
ktriggerCy2 =         0
ktriggerBo1 =         0
ktriggerBo2 =         0
ktriggerBo3 =         0
ktriggerCo =         0
ktriggerCl =         0
ktriggerMa =         0
ktriggerGu =         0
ktriggerQu =         0
ktriggerTa =         0

kmintim   init      0.01                 ; minimum allowed time between note triggering (to prevent erroneous double triggerings)

; macro within which an instrument is scanned

; read instrument rhythm tables
          if gkUpperLower==1 then        ; upper rhythm selected

          if gkbut1==1 then              ; WALTZ
ktrigger  timedseq  kphase+0.99, giBD01, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giSn201, kpSn2_1, kpSn2_2, kpSn2_3, kpSn2_4
ktriggerSn2 =         ktriggerSn2 + ktrigger
ktrigger  timedseq  kphase+0.99, giCy201, kpCy2_1, kpCy2_2, kpCy2_3, kpCy2_4
ktriggerCy2 =         ktriggerCy2 + ktrigger
ktrigger  timedseq  kphase+0.99, giGu01, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu01, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa01, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut2==1 then              ; SAMBA
ktrigger  timedseq  kphase+0.99, giBD02, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giBo302, kpBo3_1, kpBo3_2, kpBo3_3, kpBo3_4
ktriggerBo3 =         ktriggerBo3 + ktrigger
ktrigger  timedseq  kphase+0.99, giCo02, kpCo_1, kpCo_2, kpCo_3, kpCo_4
ktriggerCo =         ktriggerCo + ktrigger
ktrigger  timedseq  kphase+0.99, giQu02, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu02, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa02, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut3==1 then              ; MAMBO
ktrigger  timedseq  kphase+0.99, giBD03, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giBo303, kpBo3_1, kpBo3_2, kpBo3_3, kpBo3_4
ktriggerBo3 =         ktriggerBo3 + ktrigger
ktrigger  timedseq  kphase+0.99, giCo03, kpCo_1, kpCo_2, kpCo_3, kpCo_4
ktriggerCo =         ktriggerCo + ktrigger
ktrigger  timedseq  kphase+0.99, giQu03, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu03, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa03, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut4==1 then              ; RUMBA
ktrigger  timedseq  kphase+0.99, giBD04, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giCy104, kpCy1_1, kpCy1_2, kpCy1_3, kpCy1_4
ktriggerCy1 =         ktriggerCy1 + ktrigger
ktrigger  timedseq  kphase+0.99, giBo104, kpBo1_1, kpBo1_2, kpBo1_3, kpBo1_4
ktriggerBo1 =         ktriggerBo1 + ktrigger
ktrigger  timedseq  kphase+0.99, giBo204, kpBo2_1, kpBo2_2, kpBo2_3, kpBo2_4
ktriggerBo2 =         ktriggerBo2 + ktrigger
ktrigger  timedseq  kphase+0.99, giBo304, kpBo3_1, kpBo3_2, kpBo3_3, kpBo3_4
ktriggerBo3 =         ktriggerBo3 + ktrigger
ktrigger  timedseq  kphase+0.99, giCl04, kpCl_1, kpCl_2, kpCl_3, kpCl_4
ktriggerCl =         ktriggerCl + ktrigger
ktrigger  timedseq  kphase+0.99, giQu04, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu04, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa04, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut5==1 then              ; TANGO
ktrigger  timedseq  kphase+0.99, giBD05, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giCy205, kpCy2_1, kpCy2_2, kpCy2_3, kpCy2_4
ktriggerCy2 =         ktriggerCy2 + ktrigger
ktrigger  timedseq  kphase+0.99, giQu04, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu04, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa05, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut6==1 then              ; BOSSANOVA
ktrigger  timedseq  kphase+0.99, giBD06, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giRS06, kpRS_1, kpRS_2, kpRS_3, kpRS_4
ktriggerRS =         ktriggerRS + ktrigger
ktrigger  timedseq  kphase+0.99, giQu06, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu06, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa06, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut7==1 then              ; ROCK 1
ktrigger  timedseq  kphase+0.99, giBD07, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giSn107, kpSn1_1, kpSn1_2, kpSn1_3, kpSn1_4
ktriggerSn1 =         ktriggerSn1 + ktrigger
ktrigger  timedseq  kphase+0.99, giSn207, kpSn2_1, kpSn2_2, kpSn2_3, kpSn2_4
ktriggerSn2 =         ktriggerSn2 + ktrigger
ktrigger  timedseq  kphase+0.99, giMa08, kpMa_1, kpMa_2, kpMa_3, kpMa_4
ktriggerMa =         ktriggerMa + ktrigger
ktrigger  timedseq  kphase+0.99, giQu07, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu07, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa07, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut8==1 then              ; ROCK 2
ktrigger  timedseq  kphase+0.99, giBD08, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giSn108, kpSn1_1, kpSn1_2, kpSn1_3, kpSn1_4
ktriggerSn1 =         ktriggerSn1 + ktrigger
ktrigger  timedseq  kphase+0.99, giSn208, kpSn2_1, kpSn2_2, kpSn2_3, kpSn2_4
ktriggerSn2 =         ktriggerSn2 + ktrigger
ktrigger  timedseq  kphase+0.99, giMa08, kpMa_1, kpMa_2, kpMa_3, kpMa_4
ktriggerMa =         ktriggerMa + ktrigger
ktrigger  timedseq  kphase+0.99, giQu08, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu08, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa08, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut9==1 then              ; MARCH 2/4
ktrigger  timedseq  kphase+0.99, giBD09, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giSn209, kpSn2_1, kpSn2_2, kpSn2_3, kpSn2_4
ktriggerSn2 =         ktriggerSn2 + ktrigger
ktrigger  timedseq  kphase+0.99, giMa09, kpMa_1, kpMa_2, kpMa_3, kpMa_4
ktriggerMa =         ktriggerMa + ktrigger
ktrigger  timedseq  kphase+0.99, giQu09, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu09, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
          endif

          if gkbut10==1 then             ; SWING
ktrigger  timedseq  kphase+0.99, giBD10, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giCy110, kpCy1_1, kpCy1_2, kpCy1_3, kpCy1_4
ktriggerCy1 =         ktriggerCy1 + ktrigger
ktrigger  timedseq  kphase+0.99, giQu10, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giGu10, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
          endif

; START OF BAR GREEN LED INDICATOR
ktrigger  trigger   kphase, 0.01, 0      ; indicator trigger
          schedkwhen ktrigger, 0, 0, 150, 0, 0 ; call indicator 'on' instrument (which then calls indicator off instrument)

          else                           ; lower rhythm selected

          if gkbut1==1 then              ; JAZZ WALTZ
ktrigger  timedseq  kphase+0.99, giBD11, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giSn211, kpSn2_1, kpSn2_2, kpSn2_3, kpSn2_4
ktriggerSn2 =         ktriggerSn2 + ktrigger
ktrigger  timedseq  kphase+0.99, giCy211, kpCy2_1, kpCy2_2, kpCy2_3, kpCy2_4
ktriggerCy2 =         ktriggerCy2 + ktrigger
ktrigger  timedseq  kphase+0.99, giGu11, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu11, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa11, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut2==1 then              ; MERINGUE
ktrigger  timedseq  kphase+0.99, giBD12, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giBo312, kpBo3_1, kpBo3_2, kpBo3_3, kpBo3_4
ktriggerBo3 =         ktriggerBo3 + ktrigger
ktrigger  timedseq  kphase+0.99, giCo12, kpCo_1, kpCo_2, kpCo_3, kpCo_4
ktriggerCo =         ktriggerCo + ktrigger
ktrigger  timedseq  kphase+0.99, giGu12, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu12, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa12, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut3==1 then              ; CHA CHA
ktrigger  timedseq  kphase+0.99, giBD13, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giBo313, kpBo3_1, kpBo3_2, kpBo3_3, kpBo3_4
ktriggerBo3 =         ktriggerBo3 + ktrigger
ktrigger  timedseq  kphase+0.99, giCo13, kpCo_1, kpCo_2, kpCo_3, kpCo_4
ktriggerCo =         ktriggerCo + ktrigger
ktrigger  timedseq  kphase+0.99, giGu13, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu13, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa13, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut4==1 then              ; BEGUINE
ktrigger  timedseq  kphase+0.99, giBD14, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giCy214, kpCy2_1, kpCy2_2, kpCy2_3, kpCy2_4
ktriggerCy2 =         ktriggerCy2 + ktrigger
ktrigger  timedseq  kphase+0.99, giBo114, kpBo1_1, kpBo1_2, kpBo1_3, kpBo1_4
ktriggerBo1 =         ktriggerBo1 + ktrigger
ktrigger  timedseq  kphase+0.99, giBo214, kpBo2_1, kpBo2_2, kpBo2_3, kpBo2_4
ktriggerBo2 =         ktriggerBo2 + ktrigger
ktrigger  timedseq  kphase+0.99, giBo314, kpBo3_1, kpBo3_2, kpBo3_3, kpBo3_4
ktriggerBo3 =         ktriggerBo3 + ktrigger
ktrigger  timedseq  kphase+0.99, giGu14, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu14, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa14, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut5==1 then              ; HABANERA
ktrigger  timedseq  kphase+0.99, giBD15, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giCy215, kpCy2_1, kpCy2_2, kpCy2_3, kpCy2_4
ktriggerCy2 =         ktriggerCy2 + ktrigger
ktrigger  timedseq  kphase+0.99, giGu15, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu15, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa15, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut6==1 then              ; SLOW ROCK
ktrigger  timedseq  kphase+0.99, giBD16, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giRS16, kpRS_1, kpRS_2, kpRS_3, kpRS_4
ktriggerRS =         ktriggerRS + ktrigger
ktrigger  timedseq  kphase+0.99, giGu16, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu16, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa16, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut7==1 then              ; ROCK 3
ktrigger  timedseq  kphase+0.99, giBD17, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giSn117, kpSn1_1, kpSn1_2, kpSn1_3, kpSn1_4
ktriggerSn1 =         ktriggerSn1 + ktrigger
ktrigger  timedseq  kphase+0.99, giGu17, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu17, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa17, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut8==1 then              ; ROCK 4
ktrigger  timedseq  kphase+0.99, giBD18, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giSn118, kpSn1_1, kpSn1_2, kpSn1_3, kpSn1_4
ktriggerSn1 =         ktriggerSn1 + ktrigger
ktrigger  timedseq  kphase+0.99, giSn218, kpSn2_1, kpSn2_2, kpSn2_3, kpSn2_4
ktriggerSn2 =         ktriggerSn2 + ktrigger
ktrigger  timedseq  kphase+0.99, giGu18, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu18, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa18, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

          if gkbut9==1 then              ; MARCH 6/8
ktrigger  timedseq  kphase+0.99, giBD19, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giCy119, kpCy1_1, kpCy1_2, kpCy1_3, kpCy1_4
ktriggerCy1 =         ktriggerCy1 + ktrigger
ktrigger  timedseq  kphase+0.99, giGu19, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu19, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
          endif

          if gkbut10==1 then             ; LATIN SWING
ktrigger  timedseq  kphase+0.99, giBD20, kpBD_1, kpBD_2, kpBD_3, kpBD_4
ktriggerBD =         ktriggerBD + ktrigger
ktrigger  timedseq  kphase+0.99, giCy120, kpCy1_1, kpCy1_2, kpCy1_3, kpCy1_4
ktriggerCy1 =         ktriggerCy1 + ktrigger
ktrigger  timedseq  kphase+0.99, giBo120, kpBo1_1, kpBo1_2, kpBo1_3, kpBo1_4
ktriggerBo1 =         ktriggerBo1 + ktrigger
ktrigger  timedseq  kphase+0.99, giBo320, kpBo3_1, kpBo3_2, kpBo3_3, kpBo3_4
ktriggerBo3 =         ktriggerBo3 + ktrigger
ktrigger  timedseq  kphase+0.99, giGu20, kpGu_1, kpGu_2, kpGu_3, kpGu_4
ktriggerGu =         ktriggerGu + ktrigger
ktrigger  timedseq  kphase+0.99, giQu20, kpQu_1, kpQu_2, kpQu_3, kpQu_4
ktriggerQu =         ktriggerQu + ktrigger
ktrigger  timedseq  kphase+0.99, giTa20, kpTa_1, kpTa_2, kpTa_3, kpTa_4
ktriggerTa =         ktriggerTa + ktrigger
          endif

; START OF BAR RED LED INDICATOR
ktrigger  trigger   kphase, 0.01, 0      ; indicator trigger
          schedkwhen ktrigger, 0, 0, 160, 0, 0 ; call indicator 'on' instrument (which then calls indicator off instrument)

          endif

; play instruments according to triggers and p-fields read from the tables
          schedkwhen ktriggerBD*kpBD_1*gkstatus1, kmintim, 0, kpBD_1, 0, 0.001, kpBD_4
          schedkwhen ktriggerSn1*kpSn1_1*gkstatus2, kmintim, 0, kpSn1_1, 0, 0.001, kpSn1_4
          schedkwhen ktriggerSn2*kpSn2_1*gkstatus3, kmintim, 0, kpSn2_1, 0, 0.001, kpSn2_4
          schedkwhen ktriggerRS*kpRS_1*gkstatus4, kmintim, 0, kpRS_1, 0, 0.001, kpRS_4
          schedkwhen ktriggerCy1*kpCy1_1*gkstatus5, kmintim, 0, kpCy1_1, 0, 0.001, kpCy1_4
          schedkwhen ktriggerCy2*kpCy2_1*gkstatus6, kmintim, 0, kpCy2_1, 0, 0.001, kpCy2_4
          schedkwhen ktriggerBo1*kpBo1_1*gkstatus7, kmintim, 0, kpBo1_1, 0, 0.001, kpBo1_4
          schedkwhen ktriggerBo2*kpBo2_1*gkstatus8, kmintim, 0, kpBo2_1, 0, 0.001, kpBo2_4
          schedkwhen ktriggerBo3*kpBo3_1*gkstatus9, kmintim, 0, kpBo3_1, 0, 0.001, kpBo3_4
          schedkwhen ktriggerCo*kpCo_1*gkstatus10, kmintim, 0, kpCo_1, 0, 0.001, kpCo_4
          schedkwhen ktriggerCl*kpCl_1*gkstatus11, kmintim, 0, kpCl_1, 0, 0.001, kpCl_4
kpGu_3    limit     kpGu_3*(60/gktempo), 0.04, 300 ; duration of guiro read from table and is also dependent upon tempo
          schedkwhen ktriggerGu*kpGu_1*gkstatus12, kmintim, 0, kpGu_1, 0, kpGu_3, kpGu_4
          schedkwhen ktriggerMa*kpMa_1*gkstatus13, kmintim, 0, kpMa_1, 0, 0.001, kpMa_4
          schedkwhen ktriggerQu*kpQu_1*gkstatus14, kmintim, 0, kpQu_1, 0, 0.001, kpQu_4
          schedkwhen ktriggerTa*kpTa_1*gkstatus15, kmintim, 0, kpTa_1, 0, 0.001, kpTa_4
          endin

giFlashTime =         0.1

          instr     101                  ; Korg Minipops 7: Bass Drum
; chnset    giOn,"Act1"                    ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act1"}}            ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act1"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
p3        =         0.437
kactive   active    p1                   ; turnoff older active notes
; if kactive>1 then
; turnoff
; endif
ifrq      =         64                   ; fundemantal pitch
asig      mpulse    1, 0                 ; generate a click impulse
asig      reson     asig, ifrq, ifrq*0.001, 2 ; reson filter it
asig      tone      asig, 500            ; lowpass filter it
aenv      transeg   1, p3, -14, 0        ; create an amplitude envelope
asig      =         asig * aenv * 225 * p4 * i(gkbassdrum) ; scale signal
gasend    =         gasend + asig        ; add to accumulating global audio send variable
          endin

          instr     102                  ; Korg Minipops 7: Snare 1
; chnset    giOn,"Act2"                    ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act2"}}             ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act2"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1                   ; turnoff older overlapping notes
; if kactive>1 then
; turnoff
; endif
p3        =         0.387

; body of the sound (duration governed by p3)
anoise    pinkish   1                    ; generate some pink noise
asig      reson     anoise, 6250, 9000, 1 ; reson filter it
aenv      transeg   1, p3, -5, 0         ; create an amplitude envelope
asig      =         asig * aenv
asig      buthp     asig, 3000

; 'crack' at the beginning of the sound (duration governed by idur)
idur      =         0.006
acps      transeg   800, idur, -4, 60    ; pitch envelope
astrike   poscil    1, acps, gisine      ; sine oscillator 'crack'
aenv2     transeg   1, idur, -2, 0       ; amplitude envelope
astrike   =         astrike * aenv2      ; apply amplitude envelope
asig      =         ( ( astrike * 0.7 ) + (asig * 2 ) ) * p4 * i(gksnare1) ; balance the two sound components and scale the sound mixture
gasend    =         gasend + asig        ; add to accumulating global audio send variable
          endin

          instr     103                  ; Korg Minipops 7: Snare 2
; chnset    giOn,"Act3"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act3"}}         ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act3"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.4

anoise    pinkish   1
; asig    reson    anoise,5200,5000,1
asig      butbp     anoise, 5000, 8000
aenv      transeg   1, p3, -8, 0
asig      =         asig * aenv*p4
asig      buthp     asig, 3000

idur      =         0.005
acps      transeg   800, idur, -4, 200
astrike   poscil    1, acps, gisine
aenv2     transeg   1, idur, -2, 0
astrike   =         astrike * aenv2
asig      =         ((astrike*0.5) + (asig*2.3)) * p4 * i(gksnare2)
gasend    =         gasend + asig
          endin

          instr     104                  ; Korg Minipops 7: Rimshot
; chnset    giOn,"Act4"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act4"}}         ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act4"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.005
icps      =         1700
aenv      expon     1, p3, 0.0001
iphs      =         0.2
asig      oscili    aenv, icps, gisine, iphs
asig2     reson     asig, icps, 1500, 2
asig      buthp     ( (asig2 * 0.4 ) + asig ) * 0.3 * p4 * i(gkrimshot), 500
gasend    =         gasend + asig
          endin

          instr     105                  ; Korg Minipops 7: Cymbal 1
; chnset    giOn,"Act5"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act5"}}         ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act5"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.304
aenv      transeg   1, p3, -2, 0
anoise    dust2     1, 30000             ; CREATE NOISE SIGNAL
icf       =         6000
asig1     reson     anoise*aenv, icf, icf*0.7, 1
asig1     butlp     asig1, 14000
asig2     buthp     (asig1+(anoise*0.001))*aenv, 6000
asig      =         asig2 * aenv * 0.5 * p4 * i(gkcymbal1)
gasend    =         gasend + asig
          endin

          instr     106                  ; Korg Minipops 7: Cymbal 2
; chnset    giOn,"Act6"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act6"}}         ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act6"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         1.404

aenv      transeg   1, p3, -2, 0
anoise    dust2     1, 10000
icf       =         5000
asig      reson     anoise*aenv, icf, icf*0.9, 1
asig      tone      asig, 12000
asig      buthp     asig*aenv, 6000
asig      =         asig*aenv

idur      =         0.004
acps      transeg   1000, idur, -4, 400
astrike   poscil    1, acps, gisine
aenv2     transeg   1, idur, -2, 0
astrike   =         astrike * aenv2

asig      =         ( (astrike * 0.2 ) + (asig * 1.5 ) ) * p4 * i(gkcymbal2)
gasend    =         gasend + asig
          endin

          instr     107                  ; Minipops: Bongo 1
; chnset    giOn,"Act7"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act7"}}         ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act7"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.2
aenv      transeg   1, p3, 13, 0
asig      mpulse    1, 0
icps      =         630                  ; 588
asig      reson     asig, icps, icps*0.03, 2
asig      buthp     asig, 300
asig      butlp     asig, 8000
asig      =         asig * 4 * aenv * p4 * i(gkbongo1)
gasend    =         gasend + asig
          endin

          instr     108                  ; Korg Minipops 7: Bongo 2
; chnset    giOn,"Act8"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act8"}}         ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act8"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.3
kcps      expon     400, p3, 390         ; bongo 2 freq. and that of claves (body) should correspond
aenv      transeg   1, p3-0.005, 0, 0.1, 0.005, 0, 0
asig      mpulse    1, 0
asig      reson     asig, kcps, kcps*0.03, 2
asig      tone      asig, 5000
asig      buthp     asig, 100
asig      =         asig * 4 * aenv * p4 * i(gkbongo2)
gasend    =         gasend + asig
          endin

          instr     109                  ; Korg Minipops 7: Bongo 3
; chnset    giOn,"Act9"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act9"}}         ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act9"   ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         1.229
icps      =         194                  ; 187
aenv      transeg   0, 0.001, -2, 1, p3-0.001, -2, 0
asig      mpulse    1, 0
kbw       linseg    0.05, 0.01, 0.008
asig      reson     asig, icps, icps*kbw, 2
asig      butlp     asig, 11000
asig      =         asig * 5 * aenv * p4 * i(gkbongo3)
gasend    =         gasend + asig
          endin

          instr     110                  ; Korg Minipops 7: Claves
; chnset    giOn,"Act10"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act10"}}        ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act10"  ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.186
aenv      line      1, p3, 0
asig      mpulse    1, 0
icps1     =         400                  ; 410 ; body - ; bongo 2 freq. and that of claves (body) should correspond
asig1     reson     asig, icps1, icps1*0.025, 2
icps2     =         2180                 ; strike
asig2     reson     asig, icps2, icps2*0.03, 2
asig      =         (asig1 + (asig2 * 1.3) ) * 3.2 * aenv * p4 * i(gkclaves)
gasend    =         gasend + asig
          endin

          instr     111                  ; Korg Minipops 7: Cowbell
; chnset    giOn,"Act11"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act11"}}        ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act11"  ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.3
aenv      line      1, p3, 0
astrike   mpulse    1, 0
icps1     =         850
asig1     reson     astrike, icps1, icps1*0.007, 2 ; low (body)
icps2     =         4707
asig2     reson     astrike, icps2, icps2*0.03, 2 ; high (strike)
amix      =         asig1 + (asig2 * 0.8)
amix      buthp     amix, 100
asig      =         amix * aenv * p4 * i(gkcowbell) * 3
gasend    =         gasend + asig
          endin

          instr     112                  ; Korg Minipops 7: Guiro
; chnset    giOn,"Act12"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act12"}}        ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act12"  ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
idur      =         (p3=3600?0.256 : p3*0.9)
kcps      transeg   66, idur, 2, 77
asig      vco2      0.1, kcps, 6         ; ,0.0005
icf       =         2000
asig      reson     asig, 4300, 3000, 1
asig      buthp     asig, 1000
aenv      linseg    0, 0.001, 1, p3-0.111, 0.6, 0.1, 1, 0.01, 0
asig      =         asig * 0.012 * aenv * i(gkguiro) * p4
gasend    =         gasend + asig
          endin

          instr     113                  ; Korg Minipops 7: Maracas
; chnset    giOn,"Act13"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act13"}}        ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act13"  ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.05
asig      noise     1, 0.04
icf       =         5000
asig      reson     asig, 9000, 4000, 2
asig      buthp     asig, 2000
aenv      transeg   1, p3, -4, 0
asig      =         asig * aenv * 0.35 * p4 * i(gkmaracas)
gasend    =         gasend + asig
          endin

          instr     114                  ; Korg Minipops 7: Quijada
; chnset    giOn,"Act14"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act14"}}        ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act14"  ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.817

idur1     =         0.817
apulse1   mpulse    1, 1/22.7272
kenv1     transeg   0.8, 0.05, 1, 1, idur1-0.05, -6, 0
apulse1   reson     apulse1, 2727, 400, 1

idur2     =         0.32
apulse2   mpulse    1, 1/13.1579
kenv2     transeg   0.8, 0.05, 1, 1, idur2-0.05, -6, 0
apulse2   reson     apulse2, 2727, 400, 1

amix      =         ((apulse1 * kenv1 * 4) + (apulse2 * kenv2 * 4)) * i(gkquijada) * p4
asig      buthp     amix, 550
gasend    =         gasend + asig
          endin

          instr     115                  ; Korg Minipops 7: Tambourine
; chnset    giOn,"Act15"                ; turn instrument indicator on
; scoreline_i    {{ i 201 0.1 0 "Act15"}}        ; call instrument to turn off indicator after a short delay
          xtratim   giFlashTime
krelease  release                        ; SENSE RELEASE OF THIS NOTE ('1' WHEN RELEASED, OTHERWISE ZERO)
          chnset    1-krelease, "Act15"  ; TURN ON ACTIVE LIGHT WHEN NOTE STARTS, TURN IT OFF WHEN NOTE ENDS
kactive   active    p1
; if kactive>1 then
; turnoff
; endif
p3        =         0.271
aenv      transeg   1, p3, -8, 0
; aenv    linseg    1, 0.02, 1, 0.01, 0.4, p3-0.02-0.01, 0
anoise    noise     1, 0
asig      reson     anoise*aenv, 4600, 100, 2
asig      buthp     asig+(anoise*0.1*aenv), 7000
asig      reson     asig, 9000, 3000, 1
asig      =         asig * aenv * 1.5 * i(gktambourine) * p4
gasend    =         gasend + asig
          endin

          instr     150                  ; green indicator on
          chnset    giOn, "Indic1"
          event_i   "i", p1+1, 0.1, 0
          endin

          instr     151                  ; green indicator off
          chnset    giOff, "Indic1"
          endin

          instr     160                  ; green indicator on
          chnset    giOn, "Indic2"
          event_i   "i", p1+1, 0.1, 0
          endin

          instr     161                  ; green indicator off
          chnset    giOff, "Indic2"
          endin

          instr     199
          if gkcutup==0 then             ; if 'mash' button is off...
          turnoff                        ; ...turn this instrument off
          endif

; input parameters for bbcut
; ; << 4/4 >>
isubdiv   =         8
ibarlen   =         2
iphrase   =         8
irepeats  =         2
istutspd  =         4
istutchnc =         1

; ; << 12/8 >>
; isubdiv        =    12
; ibarlen        =    4
; iphrase        =    4
; irepeats       =    3
; istutspd       =    3
; istutchnc      =    1

asig      bbcutm    gasend, i(gktempo)/60, isubdiv, ibarlen, iphrase, irepeats, istutspd, istutchnc
gasend    =         gasend + asig

          if gkOnOff==0 then             ; if main on/off button is turned off...
          turnoff                        ; ... turn this instrument off too
          endif
          endin

          instr     200                  ; output
kon       =         1
koff      =         0

kporttime linseg    0, 0.001, 0.05

gasend    =         gasend * 3

ktrig     changed   gkdist
          if ktrig==1 then
          reinit    RESTART_DIST
          endif
RESTART_DIST:
          if i(gkdist)>0 then
          chnset    giOn, "DistOn"
          else
          chnset    giOff, "DistOn"
          endif
          if gkdist>0 then
gasend    clip      gasend, 0, 1-(i(gkdist)*0.99)
          rireturn
gasend    dam       gasend, 0.25, 1, 1.35, 0.01, 0.01 ; compress the signal (whenever distortion is on)
          endif
; thr  rat1 rat2 tim1  tim2

; foldover effect (downsampling)
          if gkfold>0 then
          chnset    kon, "FoldOn"
          else
          chnset    koff, "FoldOn"
          endif
gkfold    portk     gkfold, kporttime
          if gkfold>0 then
gasend    fold      gasend, 1+(gkfold*300)
          endif
ktrig     changed   gkfold

gasend    tone      gasend, 10000        ; cut high frequencies
gasend    atone     gasend, 100          ; cut low frequencies

gasend    =         gasend * gkvolume

          outs      gasend*1.8, gasend*1.8
          clear     gasend
          endin

          instr     201
Sname     =         p4
          chnset    giOff, Sname
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 1    0 24  ; the panel
i 200  0 24  ; output
</CsScore>
</CsoundSynthesizer>
