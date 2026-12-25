<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-tekno-drum.csd: Techno Bass Drum
; René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
p3        =         0.3
i_len     =         0.3
i_frq_start =         200
i_frq_end =         20

i_pow_amp =         5
i_pow_frq =         0.4

i_pow_sig =         0.7

kphase    phasor    1/i_len

kamp      pow       kphase, i_pow_amp
kamp      =         1 - kamp

kfrq      pow       kphase, i_pow_frq
kfrq      =         (i_frq_start - i_frq_end) * (1-kfrq)+i_frq_end

ksig      oscili    kamp, kfrq, 1

          if ksig < 0 goto neg

ksig      pow       ksig, i_pow_sig

          goto out
neg:

ksig      pow       -ksig, i_pow_sig
ksig      =         -ksig

out:
asig      upsamp    ksig
          outall    asig * .85
          endin
</CsInstruments>
<CsScore>
f 1 0 4097 10 1

t0 150

i 1 0 1
i 1 1 1
i 1 2 1
i 1 3 1
i 1 4 1
i 1 5 1
i 1 6 1
</CsScore>
</CsoundSynthesizer>
