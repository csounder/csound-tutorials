<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-bp-arpeggio.csd: Bohlen-Pierce: Harmonic Arpeggio
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

          turnon    20

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

; Initialize MIDI controllers
          instr     1999  ; the end
          event_i   "e", 0, 11
          endin

          instr     1

kvol      init      0.5   ; controller 73, 0 to 1
kvol      port      kvol, .01

kpan      init      0.5   ; controller 75, 0 to 1
kpan      port      kpan, .01

kvrb      init      0.5   ; controller 79, 0 to 1

inote     cpstuni   p4, gipierce
iveloc    =         1*p5/127

kgate     madsr     .02, .2, .9, .2

i1        =         1*.03
i2        =         2*.03
i3        =         3*.03
i4        =         4*.03
a1        oscili    1, inote, 1
a2        oscili    1, inote+i1, 1
a3        oscili    1, inote+i2, 1
a4        oscili    1, inote+i3, 1
a5        oscili    1, inote+i4, 1
a6        oscili    1, inote-i1, 1
a7        oscili    1, inote-i2, 1
a8        oscili    1, inote-i3, 1
a9        oscili    1, inote-i4, 1
amix      =         (a1+a2+a3+a4+a5+a6+a7+a8+a9)/9
asig      =         amix * kvol * iveloc * kgate

aL, aR    pan2      asig, kpan

          outs      aL*71, aR*71

aLverb    =         aL * kvrb
aRverb    =         aR * kvrb
          vincr     ga1, aLverb
          vincr     ga2, aRverb
          endin

          instr     20
          denorm    ga1, ga2
aL, aR    reverbsc  ga1, ga2, 0.850, 12000, sr, 0.5, 1
          outs      aL*71, aR*71
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
; RISSET'S ARPEGGIO SCORE
f 1 0 1024 10 1 0 0 0 .7 .7 .7 .7 .7 .7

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
</CsScore>
</CsoundSynthesizer>
