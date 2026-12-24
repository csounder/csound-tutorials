<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-scan-bass.csd: A Scanned Bass
; David Akbari. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2  ; scanned synth bass

; init

iinit     =         1
irate     =         .01
ifnvel    =         6
ifnmass   =         2
ifnstif   =         3
ifncentr  =         4
ifndamp   =         5
kmass     =         1
kstif     =         .1
kcentr    =         .1
kdamp     =         -.1
ileft     =         .1
iright    =         .5
kpos      =         0
kstrn     =         0
idisp     =         1
id        =         2
a0        =         0

imkey     =         p4
ifrq      =         (440.0*exp(log(2.0)*((imkey)-69.0)/12.0))

; synth

          scanu     iinit, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, \
                      iright, kpos, kstrn, a0, idisp, id

kenv      expon     1, 1, .001
a1        scans     ampdb(76), ifrq, 7, 2

kexp      expon     (ifrq*2), 1, 220
alpf      rezzy     a1, kexp, .7

amix      =         alpf*kenv

alp2      butlp     amix, 1024
aenv      linseg    0, 0.02, 1, 1 - 0.05, 1, 0.02, 0, 0.01, 0

          outs      (alp2*aenv)/74473, (alp2*aenv)/74473

          endin
</CsInstruments>
<CsScore>
; Initial condition
f 1 0 128 7 .5 64 .6 64 .5
; Masses
f 2 0 128 -7 1 128 1
; Spring matrices
f 3 0 16384 -23 "string-128"
; Centering force
f 4 0 128 -7 0 128 1
; Damping
f 5 0 128 -7 .8 128 1
; Initial velocity
f 6 0 128 -7 1 128 1
; Trajectories
f 7 0 128 -5 .001 32 64 64 96 32

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
