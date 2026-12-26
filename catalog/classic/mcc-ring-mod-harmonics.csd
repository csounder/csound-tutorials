<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-ring-mod-harmonics.csd: Ring Modulator with More Harmonics
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)
; http://iainmccurdy.org/csound.html

gisaw     ftgen     0, 0, 4096, 7, 1, 4096, -1     ; source modulating waveform (unbandlimited sawtooth waveform) before harmonic filtering

          opcode    RingModulator, a, akkkkkii
ain, kmix, kfreq, kenv, katt, kdec, ifn, iphs xin  ; READ IN INPUT ARGUMENTS
iWet      ftgentmp  0, 0, 1024, -7, 0, 512, 1, 512, 1 ; RESCALING FUNCTION FOR WET LEVEL CONTROL
iDry      ftgentmp  0, 0, 1024, -7, 1, 512, 1, 512, 0 ; RESCALING FUNCTION FOR DRY LEVEL CONTROL
kWet      table     kmix, iWet, 1                  ; RESCALE WET LEVEL CONTROL ACCORDING TO FUNCTION TABLE iWet
kDry      table     kmix, iDry, 1                  ; RESCALE DRY LEVEL CONTROL ACCORDING TO FUNCTION TABLE iDry
aFollow   follow2   ain, katt, kdec                ; AMPLITUDE FOLLOWING kModFrq + (cpsoct(kFollow*kenv*30)) ;CREATE A LEFT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY kfreq AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY kenv
kFollow   downsamp  aFollow
kFollow   logcurve  kFollow/0dbfs, 2
kfreq     =         kfreq + (kFollow*kenv*8000)    ; CREATE A LEFT CHANNEL MODULATING FREQUENCY BASE ON THE STATIC VALUE CREATED BY kfreq AND THE AMOUNT OF DYNAMIC ENVELOPE FOLLOWING GOVERNED BY kenv
aMod      poscil    1, kfreq, ifn, iphs            ; CREATE RING MODULATING SIGNAL
aout      sum       ain*kDry, ain*aMod*kWet        ; MIX DRY AND WET SIGNALS
          xout      aout                           ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1
kporttime linseg    0, 0.001, 0.1
gkfreq    =         800                            ; Frequency, 0 to 15000
gkfreq    portk     gkfreq, kporttime
gkmix     init      1                              ; Mix, 0 to 1
gkwidth   init      0.3                            ; Width, 0 to 1
gkenv     init      0.5                            ; Envelope, 0 to 1
gkatt     init      0.01                           ; Attack, 0.001 to 2
gkdec     init      0.1                            ; Decay, 0.001 to 2
gkthresh  init      0                              ; Threshold, 0 to 1
gkmin     init      5                              ; Minimum, 0 to 13
gkmax     init      8                              ; Maximum, 0 to 13
gklevel   init      1                              ; Level, 0 to 1
gkharms   init      1                              ; Harmonics, 1 to 40
gkoffset  init      0                              ; Offset, 0 to 20

ga1       diskin2   "fox.wav", 1, 0, 1             ; the live input
ga2       =         ga1
; ga1,ga2 diskin2 "808loop.wav",1,0,1

gkinput   init      1                              ; Input

          if changed(gkinput)==1&&gkinput==1 then
          event     "i", 2, 0, -1
          endif
          endin

          instr     2
; MIDI AND GUI INTEROPERABILITY
iMIDIflag =         0                              ; IF MIDI ACTIVATED = 1, NON-MIDI = 0
          mididefault 1, iMIDIflag                 ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH '1'

          if iMIDIflag==1 then                     ; IF THIS IS A MIDI ACTIVATED NOTE...
icps      =         cpsmidinn(p4)                  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
kfreq     =         icps
          else
kfreq     =         gkfreq
          endif                                    ; END OF THIS CONDITIONAL BRANCH

          if gkinput!=1&&iMIDIflag!=1 then
          turnoff
          endif

          if gkthresh>0 then
a1, a2    init      0
krms      rms       a1+a2
kRTrig    init      1
kfreq     trandom   kRTrig, gkmin, gkmax
kfreq     =         cpsoct(kfreq)
          if changed(kfreq)==1 then
          chnset    kfreq, "freq"
          endif
kRTrig    trigger   krms, gkthresh, 0
          endif

          if metro(8)==1 then
          if changed(gkharms,gkoffset,gkwidth)==1 then
          reinit    UPDATE
          endif
UPDATE:
          endif
ifn       ftgen     1, 0, 4096, 30, gisaw, 1+i(gkoffset), i(gkharms)+i(gkoffset) ; generate a waveform based on chosen source waveform with user-set modifications
; ifn ftgen 1, 0, 4096, 10, 1
a1        RingModulator ga1, gkmix, kfreq, gkenv, gkatt, gkdec, ifn, i(gkwidth)
a2        RingModulator ga2, gkmix, kfreq, gkenv, gkatt, gkdec, ifn, 0
          rireturn
a1        =         a1 * gklevel
a2        =         a2 * gklevel
          outs      a1, a2
          endin
</CsInstruments>
<CsScore>
i 1 0 36
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
