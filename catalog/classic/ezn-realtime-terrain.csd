<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-realtime-terrain.csd: Wave Terrain for a Keyboard
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Real Time Midi Controlled Csound
; by Hans Mikelson  March 1999
; Tested with Maldonado's Csound on a 300 MHz Pentium
; I use the following one line batch file csm.bat:
; csound -+K2 -+q -b128 -+p4 -+O %1.orc %1.sco
; Called as follows for rterrain.orc & rterrain.sco:
; csm anmod

; Terrain instrument
          instr     1

ivel      =         p5                          ; Velocity
iamp      tablei    ivel, 3                     ; Convert to amplitude
ifqc1     =         cpsmidinn(p4)               ; Get the note in cps
ifqc      =         ifqc1*.25                   ; Lower it 2 octaves
ipetl     init      1.30                        ; Number of petals on
ipetr     init      1.32                        ; the rose curve

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .05, .05, .05         ; Declick envelope

; Low pass filter frequency
kfce      mxadsr    .02, .1, .5, .2             ; Accent envelope
kfco      =         (.2+kfce)*ivel*.05          ; Add an offset and scale

arosl     oscil     kfco, ipetl*ifqc, 1         ; Rose Curve
axl       oscil     arosl, ifqc, 1              ; Convert from polar to
ayl       oscil     arosl, ifqc, 1, .25         ; rectangular coordinates

azl       =         sin(sqrt(axl*axl+ayl*ayl))  ; Compute a bumpy 3D surface
aoutl     =         azl*azl-.5                  ; Remove some DC offset

arosr     oscil     kfco, ipetr*ifqc, 1         ; Rose Curve
axr       oscil     arosr, ifqc, 1              ; Convert from polar to
ayr       oscil     arosr, ifqc, 1, .25         ; rectangular coordinates

azr       =         sin(sqrt(axr*axr+ayr*ayr))  ; Compute a bumpy 3D surface
aoutr     =         azr*azr-.5                  ; Remove some DC offset

          outs      (aoutl*kamp)/66873, (aoutr*kamp)/66873 ; Output

          endin
</CsInstruments>
<CsScore>
; Real Time Midi Controlled Csound
; Tested with Maldonado's Csound

f 1 0 65536 10 1  ; Sine
f 2 0 128 -5 100 128 5000  ; Fco
f 3 0 128 -7 10000 128 30000  ; Amp
f 19 0 1024 19 .5 .5 270 .5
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
