<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-hrtf-room.csd: The Fox in a Room for Two Ears
; Brian Carty. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasrc     init      0                   ; global

          instr     1
aout      diskin2   "fox.wav", 1, 0, 1  ; the live input
gasrc     =         gasrc + aout
          endin

          instr     10                  ; uses output from instr1 as source
; non-natural later reverb
irt60low  =         80
irt60high =         75
arevl, arevr, idel hrtfreverb gasrc, irt60low, irt60high, "hrtf-44100-left.dat", "hrtf-44100-right.dat"
          outs      (arevl*.5)*2.8, (arevr*.5)*2.8
gasrc     =         0
          endin
</CsInstruments>
<CsScore>
i 1  0 45
i 10 0 45
</CsScore>
</CsoundSynthesizer>
