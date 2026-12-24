<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-gm.csd: Bohlen-Pierce: Any Instrument
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     2, 0, 32, -2, 13, 3, 261.625565, 61, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

gi2       sfload    "sf_GMbank.sf2"
; sfilist  gi2 ; un-comment: to print out all patches in console
; sfplist  gi2
          sfpassign 0, gi2

          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 12
          endin

          instr     1
ifreq     cpstuni   p4, gipierce
iamp      =         2*p5/127
ivel      =         p5

ipres     init      0         ; set total number of presets contained in file as maximum value
ipres     =         86        ; controller 8, 0 to 127

kvol      =         0.708661  ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063  ; controller 10, 1 to 0
kpan      port      kpan, .1

kamp      linsegr   1, 1, 1, 1, 0

a1, a2    sfplay    ivel, 1, kamp*iamp, ifreq/16, int(ipres), 0
asig      =         (a1 + a2) * kvol
asig      clip      asig, 1, 20000

aL        =         asig*sqrt(kpan)
aR        =         asig*sqrt(1-kpan)
ga1       =         ga1 + aL*.43
ga2       =         ga2 + aR*.43
          outs      aL/38551, aR/38551
          endin

          instr     20
          denorm    ga1, ga2
aLin      buthp     ga1, 111
aRin      buthp     ga2, 111
aL, aR    reverbsc  aLin, aRin, 0.850, 12000, sr, 0.5, 1
aL        clip      aL, 1, 30000
aR        clip      aR, 1, 30000
          outs      aL/38551, aR/38551
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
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
