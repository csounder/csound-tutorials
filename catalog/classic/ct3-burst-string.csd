<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-burst-string.csd: A Burst of Noise in a Delay
; Garth Molyneux. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1
ipitch    =         cpspch(p5)
idlt      =         1/ipitch
arnd      rand      p4
apop      envlpx    arnd, .002, .005, .002, 2, 1, .01
asig      init      0
adelay    delay     (apop+asig), idlt
afilter   reson     adelay, ipitch, (ipitch*.1), 1
abal      balance   afilter, arnd
asig      envlpx    abal, .03, p3, .1, 2, .15, .01
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1
f 2 0 513 5 0.001 512 1 1 1
i 1 0 5 .317 8.00e
</CsScore>
</CsoundSynthesizer>
