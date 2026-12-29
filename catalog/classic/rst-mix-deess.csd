<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-deess.csd: De-Esser
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; De-Esser
; made for this library by Dr.B & Dr.C, December 2026
; An s is a short burst of noise near 7,000 Hz, and a compressor makes it even worse.
; This one compares the high band with everything below it, so a soft s is found as well as a loud one.

          opcode    Level, k, aakk        ; how loud is it, in decibels? attack and release in milliseconds
a1, a2, katt, krel xin
kpeak     max_k     max(abs(a1), abs(a2)), 1, 1
kenv      init      0
ktime     =         (kpeak > kenv ? katt : krel)
kenv      =         kpeak + (kenv - kpeak) * exp(-ksmps * 1000 / (sr * max(ktime, .1)))
          xout      dbamp(kenv + .000001)
          endop

          opcode    Split, aa, ak         ; one sound becomes two bands. Added together, they are flat again
ain, kfreq xin
alow      butterlp  ain, kfreq
alow      butterlp  alow, kfreq
ahigh     butterhp  ain, kfreq
ahigh     butterhp  ahigh, kfreq
          xout      alow, ahigh
          endop

          instr     1
kdepth    init      12                    ; Take away, up to, in decibels, 0 to 30
kfreq     init      5000                  ; The s begins at, 2500 to 10000
ksens     init      -6                    ; Highs may be this loud against the rest, -30 to 12
katt      init      1                     ; Times: Attack, .2 to 20
krel      init      50                    ; Times: Release, 10 to 300
konly     init      0                     ; Hear only what it takes away, 0 to 1
ain       diskin2   "mix-lead.wav", 1, p2, 1
alow, ahigh Split     ain, kfreq
khigh     Level     ahigh, ahigh, katt, krel
klow      Level     alow, alow, katt, krel
kover     =         khigh - max(klow, -50) - ksens ; an s: suddenly there is more above than below
kgain     port      -limit(kover * 1.5, 0, kdepth), .001
again     =         interp(ampdb(kgain))
aout      =         alow + ahigh * again  ; only the high band is turned down
agone     =         ahigh * (1 - again)
aout      =         aout + (agone - aout) * konly
          outs      aout, aout
          endin

          instr     2                     ; the voice as it is
ain       diskin2   "mix-lead.wav", 1, p2, 1
          outs      ain, ain
          endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
