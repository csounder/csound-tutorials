<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-declick.csd: Declick
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    declick, a, a

ain       xin

aenv      linseg    0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0

          xout      ain * aenv  ; apply envelope and write output

          endop

          instr     1
asig      diskin    "sp_hellorcb.aif", 1
adeclick  declick   asig
          outall    adeclick*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
