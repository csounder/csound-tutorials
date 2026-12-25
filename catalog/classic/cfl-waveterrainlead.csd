<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-waveterrainlead.csd: Wave Terrain Lead
; Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Wave Terrain Lead
; ; by Iain McCurdy
; ; Expanded for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com
gkcx      init      0.2   ; Xcentre, 0 to 1
gkcy      init      0.7   ; Ycentre, 0 to 1
gkrx      init      2.3   ; Xradius, 0 to 5
gkry      init      0.3   ; Yradius, 0 to 5
gkatt     init      0.14  ; Attack, 0.001 to 6
gkrel     init      0.01  ; Release, 0.001 to 6
gksus     init      1     ; Sustain, 0 to 1
gkdec     init      1     ; Decay, 0 to 1
gkRvbSnd  init      0     ; Reverb
gkJitX    init      0.1   ; Xjitter, 0 to 5
gkJitY    init      0.1   ; Yjitter, 0 to 5
gk1_1     init      1     ; XPartial1, 0 to 1
gk1_2     init      0     ; XPartial2, 0 to 1
gk1_3     init      0.33  ; XPartial3, 0 to 1
gk1_4     init      0     ; XPartial4, 0 to 1
gk1_5     init      0.2   ; XPartial5, 0 to 1
gk1_6     init      0     ; XPartial6, 0 to 1
gk1_7     init      0.14  ; XPartial7, 0 to 1
gk1_8     init      0     ; XPartial8, 0 to 1
gk1_9     init      0.11  ; XPartial9, 0 to 1
gk1_10    init      0     ; XPartial10, 0 to 1
gk1_11    init      0     ; XPartial11, 0 to 1
gk1_12    init      0     ; XPartial12, 0 to 1
gk2_1     init      1     ; YPartial1, 0 to 1
gk2_2     init      0     ; YPartial2, 0 to 1
gk2_3     init      0     ; YPartial3, 0 to 1
gk2_4     init      0     ; YPartial4, 0 to 1
gk2_5     init      0     ; YPartial5, 0 to 1
gk2_6     init      0     ; YPartial6, 0 to 1
gk2_7     init      0     ; YPartial7, 0 to 1
gk2_8     init      0     ; YPartial8, 0 to 1
gk2_9     init      0     ; YPartial9, 0 to 1
gk2_10    init      0     ; YPartial10, 0 to 1
gk2_11    init      0     ; YPartial11, 0 to 1
gk2_12    init      0     ; YPartial12, 0 to 1
gklfotype init      1     ; LFO Shape, 0 to 5
gkfqstart init      100   ; Filt Start, 20 to 20000
gkfqtime  init      1     ; Filt Dur, 0.01 to 5
gkfqend   init      20000 ; Filt End, 20 to 20000
gkcenttmp init      0     ; Cents, -100 to 100
gksemi    init      0     ; Semitones, -12 to 12
gkdetune  init      0     ; Detune, -0.5 to 0.5
gkspread  init      0.5   ; Spread, 0 to 1
gklfoamp  init      0     ; Lfo Amp, 0 to 50
gklforate init      4.7   ; Lfo Rate, 0 to 20
gkq       init      0.05  ; Q, 0 to 0.99
gkporttime init      0    ; Glide, 0 to 0.5

          maxalloc  4, 1

giKybdScaling ftgen     0, 0, 128, 5, 1, 32, 1, 96, 0.4
giExp1    ftgen     0, 0, 129, -25, 0, 1.0, 128, 8000.0

giwave1   ftgen     1, 0, 8192, 10, i(gk1_1), i(gk1_2), i(gk1_3), i(gk1_4), i(gk1_5), i(gk1_6), i(gk1_7), i(gk1_8), \
                      i(gk1_9), i(gk1_10), i(gk1_11), i(gk1_12)
giwave2   ftgen     2, 0, 8192, 10, i(gk2_1), i(gk2_2), i(gk2_3), i(gk2_4), i(gk2_5), i(gk2_6), i(gk2_7), i(gk2_8), \
                      i(gk2_9), i(gk2_10), i(gk2_11), i(gk2_12)
          instr     1999  ; the end
          event_i   "e", 0, 8
          endin

          instr     1

ktrig     metro     10
          if (ktrig == 1) then

gkamp     =         2
; X Wave
; Y Wave
          endif
kon       init      1
          if kon == 1 then
kon       =         9
          event     "i", 2, 0, 60000
          endif

          endin

          instr     2
ktrig     changed   gk1_1, gk1_2, gk1_3, gk1_4, gk1_5, gk1_6, gk1_7, gk1_8, gk1_9, gk1_10, gk1_11, gk1_12, gk2_1, \
                      gk2_2, gk2_3, gk2_4, gk2_5, gk2_6, gk2_7, gk2_8, gk2_9, gk2_10, gk2_11, gk2_12
          if ktrig=1 then
          reinit    UPDATE
          endif
UPDATE:

giwave1   ftgen     1, 0, 8192, 10, i(gk1_1), i(gk1_2), i(gk1_3), i(gk1_4), i(gk1_5), i(gk1_6), i(gk1_7), i(gk1_8), \
                      i(gk1_9), i(gk1_10), i(gk1_11), i(gk1_12)
giwave2   ftgen     2, 0, 8192, 10, i(gk2_1), i(gk2_2), i(gk2_3), i(gk2_4), i(gk2_5), i(gk2_6), i(gk2_7), i(gk2_8), \
                      i(gk2_9), i(gk2_10), i(gk2_11), i(gk2_12)
          rireturn
          endin

          instr     3
; ;Tuning Block:

gkbend    init      0     ; pitch bend
imidinn   =         p4
kcent     =         gkcenttmp * 0.01
gkfrq1    =         cpsmidinn(imidinn + gksemi + kcent + gkbend)
gkfrq2    =         cpsmidinn(imidinn + gksemi + kcent + gkdetune + gkbend)
giamp     =         1*p5/127 ; velocity

gkRadEnv  madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
          schedkwhen 1, 0, 1, 4, 0, 3600
          endin

          instr     4
kporttime1 linseg    0, (.01), 1, (1), 1
kporttime1 =         kporttime1 * gkporttime
kfrq1     portk     gkfrq1, kporttime1
kfrq2     portk     gkfrq2, kporttime1

; ;Monophonic Part:
kreltrig  release
gkinstrcount active    3
          if gkinstrcount!=0||kreltrig=1 kgoto GO
          turnoff
GO:
ioutfix   =         1.2
iporttime =         0.05
kporttime linseg    0, 0.01, iporttime
iMIDIActiveValue =         1
iMIDIflag =         0

klfo      lfo       gklfoamp, gklforate, i(gklfotype)
kfilt     expseg    max:i(i(gkfqstart), .001), max:i(i(gkfqtime), .001), max:i(i(gkfqend), .001), 6000, i(gkfqend)

kcx       portk     gkcx, kporttime
kcy       portk     gkcy, kporttime
krx       portk     gkrx, kporttime
kry       portk     gkry, kporttime

krxJit    jspline   gkJitX, 1, 10
kryJit    jspline   gkJitY, 1, 10

asigL     wterrain  giamp, kfrq1+klfo, kcx, kcy, krx*gkRadEnv*(1+krxJit), kry*gkRadEnv*(1+kryJit), giwave1, giwave2
asigR     wterrain  giamp, kfrq2+klfo, kcx, kcy, krx*gkRadEnv*(1+krxJit), kry*gkRadEnv*(1+kryJit), giwave1, giwave2
asigL     dcblock   asigL
asigR     dcblock   asigR

aenv      expseg    0.001, 0.01, 1, 1, 1
asig1     =         asigL * aenv
asig2     =         asigR * aenv

aoutA     moogladder asig1, kfilt, gkq
aoutB     moogladder asig2, kfilt, gkq

aout1     balance   aoutA, asig1
aout2     balance   aoutB, asig2

; ;Spread Section:
aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5
          outs      (aoutL*ioutfix)*.69, (aoutR*ioutfix)*.69
          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
i 1    0 7.5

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
