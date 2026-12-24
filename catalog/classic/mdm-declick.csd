<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-declick.csd: End without a Click
; Steven Yi. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

          opcode    declick_rel, a, ii
irel, idec xin

asig      init      1

          if release() == 1 then
; replace with whatever shape you like for release segment
asig      =         linseg(1, irel - idec, 1, idec, 0)
          endif

          xout      asig
          endop

          instr     1
ifreq     =         cpsmidinn(p4)
iamp      =         ampdbfs(-12)

; slow LFO for slight drift
klfo      =         lfo(7, 0.05)

; DADSR for vibrato
kdadsr    =         linsegr:k(0, .5, 0, 1, 1, 1, 1)
kvib      =         cent(kdadsr * lfo(20, 4.7))

kfreq     =         ifreq * cent(klfo) * kvib

asig      =         vco2(.5, kfreq)
; sleight detuning
asig      +=        vco2(.25, kfreq * cent(10), 2, .4)

asig      *=        iamp

aenv      =         transegr:a(0, .05, 0, 1, 3, -4.2, 0.5, 4, -4.2, 0)

ioct      =         octcps(ifreq)

; modulated filter using base oct + env * key-tracked value
asig      =         zdf_2pole(asig, limit(cpsoct(5.5 + aenv * (2 + (ioct * .5))), 20, 18000), .5)

asig      *=        declick_rel(4, 2)

ga1       +=        asig
ga2       +=        asig
          endin

          instr     Mixer

; amount to send to reverb
iamt      =         ampdbfs(-12)

; pre-delay: 150ms
a1        =         delay(ga1 * iamt, .15)
a2        =         delay(ga2 * iamt, .15)

a1, a2    reverbsc  a1, a2, 0.88, 12000

; sum dry + wet
a1        +=        ga1
a2        +=        ga2

          outs      a1, a2
          clear     ga1, ga2
          endin

          schedule("Mixer", 0, -1)
</CsInstruments>
<CsScore>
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
