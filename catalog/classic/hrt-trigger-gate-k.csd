<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-trigger-gate-k.csd: A Gate That Changes Its Length
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    TriggerToGatek, k, kki
ktrig, kdur, imax xin
kdlytrig  vdelayk   ktrig, kdur, imax
kgate     samphold  ktrig, ktrig + kdlytrig
          xout      kgate
          endop

          instr     1
ktrig     metro     5                       ; simple trigger
imax      =         1                       ; maximum gate duration
kdur      randomi   0.005, 0.15, 1          ; gate durations (random changing)
kgate     TriggerToGatek ktrig, kdur, imax  ; call UDO
agate     interp    kgate                   ; interpolate
asig      poscil    0.1*agate, 300, -1      ; pulse a sine wave
          outs      asig*8.5, asig*8.5
          endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
