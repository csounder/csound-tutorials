<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-repeats-that-climb.csd: Every Repeat a Little Higher
; Michael Johnson. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gadel1    init      0
gadel2    init      0

          instr     10

gkfeedback init      0.7                ; Feedback, 0 to 0.95
gklength  init      350                 ; Delay in ms, 50 to 2000

gkdel     portk     gklength*.001, .05
gkfiltcf  init      4000                ; Cutoff, 500 to 12000
gkpitchoff init      0.03               ; Pitch of each repeat, -0.5 to 0.5
gkmodatten init      0.01               ; Wobble, 0 to 0.1
gkmodfreq init      2                   ; Speed of the wobble, 0.1 to 10
gkstereo  init      10                  ; Width, 0 to 50
gkwidth   =         gkstereo*.001
gkmix     init      0.6                 ; Mix, 0 to 1

          endin

          instr     1                   ; inputs

aL        diskin2   "fox.wav", 1, 0, 0  ; the sound that goes in
aR        =         aL

gadel1    =         gadel1+aL
gadel2    =         gadel2+aR

          outs      (aL*(1-gkmix))*.85, (aR*(1-gkmix))*.85

          endin

          instr     2

kfbL      =         gkfeedback
adel1     delayr    10
adt1      deltap    gkdel+gkwidth
fsig1     pvsanal   adt1, 1024, 128, 1024, 0
kmod1     lfo       gkmodatten, gkmodfreq
adt1      pvsadsyn  fsig1, 128, 1.0+kmod1+gkpitchoff
adt1      lpf18     adt1, gkfiltcf, .15, .05
adt1      butterhp  adt1, 120
adelayL   =         gadel1 + (adt1*.9)*kfbL

          delayw    adelayL

          clear     gadel1

kfbR      =         gkfeedback
adel2     delayr    10
adt2      deltap    gkdel-gkwidth
fsig2     pvsanal   adt2, 1024, 128, 1024, 0
kmod2     lfo       gkmodatten, gkmodfreq
adt2      pvsadsyn  fsig2, 128, 1.0+kmod2+gkpitchoff
adt2      lpf18     adt2, gkfiltcf, .15, .05
adt2      butterhp  adt2, 120
adelayR   =         gadel2 + (adt2*.9)*kfbR

          delayw    adelayR

          outs      (adelayL*gkmix)*.85, (adelayR*gkmix)*.85

          clear     gadel2

          endin
</CsInstruments>
<CsScore>
i 10 0 16
i 1  0 16
i 2  0 16
e
</CsScore>
</CsoundSynthesizer>
