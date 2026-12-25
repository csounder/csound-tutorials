<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-grain-train.csd: A Train of Pulses that Accelerates
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MODEL TIMOUT ORCHESTRA
; P3 = OVERALL DURATION
; P4 = AMPLITUDE FACTOR
; P5 = SOUNDIN FILE NUMBER
; P6 = SKIPTIME
; P7 = MINIMUM CPS VALUE FOR REPETITION
; P8 = MAXIMUM CPS VALUE FOR REPETITION
; P9 = FUNCTION NUMBER FOR CHANGE IN REPETITION RATE
; P10= RISE TIME  FOR INDIVIDUAL ITERATION
; P11= DECAY TIME  FOR INDIVIDUAL ITERATION
; P12= OVERALL RISE TIME (OR CRESCENDO TIME)
; P13= OVERALL DECAY TIME (OR DECRESCENDO TIME)
; P14= DEFAULT DURATION OF EACH ITERATION

          instr     1
ibase     =         p7
ichange   =         p8 - p7
kcps      oscil1i   0.0, ichange, p3, p9
kdur      =         1/(kcps+ibase)
idur      =         0
reset:
          timout    0.0, idur, contin
idur      =         i(kdur)
          reinit    reset
contin:
iduron    =         (p14  > idur ? idur : p14)
irise     =         (p10+p11 > iduron ? iduron*0.5 : p10)
idecay    =         (p10+p11 > iduron ? iduron*0.5 : p11)
ksig      envlpx    p4, irise, iduron, idecay, 2, 1, .01

          rireturn

asnd      diskin2   "fox.wav", 1, 0, 1  ; the live input
kbw       =         3200 + (6400 * ksig)
aflt      reson     asnd, 1000, kbw, 1
asig      =         aflt*ksig
aenv      envlpx    asig, p12, p3, p13, 2, 1, .01
          outall    aenv*.43
          endin
</CsInstruments>
<CsScore>
; TIMOUT ORCHESTRA
; p3 = overall duration
; p4 = amplitude factor
; p5 = soundin file number
; p6 = skiptime
; p7 = minimum cps value for repetition
; p8 = maximum cps value for repetition
; p9 = function number for change in repetition rate
;        p10= rise time  for individual iteration
;        p11= decay time  for individual iteration
; p12= overall rise time (or crescendo time)
; p13= overall decay time (or decrescendo time)
; p14= default duration of each iteration
f 1 0 513 5 .001 512 1 1 1
f 2 0 513 7 0 512 1 1 1
f 3 0 513 7 1 512 0 1 0
; instrument cards
i 1 0.00 10 2 5 0.00 4 12 2 .004 .014 1.00 .05 .023
s
i 1 0.00 10 2 5 0.00 8 24 3 .004 .008 0.5 .99 .10
</CsScore>
</CsoundSynthesizer>
