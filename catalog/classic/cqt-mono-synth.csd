<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-mono-synth.csd: A Mono Synth That Plays Legato
; Jim Aikin. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; A monophonic legato instrument, playable from a MIDI keyboard.
; By Jim Aikin, based on a method suggested by Victor Lazzarini.

          alwayson  "ToneGenerator"
giSaw     ftgen     0, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1

gkCheck   init      0
gkVel     init      0
gkPitch   init      260
          instr     1999     ; the end
          event_i   "e", 0, 12
          endin

          instr     1        ; activated from MIDI channel 1, tracks the pitch
gkPitch   =         cpsmidinn(p4)
gkVel     =         p5/127
gkCheck   =         1
          endin

          instr     ToneGenerator

kon       active    1        ; check whether any instances of instr 1 are active

; velocity sensing -- only accept a new velocity input if
; there's no note overlap (if kon == 1) -- scale the velocity
; to a range of 0.2 - 1.0
kvel      init      0
          if kon == 1 then
kvel      =         gkVel * 0.76 + 0.2
          endif

katt      init      1        ; Attack, 1 to 80
krel      init      47.06    ; Release, 1 to 50
; amplitude control
kampraw   init      0
          if kon != 0 then
kampraw   =         0.5 * kvel
kenvramp  =         katt     ; 50 = fast attack
          else
kampraw   =         0
kenvramp  =         krel     ; 1 = slow release
          endif
kamp      tonek     kampraw, kenvramp

kpitchglide init      16.68  ; Glide, 1 to 50
ipitchglide =         4      ; higher numbers cause faster glide
kpitch    tonek     gkPitch, kpitchglide

; oscillators
idetune   =         0.3
asig1     oscil     kamp, kpitch + idetune, giSaw
asig2     oscil     kamp, kpitch, giSaw
asig3     oscil     kamp, kpitch - idetune, giSaw
asig      =         asig1 + asig2 + asig3

; if no MIDI keys are pressed, reinit the filter envelope
          if gkCheck == 1 && kon == 0 then
          reinit    filtenv
          endif

ifiltdec1 =         1.5
ifiltdec2 =         3
filtenv:
kfilt     expseg    500, 0.01, 8000, ifiltdec1, 2000, ifiltdec2, 500, 1, 500
          rireturn

; smooth the filter envelope so a reinit won't cause it to jump
; also have the cutoff track the keyboard and velocity
kfilt     tonek     (kfilt * (0.6 + kvel * 0.5)) + kpitch, kenvramp

afilt     lpf18     asig, kfilt, 0.3, 0.1

          outs      afilt, afilt
          endin
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
