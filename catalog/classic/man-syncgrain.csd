<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-syncgrain.csd: Syncgrain
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iolaps    =         2
igrsize   =         0.04
ifreq     =         iolaps/igrsize
ips       =         1/iolaps

istr      =         .3  ; timescale
ipitch    =         p4  ; pitchscale

asig      syncgrain 1, ifreq, ipitch, igrsize, ips*istr, 1, 2, iolaps
          outs      asig*.85, asig*.85

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "fox.wav" 0 0 0  ; deferred table
f 2 0 8192 20 2 1

i 1 0 5 1
i 1 + 5 4
i 1 + 5 .8
e
</CsScore>
</CsoundSynthesizer>
