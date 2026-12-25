<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-softsync.csd: Two Partikkels in Soft Sync
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.9.6_partikkel-softsync

garev1    init      0
garev2    init      0

giwave1   ftgen     0, 0, 8193, 9, 1, 1, 0, 1.02, .28, 0, .98, .14, 0, 4, .22, 0, 7, .39, 0 ; bell
giwave2   ftgen     0, 0, 1024, 10, 1, 0, .5, 0, 0, 0, 0, .1, 0, .1, 0, .1, 0, .1, 0, .1, 0, .05, 0, .05, 0, .05, 0, \
                      .05, 0, 0, 0, 0, 0, .1, 0, .1, 0, 0, 0, .1, 0, .1, 0, 0, 0, 0, 0, .1, 0, .1
giwave3   ftgen     0, 0, 65537, 10, 1
giwave4   ftgen     0, 0, 65537, 10, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1

giCosine  ftgen     0, 0, 8193, 9, 1, 1, 90
giSigmoRise ftgen     0, 0, 8193, 19, 0.5, 1, 270, 1 ; rising sigmoid
giSigmoFall ftgen     0, 0, 8193, 19, 0.5, 1, 90, 1 ; falling sigmoid

          opcode    partikkel_softsync, aa, ikkkiiiiiiiii

iamp, kgrainrate, kgrainsize, kgrainFreq, iosc2Dev, iMaxSync, iwave1, iwave2, iwave3, iwave4, iattack, idecay, iCosine xin ; read input parameters

kgrainfreq =         kgrainrate              ; grains per second
kdistribution =         0                    ; periodic grain distribution
idisttab  =         -1                       ; (default) flat distribution used
; for grain distribution
async     =         0                        ; no sync input
kenv2amt  =         0                        ; no secondary enveloping
ienv2tab  =         -1                       ; default secondary envelope (flat)
ienv_attack =         iattack                ; default attack envelope (flat)
ienv_decay =         idecay                  ; default decay envelope (flat)
ksustain_amount =         .6                 ; time (in fraction of grain dur) at
; sustain level for each grain
ka_d_ratio =         0.1                     ; balance between attack and decay time
kduration =         kgrainsize               ; set grain duration in ms
; kamp  = p4          ; amp
igainmasks =         -1                      ; (default) no gain masking
kwavfreq  =         kgrainFreq               ; fundamental frequency of source waveform
ksweepshape =         0                      ; shape of frequency sweep (0=no sweep)
iwavfreqstarttab =         -1                ; default frequency sweep start
; (value in table = 1, which give
; no frequency modification)
iwavfreqendtab =         -1                  ; default frequency sweep end
; (value in table = 1, which give
; no frequency modification)
awavfm    =         0                        ; FM input
ifmamptab =         -1                       ; default FM scaling (=1)
kfmenv    =         -1                       ; default FM envelope (flat)
icosine   =         iCosine                  ; cosine ftable
kTrainCps =         kgrainfreq               ; set trainlet cps equal to grain
; rate for single-cycle trainlet in
; each grain
knumpartials =         1                     ; number of partials in trainlet
kchroma   =         1                        ; balance of partials in trainlet

ichannelmasks =         -1                   ; (default) no channel masking,
; all grains to output 1
krandommask =         0                      ; no random grain masking
kwaveform1 =         iwave1                  ; source waveforms
kwaveform2 =         iwave2                  ;
kwaveform3 =         iwave3                  ;
kwaveform4 =         iwave4                  ;
iwaveamptab =         -1                     ; mix of 4 source waveforms and
; trainlets (set to default)
asamplepos1 =         1                      ; phase offset for reading source waveform
asamplepos2 =         1                      ;
asamplepos3 =         1                      ;
asamplepos4 =         1                      ;
kwavekey1 =         1                        ; original key for source waveform
kwavekey2 =         1                        ;
kwavekey3 =         1                        ;
kwavekey4 =         1                        ;
imax_grains =         100                    ; max grains per k period
iopcode_id =         1                       ; id of opcode, linking partikkel
; to partikkelsync

a1        partikkel kgrainfreq, kdistribution, idisttab, async, kenv2amt, ienv2tab, ienv_attack, ienv_decay, \
                      ksustain_amount, ka_d_ratio, kduration, iamp, igainmasks, kwavfreq, ksweepshape, \
                      iwavfreqstarttab, iwavfreqendtab, awavfm, ifmamptab, kfmenv, icosine, kTrainCps, knumpartials, \
                      kchroma, ichannelmasks, krandommask, kwaveform1, kwaveform2, kwaveform3, kwaveform4, \
                      iwaveamptab, asamplepos1, asamplepos2, asamplepos3, asamplepos4, kwavekey1, kwavekey2, \
                      kwavekey3, kwavekey4, imax_grains, iopcode_id

async1    partikkelsync iopcode_id           ; clock pulse output of the
; partikkel instance above
ksyncGravity line      0, p3, iMaxSync       ; strength of synchronization
aphase2   init      0
asyncPolarity limit     (int(aphase2*2)*2)-1, -1, 1
; use the phase of partikkelsync instance 2 to find sync
; polarity for partikkel instance 2.
; If the phase of instance 2 is less than 0.5, we want to
; nudge it down when synchronizing,
; and if the phase is > 0.5 we want to nudge it upwards.
async1    =         async1*ksyncGravity*asyncPolarity ; prepare sync signal
; with polarity and strength

kgrainfreq2 =         kgrainrate * iosc2Dev  ; grains per second for second partikkel instance
iopcode_id2 =         2

a2        partikkel kgrainfreq2, kdistribution, idisttab, async1, kenv2amt, ienv2tab, ienv_attack, ienv_decay, \
                      ksustain_amount, ka_d_ratio, kduration, iamp, igainmasks, kwavfreq, ksweepshape, \
                      iwavfreqstarttab, iwavfreqendtab, awavfm, ifmamptab, kfmenv, icosine, kTrainCps, knumpartials, \
                      kchroma, ichannelmasks, krandommask, kwaveform1, kwaveform2, kwaveform3, kwaveform4, \
                      iwaveamptab, asamplepos1, asamplepos2, asamplepos3, asamplepos4, kwavekey1, kwavekey2, \
                      kwavekey3, kwavekey4, imax_grains, iopcode_id2

async2, aphase2 partikkelsync iopcode_id2
; clock pulse and phase
; output of the partikkel instance above,
; we will only use the phase

; outs a1,a2

          xout      a1, a2                   ; write output

          endop

          instr     1
; numeri controller midi
; 1 = rate
; 2 = size
; 3 = sincronizzazione due istanze partikkel
; 4 = deviazione rate seconda istanza partikkel
; 5 = cutoff filtro
; 6 = resonance filtro
; 7 = ilevel reverb
iamp      =         .6*p5/127
igrainFreq =         cpsmidinn(p4)
kgrainrate init      0.1                     ; controller 1, .1 to 50
kgrainsize init      25.05                   ; controller 2, .1 to 50
iosc2Dev  =         2.55                     ; controller 3, .1 to 5
iMaxSync  =         2.55                     ; controller 4, .1 to 5
iwave1    =         giwave1
iwave2    =         giwave2
iwave3    =         giwave3
iwave4    =         giwave4
iattack   =         giSigmoRise
idecay    =         giSigmoFall
iCosine   =         giCosine

a1, a2    partikkel_softsync iamp, kgrainrate, kgrainsize, igrainFreq, iosc2Dev, iMaxSync, iwave1, iwave2, iwave3, iwave4, iattack, idecay, iCosine

kfiltfreq init      10050                    ; controller 5, 100 to 20000
kfiltreso init      0.5                      ; controller 6, .1 to .9

afiltL    moogvcf2  a1, kfiltfreq, kfiltreso
afiltR    moogvcf2  a2, kfiltfreq, kfiltreso

aenv      linsegr   0, .1, 1, .3, .5, .2, 0

          outs      afiltL*aenv, afiltR*aenv

garev1    =         afiltL+garev1
garev2    =         afiltR+garev2

          endin

          instr     2
klevel    init      0.72                     ; controller 7, 0 to .9
a1, a2    reverbsc  garev1, garev2, klevel, 12000, sr, 0.5, 1

          outs      a1, a2

garev1    =         0
garev2    =         0
          endin
</CsInstruments>
<CsScore>
i 2 0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
