<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-strobe.csd: A Stroboscope for Sound
; Iain McCurdy. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

          instr     1
kPhsRate  init      15.777             ; PhsRate
kSHrate   init      6                  ; SHrate
kSHTrig   metro     kSHrate            ; train of triggers
aphs      phasor    kPhsRate           ; a phase vector moving from 0 - 1
aoct      samphold  aphs + 7, kSHTrig  ; repeatedly sample and hold phasor
asig      poscil    0.2, cpsoct(aoct)  ; sonify samp&hold signal
          outs      asig*4.2, asig*4.2
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
