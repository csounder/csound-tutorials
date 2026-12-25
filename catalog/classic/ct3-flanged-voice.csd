<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-flanged-voice.csd: Flange a Greeting
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ip3       =         3.02362   ; controller 1, 0 to 8
ims       =         7.79528   ; controller 2, 0 to 15
kpch      init      0.645669  ; controller 3, -2 to 2

; a1       in
a1        diskin2   "hellorcb.aif", kpch, 0, 1

k1        line      .1, ip3, 16
a2        oscil     ims, k1/ip3, 2
a3        vdelay    a1, a2, ims
a4        vdelay    a3, a2, ims
a5        vdelay    a4, a2, ims

kgate     linseg    0, .001, 1, ip3 * .998, 1, .001, 0
kmgate    linsegr   0, .1, 1, 2, 0

          outall    ((a1+a3+a4+a5) * kgate * kmgate)*.52
          endin
</CsInstruments>
<CsScore>
f 2 0 1024 -8 .1 512 .9 512 .1

i 1 0 10
</CsScore>
</CsoundSynthesizer>
