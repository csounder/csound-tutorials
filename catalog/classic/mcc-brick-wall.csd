<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-brick-wall.csd: Brick Wall Limiter
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2016)

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL
kthresh   =         -24                 ; Threshold, -120 to 0
ksmooth   init      0.1                 ; Smoothing, 0.01 to 1
kthresh   =         ampdbfs(kthresh)    ; convert threshold to an amplitude value
          if changed(ksmooth)==1 then   ; if Smoothing slider is moved...
          reinit    REINIT              ; ... force a reinitialisation
          endif
REINIT:                                 ; reinitialise from here
krmsL     rms       aL, 1/i(ksmooth)    ; scan both channels
krmsR     rms       aR, 1/i(ksmooth)    ; ...
          rireturn                      ; return to performance pass from reinitialisation pass (if applicable)
krms      max       krmsL, krmsR        ; but only used the highest rms

kdelay    init      0                   ; Delay s, 0 to 0.2
          if kdelay>0 then              ; if Delay value is anything above zero ...
aL        vdelay    aL, kdelay*1000, 200 ; delay audio signals before limiting
aR        vdelay    aR, kdelay*1000, 200
          endif

          if krms>kthresh then          ; if current RMS is above threshold; i.e. limiting required
kfctr     =         kthresh/krms        ; derive less than '1' factor required to attenuate audio signal to limiting value
afctr     interp    kfctr               ; smooth changes (and interpolate from k to a)
aL_L      =         aL * afctr          ; apply scaling factor
aL_R      =         aR * afctr
klimiting =         1                   ; switch value used by GUI indicator (on)
          else
aL_L      =         aL                  ; pass audio signals unchanged
aL_R      =         aR                  ; ...
klimiting =         0                   ; switch value used by GUI indicator (off)
          endif

kgain     =         0                   ; Gain, -48 to 48
kgain     =         ampdb(kgain)        ; derive gain value as an amplitude factor
aL_L      *=        kgain               ; make up gain
aL_R      *=        kgain

          if metro(16)==1 then          ; peg rate if updates of limiting indicator (to save a bit of CPU)
          chnset    klimiting, "limiting" ; send value for limiting indicator
          endif

          outs      aL_L*2.6, aL_R*2.6  ; send limited audio signals to outputs
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
