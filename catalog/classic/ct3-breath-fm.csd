<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-breath-fm.csd: Breath in an FM Tone
; René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
ilen      =         p3
ienvamp   =         p4
ifreq     =         p5

krnd_amp  linseg    0, ilen*.6, ienvamp*2, ilen*.4, 0
krnd_frq  linen     ienvamp, 0.05*ilen, ilen, ilen*.3
anoise    randi     krnd_amp, krnd_frq
aosc      oscil     anoise, ifreq, 1
aosc2     reson     aosc, ifreq/30, 100, 2
          outs      aosc2/32768, aosc2/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 2048 10 1

t0 24

i 1 0 1 3500 500
i 1 1 1 3500 1500
i 1 2 1 3500 500
i 1 3 1 3500 1500

i 1 4 1 1700 200
i 1 5 1 1700 800
i 1 6 1 1700 200
i 1 7 1 1700 800

i 1 8  1 800 100
i 1 9  1 800 750
i 1 10 1 800 100
i 1 11 1 800 750
</CsScore>
</CsoundSynthesizer>
