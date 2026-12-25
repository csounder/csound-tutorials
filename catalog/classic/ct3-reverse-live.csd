<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-reverse-live.csd: Backward in Real Time
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gi1       ftgen     1, 0, 32768, 7, 0, 32768, 0
gi2       ftgen     2, 0, 32768, 9, 0.5, 1, 0

          opcode    SigReverse, a, akii

          setksmps  1

asig, kfd, ifn, iwin xin

kwp       init      0
awp       =         kwp

ilen      =         ftlen(ifn)                   ; size of delay
          tablew    asig, awp, ifn               ; delay writing
as1       table     -kwp, ifn, 0, 0, 1           ; reverse tap 1
as2       table     -kwp, ifn, 0, ilen/2, 1      ; reverse tap 2
kenv      table     kwp*2, iwin, 0, 0, 1         ; crossfade envelope
amix      =         as1*kenv + as2*(kenv-1)*kfd  ; mix
kwp       =         kwp + 1

          if kwp > ilen then
kwp       =         0
          endif
          xout      amix

          endop

          instr     1
; asig1, asig2  ins
asig      soundin   "808loopMono.wav"
asig2     soundin   "808loopMono.wav"
aout      SigReverse asig, 1, 1, 2
          outs      aout*.85, asig2*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
