<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-mode-sounds.csd: Struck Objects from Mode Filters
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   3, 3                ; INITIALISE ZAK SPACE (3 A-RATE AND 3 K-RATE VARIABLES)

gkQ       init      0.0

gisine    ftgen     0, 0, 131072, 10, 1 ; FUNCTION TABLE THAT STORES A SINGLE CYCLE OF A SINE WAVE

; TABLES FOR EXP SLIDER
giExp1    ftgen     0, 0, 129, -25, 0, 20.0, 128, 5000.0
giExp2    ftgen     0, 0, 129, -25, 0, 10.0, 128, 10000.0
giExp3    ftgen     0, 0, 129, -25, 0, 20.0, 128, 20000.0

; FUNCTION TABLES STORING MODAL FREQUENCY RATIOS
; single
girtos1   ftgen     0, 0, 2, -2, 1, 1

; dahina
girtos2   ftgen     0, 0, -6, -2, 1, 2.89, 4.95, 6.99, 8.01, 9.02

; banyan
girtos3   ftgen     0, 0, -6, -2, 1, 2.0, 3.01, 4.01, 4.69, 5.63

; xylophone
girtos4   ftgen     0, 0, -6, -2, 1, 3.932, 9.538, 16.688, 24.566, 31.147

; tibetan bowl (180mm)
girtos5   ftgen     0, 0, -7, -2, 1, 2.77828, 5.18099, 8.16289, 11.66063, 15.63801, 19.99

; spinel sphere with diameter of 3.6675mm
girtos6   ftgen     0, 0, -24, -2, 1, 1.026513174725, 1.4224916858532, 1.4478690202098, 1.4661959580455, \
                      1.499452545408, 1.7891839345101, 1.8768994627782, 1.9645945254541, 1.9786543873113, \
                      2.0334612432847, 2.1452852391916, 2.1561524686621, 2.2533435661294, 2.2905090816065, \
                      2.3331798413917, 2.4567715528268, 2.4925556408289, 2.5661806088514, 2.6055768738808, \
                      2.6692760296751, 2.7140956766436, 2.7543617293425, 2.7710411870043

; pot lid
girtos7   ftgen     0, 0, -6, -2, 1, 3.2, 6.23, 6.27, 9.92, 14.15

; red cedar wood plate
girtos8   ftgen     0, 0, -4, -2, 1, 1.47, 2.09, 2.56

; tubular bell
girtos9   ftgen     0, 0, -10, -2, 272/437, 538/437, 874/437, 1281/437, 1755/437, 2264/437, 2813/437, 3389/437, 4822/437, 5255/437

; redwood wood plate
girtos10  ftgen     0, 0, -4, -2, 1, 1.47, 2.11, 2.57

; douglas fir wood plate
girtos11  ftgen     0, 0, -4, -2, 1, 1.42, 2.11, 2.47

; uniform wooden bar
girtos12  ftgen     0, 0, -6, -2, 1, 2.572, 4.644, 6.984, 9.723, 12

; uniform aluminum bar
girtos13  ftgen     0, 0, -6, -2, 1, 2.756, 5.423, 8.988, 13.448, 18.680

; vibraphone 1
girtos14  ftgen     0, 0, -6, -2, 1, 3.984, 10.668, 17.979, 23.679, 33.642

; vibraphone 2
girtos15  ftgen     0, 0, -6, -2, 1, 3.997, 9.469, 15.566, 20.863, 29.440

; Chalandi plates
girtos16  ftgen     0, 0, -5, -2, 1, 1.72581, 5.80645, 7.41935, 13.91935

; tibetan bowl (152 mm)
girtos17  ftgen     0, 0, -7, -2, 1, 2.66242, 4.83757, 7.51592, 10.64012, 14.21019, 18.14027

; tibetan bowl (140 mm)
girtos18  ftgen     0, 0, -5, -2, 1, 2.76515, 5.12121, 7.80681, 10.78409

; wine glass
girtos19  ftgen     0, 0, -5, -2, 1, 2.32, 4.25, 6.63, 9.38

; small handbell
girtos20  ftgen     0, 0, -22, -2, 1, 1.0019054878049, 1.7936737804878, 1.8009908536585, 2.5201981707317, \
                      2.5224085365854, 2.9907012195122, 2.9940548780488, 3.7855182926829, 3.8061737804878, \
                      4.5689024390244, 4.5754573170732, 5.0296493902439, 5.0455030487805, 6.0759908536585, \
                      5.9094512195122, 6.4124237804878, 6.4430640243902, 7.0826219512195, 7.0923780487805, \
                      7.3188262195122, 7.5551829268293

; user definable
girtos21  ftgen     0, 0, -24, -2, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24

; TABLE OF SCALING FACTORS FOR INDIVIDUAL Q VALUES
giQs      ftgen     0, 0, -24, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
; TABLE OF SCALING FACTORS FOR INDIVIDUAL AMP VALUES
giAmps    ftgen     0, 0, -24, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1

; TECHNIQUE OF ITERATION WITHIN A UDO WAS INSPIRED BY STEVEN YI'S ARTICLE IN SUMMER 2006 CSOUND JOURNAL - THANKS STEVEN!
; USER DEFINED OPCODES

          opcode    modemodule, 0, akiii ; MODE UDO (K-RATE BASE FREQUENCY) - USED FOR NON-MIDI MODE
ain, kbase, icount, ialgfn, imodes xin  ; NAME INPUT VARIABLES
krto      table     icount-1, ialgfn    ; READ FREQUENCY RATIO FOR CURRENT MODE ACCORDING TO ITERATION COUNTER
kfrq      =         krto * kbase        ; DERIVE MODAL FREQUENCY FROM PRODUCT OF RATIO AND BASE FREQUENCY

          if kfrq > 14000 || krto = 0 goto SKIP ; LIMIT MODAL FREQUENCY UPPER LIMIT TO PREVENT EXPLOSIONS BY SKIPPING CODE IF MAXIMUM VALUE IS EXCEEDED (WITH A LITTLE HEADROOM)
kQ        table     icount-1, giQs
kAmp      table     icount-1, giAmps
a1        mode      ain, kfrq, gkQ*kQ   ; CREATE MODE SIGNAL
          zawm      a1*kAmp, 0          ; MIX MODE SIGNAL INTO THE ACCUMULATING ZAK AUDIO CHANNEL
icount    =         icount + 1          ; INCREMENT COUNTER IN PREPARTION FOR NEXT MODE
          if icount <= imodes then      ; IF ALL THE MODES IN THIS CURRENT INSTRUMENT HAVE NOT YET BEEN CREATED...
          modemodule ain, kbase, icount, ialgfn, imodes ; ...CALL modemodule UDO AGAIN WITH INCREMENTED COUNTER
          endif                         ; END OF CONDITIONAL BRANCHING
SKIP:                                   ; LABEL 'SKIP'
          endop                         ; END OF UDO

          opcode    modemodulei, 0, aiiii ; MODE UDO (I-RATE BASE FREQUENCY) - USED FOR MIDI MODE
ain, ibase, icount, ialgfn, imodes xin  ; NAME INPUT VARIABLES
irto      table     icount-1, ialgfn    ; READ FREQUENCY RATIO FOR CURRENT MODE ACCORDING TO ITERATION COUNTER
ifrq      =         irto * ibase        ; DERIVE MODAL FREQUENCY FROM PRODUCT OF RATIO AND BASE FREQUENCY

          if ifrq > 14000 goto SKIP     ; LIMIT MODAL FREQUENCY UPPER LIMIT TO PREVENT EXPLOSIONS BY SKIPPING CODE IF MAXIMUM VALUE IS EXCEEDED (WITH A LITTLE HEADROOM)
a1        mode      ain, ifrq, gkQ      ; CREATE MODE SIGNAL
          zawm      a1, 0               ; MIX MODE SIGNAL INTO THE ACCUMULATING ZAK AUDIO CHANNEL
icount    =         icount + 1          ; INCREMENT COUNTER IN PREPARTION FOR NEXT MODE
          if icount <= imodes then      ; IF ALL THE MODES IN THIS CURRENT INSTRUMENT HAVE NOT YET BEEN CREATED...
          modemodulei ain, ibase, icount, ialgfn, imodes ; ...CALL modemodule UDO AGAIN WITH INCREMENTED COUNTER
          endif                         ; END OF CONDITIONAL BRANCHING
SKIP:                                   ; LABEL 'SKIP'
          endop

          opcode    dopplerUDO, aa, akkk ; DOPPLER UDO
ain, krate, kDopDep, kPanDep xin        ; NAME INPUT VARIABLES
          setksmps  1                   ; CONTROL RATE WITHIN UDO IS 1
ioffset   init      ksmps/sr            ; DELAY OFFSET TIME
adlt      oscil     kDopDep, krate, gisine ; MODULATING DELAY TIME
kpan      oscil     kPanDep, krate, gisine ; MODULATING PANNING VARIABLE
abuf      delayr    (0.01)+ioffset      ; SET FOR MAXIMUM POSSIBLE DELAY TIME
atap      deltap3   adlt+kDopDep+ioffset ; TAP THE DELAY BUFFER
          delayw    ain                 ; WRITE AUDIO INTO DELAY BUFFER
a1, a2    pan2      atap, kpan + 0.5 + kPanDep ; PAN AUDIO FROM DELAY TAP
          xout      a1, a2              ; SEND AUDIO TO CALLER INSTRUMENT
          endop                         ; END OF UDO

          opcode    reverbsr, aa, aakk  ; REVERB UDO (USE OF A UDO FOR REVERB IS TO ALLOW THE SETTING OF A K-RATE INDEPENDENT OF THE GLOBAL K-RATE
          setksmps  1                   ; CONTROL RATE WITHIN UDO IS 1
ainsigL, ainsigR, kfblvl, kfco xin      ; NAME INPUT VARIABLES
arvbL, arvbR reverbsc  ainsigL, ainsigR, kfblvl, kfco ; USE reverbsc OPCODE
          xout      arvbL, arvbR        ; SEND AUDIO TO CALLER INSTRUMENT
          endop                         ; END OF UDO

; declare software channels to GUI
          chn_k     "BaseFreq_Value", 2
          chn_k     "Q_Value", 2
          chn_k     "LPF_Value", 2
          chn_k     "HPF_Value", 2

          instr     10                  ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkinput   init      0                   ; Input, 0 to 1: Impulse | Pink Noise
gksound   init      4                   ; Sound, 0 to 20: Single | Dahina | Banyan | Xylophone | Tibetan Bowl (180mm) | Spinel Sphere | Pot Lid | Red Cedar Wood Plate | Tubular Bell | Redwood Wood Plate | Douglas Fir Wood Plate | Uniform Wooden Bar | Uniform Aluminium Bar | Vibraphone 1 | Vibraphone 2 | Chalandi Plates | Tibetan Bowl (152mm) | Tibetan Bowl (140mm) | Wine Glass | Small Hand Bell | User
gkmodes   init      7                   ; Modes, 0 to 50
gkDopOn   init      0                   ; Q

; MODAL FREQUENCY RATIO INPUT BOXES FOR USER DEFINABLE ALGORITHM (ALGORITHM 21)
gkrto1    =         100                 ; Ratios: 01, 0 to 5000
gkrto2    =         200                 ; Ratios: 02, 0 to 5000
gkrto3    =         300                 ; Ratios: 03, 0 to 5000
gkrto4    =         400                 ; Ratios: 04, 0 to 5000
gkrto5    =         500                 ; Ratios: 05, 0 to 5000
gkrto6    =         600                 ; Ratios: 06, 0 to 5000
gkrto7    =         700                 ; Ratios: 07, 0 to 5000
gkrto8    =         800                 ; Ratios: 08, 0 to 5000
gkrto9    =         900                 ; Ratios: 09, 0 to 5000
gkrto10   =         1000                ; Ratios: 10, 0 to 5000
gkrto11   =         1100                ; Ratios: 11, 0 to 5000
gkrto12   =         1200                ; Ratios: 12, 0 to 5000
gkrto13   =         1300                ; Ratios: 13, 0 to 5000
gkrto14   =         1400                ; Ratios: 14, 0 to 5000
gkrto15   =         1500                ; Ratios: 15, 0 to 5000
gkrto16   =         1600                ; Ratios: 16, 0 to 5000
gkrto17   =         1700                ; Ratios: 17, 0 to 5000
gkrto18   =         1800                ; Ratios: 18, 0 to 5000
gkrto19   =         1900                ; Ratios: 19, 0 to 5000
gkrto20   =         2000                ; Ratios: 20, 0 to 5000
gkrto21   =         2100                ; Ratios: 21, 0 to 5000
gkrto22   =         2200                ; Ratios: 22, 0 to 5000
gkrto23   =         2300                ; Ratios: 23, 0 to 5000
gkrto24   =         2400                ; Ratios: 24, 0 to 5000

gkrto1    =         gkrto1 * 0.01
gkrto2    =         gkrto2 * 0.01
gkrto3    =         gkrto3 * 0.01
gkrto4    =         gkrto4 * 0.01
gkrto5    =         gkrto5 * 0.01
gkrto6    =         gkrto6 * 0.01
gkrto7    =         gkrto7 * 0.01
gkrto8    =         gkrto8 * 0.01
gkrto9    =         gkrto9 * 0.01
gkrto10   =         gkrto10 * 0.01
gkrto11   =         gkrto11 * 0.01
gkrto12   =         gkrto12 * 0.01
gkrto13   =         gkrto13 * 0.01
gkrto14   =         gkrto14 * 0.01
gkrto15   =         gkrto15 * 0.01
gkrto16   =         gkrto16 * 0.01
gkrto17   =         gkrto17 * 0.01
gkrto18   =         gkrto18 * 0.01
gkrto19   =         gkrto19 * 0.01
gkrto20   =         gkrto20 * 0.01
gkrto21   =         gkrto21 * 0.01
gkrto22   =         gkrto22 * 0.01
gkrto23   =         gkrto23 * 0.01
gkrto24   =         gkrto24 * 0.01

; SLIDERS
kbase     init      0.498               ; Base frequency, 0 to 1
gkbase    tablei    kbase, giExp1, 1
          chnset    gkbase, "BaseFreq_Value"
kQ        init      0.782               ; Q 2, 0 to 1
gkQ       tablei    kQ, giExp2, 1
          chnset    gkQ, "Q_Value"
gkdensity init      1                   ; Impulse density, 0.0625 to 10
kPinkLP   init      1                   ; Pink noise lowpass filter, 0 to 1
gkPinkLP  tablei    kPinkLP, giExp3, 1
          chnset    gkPinkLP, "LPF_Value"
kPinkHP   init      0                   ; Pink noise highpass filter, 0 to 1
gkPinkHP  tablei    kPinkHP, giExp3, 1
          chnset    gkPinkHP, "HPF_Value"
gkDopRate init      0.5                 ; Rate, 0 to 10
gkDopDep  init      0.0001              ; Doppler depth, 0.0001 to 0.005
gkPanDep  init      0.1                 ; Pan depth, 0 to 0.5
gkRvbSnd  init      0.3                 ; Reverb: Send, 0 to 1
gkRvbSze  init      0.8                 ; Reverb: Size, 0 to 1
gkOutGain init      0.5                 ; Gain, 0 to 1

; Q sliders
gkQ1      init      1                   ; Qs, 0.0001 to 1
gkQ2      init      1                   ; Q of each mode: 2, 0.0001 to 1
gkQ3      init      1                   ; Q of each mode: 3, 0.0001 to 1
gkQ4      init      1                   ; Q of each mode: 4, 0.0001 to 1
gkQ5      init      1                   ; Q of each mode: 5, 0.0001 to 1
gkQ6      init      1                   ; Q of each mode: 6, 0.0001 to 1
gkQ7      init      1                   ; Q of each mode: 7, 0.0001 to 1
gkQ8      init      1                   ; Q of each mode: 8, 0.0001 to 1
gkQ9      init      1                   ; Q of each mode: 9, 0.0001 to 1
gkQ10     init      1                   ; Q of each mode: 10, 0.0001 to 1
gkQ11     init      1                   ; Q of each mode: 11, 0.0001 to 1
gkQ12     init      1                   ; Q of each mode: 12, 0.0001 to 1
gkQ13     init      1                   ; Q of each mode: 13, 0.0001 to 1
gkQ14     init      1                   ; Q of each mode: 14, 0.0001 to 1
gkQ15     init      1                   ; Q of each mode: 15, 0.0001 to 1
gkQ16     init      1                   ; Q of each mode: 16, 0.0001 to 1
gkQ17     init      1                   ; Q of each mode: 17, 0.0001 to 1
gkQ18     init      1                   ; Q of each mode: 18, 0.0001 to 1
gkQ19     init      1                   ; Q of each mode: 19, 0.0001 to 1
gkQ20     init      1                   ; Q of each mode: 20, 0.0001 to 1
gkQ21     init      1                   ; Q of each mode: 21, 0.0001 to 1
gkQ22     init      1                   ; Q of each mode: 22, 0.0001 to 1
gkQ23     init      1                   ; Q of each mode: 23, 0.0001 to 1
gkQ24     init      1                   ; Q of each mode: 24, 0.0001 to 1

; Amp sliders
gkAmp1    init      1                   ; Amps, 0.0001 to 1
gkAmp2    init      1                   ; Amplitude: 02, 0.0001 to 1
gkAmp3    init      1                   ; Amplitude: 03, 0.0001 to 1
gkAmp4    init      1                   ; Amplitude: 04, 0.0001 to 1
gkAmp5    init      1                   ; Amplitude: 05, 0.0001 to 1
gkAmp6    init      1                   ; Amplitude: 06, 0.0001 to 1
gkAmp7    init      1                   ; Amplitude: 07, 0.0001 to 1
gkAmp8    init      1                   ; Amplitude: 08, 0.0001 to 1
gkAmp9    init      1                   ; Amplitude: 09, 0.0001 to 1
gkAmp10   init      1                   ; Amplitude: 10, 0.0001 to 1
gkAmp11   init      1                   ; Amplitude: 11, 0.0001 to 1
gkAmp12   init      1                   ; Amplitude: 12, 0.0001 to 1
gkAmp13   init      1                   ; Amplitude: 13, 0.0001 to 1
gkAmp14   init      1                   ; Amplitude: 14, 0.0001 to 1
gkAmp15   init      1                   ; Amplitude: 15, 0.0001 to 1
gkAmp16   init      1                   ; Amplitude: 16, 0.0001 to 1
gkAmp17   init      1                   ; Amplitude: 17, 0.0001 to 1
gkAmp18   init      1                   ; Amplitude: 18, 0.0001 to 1
gkAmp19   init      1                   ; Amplitude: 19, 0.0001 to 1
gkAmp20   init      1                   ; Amplitude: 20, 0.0001 to 1
gkAmp21   init      1                   ; Amplitude: 21, 0.0001 to 1
gkAmp22   init      1                   ; Amplitude: 22, 0.0001 to 1
gkAmp23   init      1                   ; Amplitude: 23, 0.0001 to 1
gkAmp24   init      1                   ; Amplitude: 24, 0.0001 to 1

ktrig1    changed   gksound             ; IF SOUND CHOICE CHANGES GENERATE A MOMENTARY '1' (BANG)
          if ktrig1=1 then
          reinit    RESTART
          endif
RESTART:
          if i(gksound)==0 then         ; Single
iBase     =         0.5077195           ; 330
iQ        =         0.6666600           ; 1000
          elseif i(gksound)==1 then     ; Dahina
iBase     =         0.3648900           ; 150
iQ        =         0.2329580           ; 50
          elseif i(gksound)==2 then     ; Banyan
iBase     =         0.5183400           ; 350
iQ        =         0.5491000           ; 444
          elseif i(gksound)==3 then     ; Xylophone
iBase     =         0.3765900           ; 160
iQ        =         0.4336500           ; 200
          elseif i(gksound)==4 then     ; Tibetan Bowl (180mm)
iBase     =         0.4350800           ; 221
iQ        =         0.7808000           ; 2200
          elseif i(gksound)==5 then     ; Spinel Sphere
iBase     =         0.7079800           ; 997.25
iQ        =         0.3010000           ; 80
          elseif i(gksound)==6 then     ; Pot Lid
iBase     =         0.4574400           ; 250
iQ        =         0.7254200           ; 1500
          elseif i(gksound)==7 then     ; Red Cedar Wood Plate
iBase     =         0.6439000           ; 700
iQ        =         0.3333200           ; 100
          elseif i(gksound)==8 then     ; Tubular Bell
iBase     =         0.5585450           ; 437
iQ        =         0.7669800           ; 2000
          elseif i(gksound)==9 then     ; Redwood Wood Plate
iBase     =         0.7084800           ; 1000
iQ        =         0.3333200           ; 100
          elseif i(gksound)==10 then    ; Douglas Fir Wood Plate
iBase     =         0.7415300           ; 1200
iQ        =         0.3920000           ; 150
          elseif i(gksound)==11 then    ; Uniform Wooden Bar
iBase     =         0.6439000           ; 700
iQ        =         0.4923900           ; 300
          elseif i(gksound)==12 then    ; Uniform Aluminium Bar
iBase     =         0.5060400           ; 327
iQ        =         0.6666600           ; 1000
          elseif i(gksound)==13 then    ; Vibraphone 1
iBase     =         0.5598000           ; 440
iQ        =         0.7669800           ; 2000
          elseif i(gksound)==14 then    ; Vibraphone 2
iBase     =         0.5598000           ; 440
iQ        =         0.7669800           ; 2000
          elseif i(gksound)==15 then    ; Chalandi Plates
iBase     =         0.2049000           ; 62
iQ        =         0.5662750           ; 500
          elseif i(gksound)==16 then    ; Tibetan Bowl (152mm)
iBase     =         0.4987000           ; 314
iQ        =         0.7808000           ; 2200
          elseif i(gksound)==17 then    ; Tibetan Bowl (140mm)
iBase     =         0.5928300           ; 528
iQ        =         0.7808000           ; 2200
          elseif i(gksound)==18 then    ; Wine Glass
iBase     =         0.7048270           ; 980
iQ        =         0.7253370           ; 1500
          elseif i(gksound)==19 then    ; Small Hand Bell
iBase     =         0.7577000           ; 1312
iQ        =         0.7992690           ; 2500
          elseif i(gksound)==20 then    ; User
iBase     =         0.7577000           ; User value
iQ        =         0.7992690           ; User value
          endif

gialgfn   init      girtos1+i(gksound)  ; MODAL ALGORITHM FUNCTION TABLE NUMBER
gimodes   =         ftlen(gialgfn)      ; FIND THE NUMBER OF MODES IN CURRENT INSTRUMENT FROM FUNCTION TABLE

          event_i   "i", 11, 0, 0.01, iBase, iQ, gimodes
          endif
          endin

          instr     11                  ; outvalue_i

          turnoff
          endin

          instr     12                  ; INIT
; Init of Modal Ratios

; Init of Q sliders

; Init of Amp  Ratios

          endin

          instr     99                  ; WRITE VALUES TO TABLES
; DEFINE MACRO CONTAINING CODE FOR WRITING GUI VARIABLES INTO TABLE

          tablew    gkQ1, 1-1, giQs
          tablew    gkAmp1, 1-1, giAmps
          tablew    gkrto1, 1-1, girtos21
          tablew    gkQ2, 2-1, giQs
          tablew    gkAmp2, 2-1, giAmps
          tablew    gkrto2, 2-1, girtos21
          tablew    gkQ3, 3-1, giQs
          tablew    gkAmp3, 3-1, giAmps
          tablew    gkrto3, 3-1, girtos21
          tablew    gkQ4, 4-1, giQs
          tablew    gkAmp4, 4-1, giAmps
          tablew    gkrto4, 4-1, girtos21
          tablew    gkQ5, 5-1, giQs
          tablew    gkAmp5, 5-1, giAmps
          tablew    gkrto5, 5-1, girtos21
          tablew    gkQ6, 6-1, giQs
          tablew    gkAmp6, 6-1, giAmps
          tablew    gkrto6, 6-1, girtos21
          tablew    gkQ7, 7-1, giQs
          tablew    gkAmp7, 7-1, giAmps
          tablew    gkrto7, 7-1, girtos21
          tablew    gkQ8, 8-1, giQs
          tablew    gkAmp8, 8-1, giAmps
          tablew    gkrto8, 8-1, girtos21
          tablew    gkQ9, 9-1, giQs
          tablew    gkAmp9, 9-1, giAmps
          tablew    gkrto9, 9-1, girtos21
          tablew    gkQ10, 10-1, giQs
          tablew    gkAmp10, 10-1, giAmps
          tablew    gkrto10, 10-1, girtos21
          tablew    gkQ11, 11-1, giQs
          tablew    gkAmp11, 11-1, giAmps
          tablew    gkrto11, 11-1, girtos21
          tablew    gkQ12, 12-1, giQs
          tablew    gkAmp12, 12-1, giAmps
          tablew    gkrto12, 12-1, girtos21
          tablew    gkQ13, 13-1, giQs
          tablew    gkAmp13, 13-1, giAmps
          tablew    gkrto13, 13-1, girtos21
          tablew    gkQ14, 14-1, giQs
          tablew    gkAmp14, 14-1, giAmps
          tablew    gkrto14, 14-1, girtos21
          tablew    gkQ15, 15-1, giQs
          tablew    gkAmp15, 15-1, giAmps
          tablew    gkrto15, 15-1, girtos21
          tablew    gkQ16, 16-1, giQs
          tablew    gkAmp16, 16-1, giAmps
          tablew    gkrto16, 16-1, girtos21
          tablew    gkQ17, 17-1, giQs
          tablew    gkAmp17, 17-1, giAmps
          tablew    gkrto17, 17-1, girtos21
          tablew    gkQ18, 18-1, giQs
          tablew    gkAmp18, 18-1, giAmps
          tablew    gkrto18, 18-1, girtos21
          tablew    gkQ19, 19-1, giQs
          tablew    gkAmp19, 19-1, giAmps
          tablew    gkrto19, 19-1, girtos21
          tablew    gkQ20, 20-1, giQs
          tablew    gkAmp20, 20-1, giAmps
          tablew    gkrto20, 20-1, girtos21
          tablew    gkQ21, 21-1, giQs
          tablew    gkAmp21, 21-1, giAmps
          tablew    gkrto21, 21-1, girtos21
          tablew    gkQ22, 22-1, giQs
          tablew    gkAmp22, 22-1, giAmps
          tablew    gkrto22, 22-1, girtos21
          tablew    gkQ23, 23-1, giQs
          tablew    gkAmp23, 23-1, giAmps
          tablew    gkrto23, 23-1, girtos21
          tablew    gkQ24, 24-1, giQs
          tablew    gkAmp24, 24-1, giAmps
          tablew    gkrto24, 24-1, girtos21
          endin

          instr     1                   ; MIDI ACTIVATED INSTRUMENT
kamp      init      1                   ; CONSTANT STRIKE AMPLITUDE
apulse    mpulse    kamp, 0             ; STRIKE IMPULSE
icfoct    =         8+p5*(13-(8))/127   ; SET CUTOFF FREQUENCY FOR FILTERING STRIKE IMPULSE ACCORDING TO KEY VELOCITY
apulse    butlp     apulse, cpsoct(icfoct) ; FILTER STRIKE IMPULSE

ibase     =         cpsmidinn(p4)       ; BASE FREQUENCY FOR MODE RESONATORS DERIVED FROM MIDI NOTE NUMBER
icount    init      1                   ; INITIALIZE COUNTER USED INB COUNTING OUT THE REQUIRED NUMBER OF MODES
          modemodulei apulse, ibase, icount, gialgfn, gimodes ; CALL modemodule USER DEFINED OPCODE
aout      zar       0                   ; READ FROM ACCUMULATED ZAK CHANNEL
idur      init      (i(gkQ)/ibase)*2    ; ESTIMATE NOTE DURATION
          xtratim   idur                ; EXTEND NOTE BEYOND MIDI NOTE OFF
aout      =         (aout*gkOutGain) / gimodes

          if gkDopOn=1 then             ; IF 'Doppler' SWITCH IS 'ON'...
a1, a2    dopplerUDO aout, gkDopRate, gkDopDep, gkPanDep ; CALL 'dopplerUDO' UDO
          outs      a1*3.3, a2*3.3      ; SEND AUDIO TO OUTPUTS
          zawm      a1*gkRvbSnd, 1      ; SEND SOME OF THE AUDIO TO THE REVERB VIA ZAK PATCHING (LEFT CHANNEL)
          zawm      a2*gkRvbSnd, 2      ; SEND SOME OF THE AUDIO TO THE REVERB VIA ZAK PATCHING (RIGHT CHANNEL)
          else                          ; OTHERWISE...
          outs      aout*3.3, aout*3.3  ; SEND AUDIO TO OUTPUTS
          zawm      aout*gkRvbSnd, 1    ; SEND SOME OF THE AUDIO TO THE REVERB VIA ZAK PATCHING (LEFT CHANNEL)
          zawm      aout*gkRvbSnd, 2    ; SEND SOME OF THE AUDIO TO THE REVERB VIA ZAK PATCHING (RIGHT CHANNEL)
          endif                         ; END OF CONDITIONAL BRANCH
          zacl      0, 0
          endin

          instr     2                   ; GUI MODE RESONATORS INSTRUMENT (CALLS A UDO MULTIPLE TIMES ACCORDING TO THE NUMBER OF MODES IN THE SELECTED MODE ALGORITHM)
kporttime linseg    0, 0.01, 0.01       ; CREATE A RAMPING UP ENVELOPE
          if gkinput==0 then
; GENERATE AN IMPULSE SIGNAL
kintvl    random    0.05, 0.3           ; RANDOMIZED INTERVAL BETWEEN STRIKES
kamp      init      1                   ; CONSTANT STRIKE AMPLITUDE
apulse    mpulse    kamp, kintvl*(1/gkdensity) ; STRIKE IMPULSE
kcfoct    randomi   4, 12, 5            ; RANDOMIZE CUTOFF FREQUENCY FOR FILTERING STRIKE IMPULSE
apulse    butlp     apulse, cpsoct(kcfoct) ; FILTER STRIKE IMPULSE
          else
apulse    pinkish   0.1                 ; A PINK NOISE SIGNAL
kPinkLP   portk     gkPinkLP, kporttime ; SMOOTH GUI SLIDER VARIABLE
kPinkHP   portk     gkPinkHP, kporttime ; SMOOTH GUI SLIDER VARIABLE
apulse    butlp     apulse, kPinkLP     ; APPLY FILTER TO PINK NOISE SIGNAL
apulse    buthp     apulse, kPinkHP     ; APPLY FILTER TO PINK NOISE SIGNAL
          endif

kbase     portk     gkbase, kporttime   ; APPLY PORTAMENTO SMOOTHING TO GUI SLIDER VARIABLE

ktrig     changed   gksound             ; IF SOUND CHOICE CHANGES GENERATE A MOMENTARY '1' (BANG)
          if ktrig=1 then               ; IF A TRIGGER HAS BEEN GENERATED...
          reinit    RESTART             ; BEGIN A REINITIALIZATION PASS FROM LABEL RESTART
          endif                         ; END OF CONDITIONAL BRANCHING
RESTART:                                ; LABEL 'RESTART'
icount    init      1                   ; INITIALIZE COUNTER USED INB COUNTING OUT THE REQUIRED NUMBER OF MODES
          modemodule apulse, kbase, icount, gialgfn, gimodes ; CALL modemodule USER DEFINED OPCODE
aout      zar       0                   ; READ FROM ACCUMULATED ZAK CHANNEL
aout      =         (aout * gkOutGain) / gimodes ; RESCALE AMPLITUDE OF AUDIO SIGNAL ACCORDING TO NUMBER OF MODES PRESENT AND RESCALE ALSO ACCORDING TO 'Output Gain' SLIDER
          rireturn                      ; RETURN FROM REINITIALIZATION PASS
          if gkDopOn=1 then             ; IF 'Doppler' SWITCH IS 'ON'...
a1, a2    dopplerUDO aout, gkDopRate, gkDopDep, gkPanDep ; CALL 'dopplerUDO' UDO
          outs      a1*3.3, a2*3.3      ; SEND AUDIO TO OUTPUTS
          zawm      a1 * gkRvbSnd, 1    ; SEND SOME OF THE AUDIO TO THE REVERB VIA ZAK PATCHING (LEFT CHANNEL)
          zawm      a2 * gkRvbSnd, 2    ; SEND SOME OF THE AUDIO TO THE REVERB VIA ZAK PATCHING (RIGHT CHANNEL)
          else                          ; OTHERWISE...
          outs      aout*3.3, aout*3.3  ; SEND AUDIO TO OUTPUTS
          zawm      aout * gkRvbSnd, 1  ; SEND SOME OF THE AUDIO TO THE REVERB VIA ZAK PATCHING (LEFT CHANNEL)
          zawm      aout * gkRvbSnd, 2  ; SEND SOME OF THE AUDIO TO THE REVERB VIA ZAK PATCHING (RIGHT CHANNEL)
          endif                         ; END OF CONDITIONAL BRANCH
          zacl      0, 0                ; CLEAR ZAK AUDIO CHANNELS FROM 0 - 0
          endin

          instr     1000                ; REVERB
ainL      zar       1                   ; READ IN AUDIO FROM ZAK CHANNELS
ainR      zar       2                   ; READ IN AUDIO FROM ZAK CHANNELS
          denorm    ainL, ainR          ; ...DENORMALIZE BOTH CHANNELS OF AUDIO SIGNAL
arvbL, arvbR reverbsr  ainL, ainR, gkRvbSze, 10000 ; CREATE REVERBERATED SIGNAL (USING UDO DEFINED ABOVE)
          outs      arvbL*3.3, arvbR*3.3 ; SEND AUDIO TO OUTPUTS
          zacl      1, 2                ; CLEAR ZAK AUDIO CHANNELS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 14  ; GUI
i 12 0.0 0.01  ; INIT

i 99   0.0 14  ; UPDATE FUNCTION TABLES FOR INDIVIDUAL Q CONTROL AND AMPLITUDE CONTROL
i 1000 0.0 14  ; REVERB
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 2 0 12
</CsScore>
</CsoundSynthesizer>
