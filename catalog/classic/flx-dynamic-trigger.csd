<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-dynamic-trigger.csd: Drum Hits Trigger a Synth
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iThresh   =         0.1                      ; change threshold
aSig      diskin2   "fox.wav", 1, 0, 1       ; the live input
iWait     =         1000                     ; prevent repeats wait time (in samples)
kTimer    init      1001                     ; initial timer value
kRms      rms       aSig, 20                 ; track amplitude
iSampTim  =         0.01                     ; time across which change in RMS will be measured
kRmsPrev  delayk    kRms, iSampTim           ; delayed RMS (previous)
kChange   =         kRms - kRmsPrev          ; change
          if(kTimer>iWait) then              ; if we are beyond the wait time...
kTrig     =         kChange > iThresh ? 1 : 0 ; trigger if threshold exceeded
kTimer    =         kTrig == 1 ? 0 : kTimer  ; reset timer when a trigger generated
          else                               ; otherwise (we are within the wait time buffer)
kTimer    +=        ksmps                    ; increment timer
kTrig     =         0                        ; cancel trigger
          endif
          schedkwhen kTrig, 0, 0, 2, 0, 0.1  ; trigger a note event
          endin

          instr     2
aEnv      transeg   0.2, p3, -4, 0           ; decay envelope
aSig      poscil    aEnv, 400                ; 'ping' sound indicator
          outall    aSig*4.4                 ; send audio to output
          endin
</CsInstruments>
<CsScore>
i 1 0 45
</CsScore>
</CsoundSynthesizer>
