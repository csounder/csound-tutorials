<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-vocoder-recursive.csd: Vocoder in Twenty-Four Copies
; Victor Lazzarini. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Vocoder, a, aakkkpp
as1, as2, kmin0, kmax0, kq, ibnd, icnt xin
kmin      =         kmin0
kmax      =         kmax0
          if kmax < kmin then
ktmp      =         kmin
kmin      =         kmax
kmax      =         ktmp
          endif
          if kmin == 0 then
kmin      =         1
          endif
          if (icnt >= ibnd) goto bank
abnd      Vocoder   as1, as2, kmin, kmax, kq, ibnd, icnt+1
bank:
kfreq     =         kmin*(kmax/kmin)^((icnt-1)/(ibnd-1))
kbw       =         kfreq/kq
an        butterbp  as2, kfreq, kbw
an        butterbp  an, kfreq, kbw
as        butterbp  as1, kfreq, kbw
as        butterbp  as, kfreq, kbw
ao        balance   as, an
amix      =         ao + abnd
          xout      amix
          endop

          instr     1
kLow      init      150                 ; Lowest band, 50 to 500
kHigh     init      7000                ; Highest band, 2000 to 12000
kQ        init      12                  ; Sharpness, 2 to 40
kPitch    init      98                  ; Pitch of the synthesizer, 50 to 440
ain       diskin2   "fox.wav", 1, 0, 1  ; the live input
acar      vco2      .3, kPitch
acar2     vco2      .3, kPitch*1.5
aout      Vocoder   acar+acar2, ain, kLow, kHigh, kQ, 24
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
