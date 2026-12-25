<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-backwards-live.csd: Live Sound, Backwards
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

idur      =         5
isamps    =         round(idur*sr/ksmps)*ksmps
gifn      ftgen     0, 0, -isamps, 2, 0

          instr     1
kpos      init      0
asig      diskin2   "fox.wav", 1, 0, 1  ; the recording that goes in
          tablew    asig, a(kpos), gifn
kpos      +=        ksmps
kpos      =         kpos == ftlen(gifn) ? 0 : kpos
          endin

          instr     2
kpos      init      ftlen(gifn)
asig      table     a(kpos), gifn
kpos      -=        ksmps
kpos      =         kpos == 0 ? ftlen(gifn) : kpos
          outall    asig*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 20
i 2 0 20
e
</CsScore>
</CsoundSynthesizer>
