<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-piano-forte-db.csd: A Fader that Feels Right
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    ampdbN, k, k

kdb       xin
kamp      =         (kdb <= 0 ? 0 : ampdbfs(90.3*(kdb-1)) )
          xout      kamp

          endop

          instr     2

kdb       linen     1, p3*.5, p3, p3*.5
kamp      ampdbN    kdb
asig      rand      kamp*0dbfs
          outall    (asig*.86)*0.359

          endin
</CsInstruments>
<CsScore>
i 2 0 10
</CsScore>
</CsoundSynthesizer>
