<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-carty-late.csd: Reverb from the Ear
; Brian Carty. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gasrc     init      0   ; global

          instr     1   ; a plucked string, distorted and filtered

iamp      =         .46
icps      =         cpspch(p4)

a1        pluck     iamp, icps, icps, 0, 1
adist     distort1  a1, 10, .5, 0, 0
afilt     moogladder adist, 8000, .5
aout      linen     afilt, 0, p3, .01

gasrc     =         gasrc + aout

          endin

          instr     10  ; uses output from instr1 as source

; non-natural later reverb
irt60low  =         80
irt60high =         75

arevl, arevr, idel hrtfreverb gasrc, irt60low, irt60high, "hrtf-44100-left.dat", "hrtf-44100-right.dat"

          outs      (arevl*.5)*.72, (arevr*.5)*.72

gasrc     =         0

          endin
</CsInstruments>
<CsScore>
; Play Instrument 1: a simple arpeggio
i 1 0 .2  8.00
i 1 + .2  8.04
i 1 + .2  8.07
i 1 + .2  8.11
i 1 + .2  9.02
i 1 + 1.5 8.11
i 1 + 1.5 8.07
i 1 + 1.5 8.04
i 1 + 1.5 8.00
i 1 + 1.5 7.09
i 1 + 4   8.00

; Play Instrument 10 for 13 seconds.
i 10 0 45
</CsScore>
</CsoundSynthesizer>
