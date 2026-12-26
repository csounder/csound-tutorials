<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-metronome.csd: A Metronome
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gistrt    ftgen     0, 0, 8, -2, 200, 200, 2500, 5000, 5000
giend     ftgen     0, 0, 8, -2, 20, 1000, 20, 20, 1000

gisine    ftgen     0, 0, 4096, 10, 1    ; sine wave (used by the audio oscillator)
gasend    init      0                    ; global variable used to send audio to the 'stereo' instrument

gibar     ftgen     0, 0, 64, -2, 1      ; bar structure basically a '1' followed by 63 zeroes, '1' indicating the first neat of a bar and zero indicating any other beat

          instr     1
kOnOff    init      1                    ; Start/stop
kdur      init      0.012                ; Duration, 0.003 to 0.1
ksubdiv   init      3                    ; Subdivision, 1 to 16
ktone1    init      2.5                  ; Tone 1, 0 to 4
ktone2    init      1.56                 ; Tone 2, 0 to 4
klevel1   init      0.4                  ; Level 1, 0 to 1
klevel2   init      0.1                  ; Level 2, 0 to 1
kstrt     tablei    ktone1, gistrt
kend      tablei    ktone1, giend
kstrt2    tablei    ktone2, gistrt
kend2     tablei    ktone2, giend

; restart metronome if subdiv changes to ensure timing accuracy
ktrig     changed   ksubdiv, kOnOff
          if ktrig==1 then
          reinit    RESTART
          endif
RESTART:

kbeat     init      0                    ; initialise beat position (0 = first beat of the bar)

          if kOnOff==1 then
gktempo   init      90                   ; Author, iain mc curdy 2013, 10 to 1000
kmetro    metro     gktempo/60           ; bar metronome

          if kmetro=1 then               ; if a beat is occuring...
ktype     table     kbeat, gibar         ; 1=bar 0=beat ; read if this is a first beat of a bar or not (1=first beat, 0=any other)
          if ktype=1 then                ; if first beat of a bar...
          event     "i", 2, 0, kdur, kstrt, kend, klevel1, 1 ; ... call metronome click as if 1st beat (p7 = 1 = flash indicator)
          else                           ; otherwise (must be aby other beat of a bar)...
          event     "i", 2, 0, kdur, kstrt2, kend2, klevel2, 0 ; ...call metronome click as if any other beat of a bar (p7 = 0 = don't flash indicator)
          endif
kbeat     wrap      kbeat+1, 0, ksubdiv  ; increment beat position but wrap around to zero if final beat of a bar has already been reacxhed
          endif
          endif
          endin

          instr     2                    ; produce metronome sound (this instrument will be called repeatedly)
iwidth    =         0                    ; Width, 0 to 2
acps      transeg   p4, p3, -7, p5       ; pitch of oscillator (a quickly decaying exponential curve) start='tone 1', end='tone 2'
aenv      transeg   1, p3, -7, 0         ; amplitude of oscillator (a quickly decaying exponential curve)
asig      oscili    p6, acps, gisine     ; audio oscillator
amod      oscili    3, 200, gisine       ; modulation signal
asig      =         asig*amod            ; ring modulate original audio signal
asig      butbp     asig*10, 100, 100    ; bandpass filter the sound to attenuate lows and highs
asig      =         asig*aenv            ; apply envelope
          outs      asig*2.7, asig*2.7   ; send audio to outputs
gasend    =         gasend+asig*iwidth   ; send a bit of the audio to the stereo-ifying instrument
          event_i   "i", 5-p7, 0, 0.08   ; flash indicator (call instrument 4 for 0.1 duration)
          endin

          instr     3                    ; 'stereo'ify the sound
aL        delay     gasend, rnd(0.01)    ; slightly delay audio by a random amount to create left channel audio
aR        delay     gasend, rnd(0.01)    ; slightly delay audio by a random amount to create right channel audio
aL        butlp     aL, cpsoct(rnd(10))  ; filter left channel (random cutoff frequency)
aR        butlp     aR, cpsoct(rnd(10))  ; filter right channel (random cutoff frequency)
          outs      aL*2.7, aR*2.7       ; send audio to outputs
gasend    =         0                    ; clear global send variable
          endin

          instr     4                    ; flash red indicator
gkrelease release                        ; krelease=0 while note is active, =1 when note ends (final k-cycle)
          chnset    1-gkrelease, "indicator" ; turn indicator on or off
          endin

          instr     5                    ; flash green indicator
gkrelease release                        ; krelease=0 while note is active, =1 when note ends (final k-cycle)
          chnset    1-gkrelease, "indicator2" ; turn indicator on or off
          endin

          instr     1000                 ; launches plant popups

klaunch   init      0

kpressed  chnget    "bigButton"
          if changed(kpressed)==1 then
Smsg      sprintfk  "show(%d), pos(1, 19)", klaunch
          chnset    Smsg, "bigPlant"
          endif

klaunch   =         1

          endin
</CsInstruments>
<CsScore>
i 1    0 36
i 3    0 36
i 1000 0 36
</CsScore>
</CsoundSynthesizer>
