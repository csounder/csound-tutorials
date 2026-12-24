<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-syncloop.csd: Syncgrain with a Loop
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iolaps    =         2
igrsize   =         0.01
ifreq     =         iolaps/igrsize
ips       =         1/iolaps

istr      =         p4  ; timescale
ipitch    =         1   ; pitchscale

asig      syncloop  1, ifreq, ipitch, igrsize, ips*istr, .3, .75, 1, 2, iolaps
          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "beats.wav" 0 0 0
f 2 0 8192 20 2 1

i 1 0 6 .5
i 1 7 6 .15
e
</CsScore>
</CsoundSynthesizer>
