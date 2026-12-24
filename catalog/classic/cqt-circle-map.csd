<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-circle-map.csd: The Circle Map as an Oscillator
; Michael Gogins. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; C I R C L E   M A P   D E M O N S T R A T I O N
; Copyright 2012 by Michael Gogins.
; This software is licesed under the terms of the Library GNU Public License verson 3.
; With patience, quite an amazing zoo of sounds can be coaxed from this instrument.
; There are fiddly places where the spinners not the sliders must be used.
; There are gaps in the coupling parameter space where nothing happens. Be patient!
; This is tricky to get to work because it must run at ksmps=1, but the user interface will
; then tend to interrupt the audio stream. Try rendering in a separate thread and
; with a large hardware buffer size.
; Also, note that that font is Courier New 8 point with "tab size" 28.

          alwayson  "CircleMap"

; Circle map (See Essl, daFX 2006)
          instr     1999                ; the end
          setksmps  1
          event_i   "e", 0, 30
          endin

          instr     CircleMap
          setksmps  1
isine     ftgenonce 0, 0, 65536, 10, 1
itwopi    init      6.283185307179586476925286766559
aphase0   init      0
kin_frequency init      16084.7         ; frequency, 0 to 20000
kin_coupling init      0.9556           ; coupling, 0 to 4
kphase_increment =         kin_frequency / sr
aphase    =         (aphase0 + kphase_increment - (kin_coupling / itwopi) * sin(itwopi * aphase0)) % 1.0
aphase0   =         aphase
asignal   table     aphase, isine, 1
; Resonant filter.
kin_filter_frequency init      6904.76  ; filter_frequency, 0 to 12000
kin_filter_q init      0.846561         ; filter_q, 0 to 1
asignal   moogladder asignal, kin_filter_frequency, kin_filter_q, 1.00
; Reverberation.
kin_reverb_feedback init      0.814815  ; reverb_feedback, 0 to 1
aleftsignal, arightsignal reverbsc  asignal, asignal, kin_reverb_feedback, 14000
kin_reverb_wet init      0.783069       ; reverb_wet, 0 to 1
kreverb_dry =         (1.0 - kin_reverb_wet)
aleftwet  =         kin_reverb_wet * aleftsignal
arightwet =         kin_reverb_wet * arightsignal
aleftdry  =         kreverb_dry * asignal
arightdry =         kreverb_dry * asignal
; Anti-clicking.
anticlick linsegr   0.0, 0.1, 1.0, 1000, 1.0, 0.1, 0.0
kin_master_level init      1.85185      ; master_level, 0 to 4
aoutleft  =         (aleftwet  + aleftdry)  * anticlick * kin_master_level
aoutright =         (arightwet + arightdry) * anticlick * kin_master_level
kright    downsamp  aoutleft
kleft     downsamp  aoutright
; Display actual frequency and amplitude.
kout_frequency, kout_amplitude ptrack    aoutleft, 1024
          outs      aoutleft, aoutright
          chnset    kout_frequency, "kout_frequency"
          chnset    kout_amplitude, "kout_amplitude"
          chnset    kphase_increment, "kphase_increment"
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
