<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-moog-keys.csd: Moog Filter on a Sawtooth
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
krez      init      0.45  ; controller 16, .8 to .1
kfco      init      2050  ; controller 17, 100 to 4000

iamp      =         .305
apulse1   buzz      1, icps, sr/2/icps, 1
asaw      integ     apulse1
ax        =         asaw-.5
ayn       moogvcf   ax, kfco, krez
          outs      ayn * iamp, ayn* iamp
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1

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
e
</CsScore>
</CsoundSynthesizer>
