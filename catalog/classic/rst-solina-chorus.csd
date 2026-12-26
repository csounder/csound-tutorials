<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-solina-chorus.csd: Solina Chorus
; Kevin Welsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gi_solina_parabola ftgen     0, 0, 65537, 19, 0.5, 1, 180, 1

; ; 3 sine wave LFOs, 120 degrees out of phase
          opcode    sol_lfo_3, aaa, kkk
kfreq, kamp, ksplit xin

aphs1     phasor    kfreq
aphs2     phasor    kfreq, .5

; smooth switch of ksplit to avoid clicks, using BYPASS macro
ksplit    port      ksplit, .0825
asplit    interp    ksplit
aphs      =         (aphs2*asplit)+(aphs1*(1-asplit))

a0        =         tablei:a(aphs, gi_solina_parabola, 1, 0, 1)
a120      =         tablei:a(aphs, gi_solina_parabola, 1, 0.333, 1)
a240      =         tablei:a(aphs, gi_solina_parabola, 1, -0.333, 1)

          xout      a0 * kamp, (a120 * kamp), (a240 * kamp)
          endop

          opcode    solina_chorus_stereo, aa, aakkkkk

aLeft, aRight, klfo_freq1, klfo_amp1, klfo_freq2, klfo_amp2, ksplit xin

imax      =         100

; ; slow lfo
as1, as2, as3 sol_lfo_3 klfo_freq1, klfo_amp1, 0

; ; fast lfo
af1, af2, af3 sol_lfo_3 klfo_freq2, klfo_amp2, 0

; ; slow lfo
asr1, asr2, asr3 sol_lfo_3 klfo_freq1, klfo_amp1, ksplit

; ; fast lfo
afr1, afr2, afr3 sol_lfo_3 klfo_freq2, klfo_amp2, ksplit

at1       =         limit(as1 + af1 + 5, 0.0, imax)
at2       =         limit(as2 + af2 + 5, 0.0, imax)
at3       =         limit(as3 + af3 + 5, 0.0, imax)

atr1      =         limit(asr1 + afr1 + 5, 0.0, imax)
atr2      =         limit(asr2 + afr2 + 5, 0.0, imax)
atr3      =         limit(asr3 + afr3 + 5, 0.0, imax)

aL1       vdelay3   aLeft, at1, imax
aL2       vdelay3   aLeft, at2, imax
aL3       vdelay3   aLeft, at3, imax

aR1       vdelay3   aRight, atr1, imax
aR2       vdelay3   aRight, atr2, imax
aR3       vdelay3   aRight, atr3, imax

          xout      aL1 + aL2 + aL3 / 3, (aR1 + aR2 + aR3) / 3
          endop

; opcode to clip to a certain level and report back if clipped
          opcode    quickclip, ak, aj
asig, icliplev xin

          if (icliplev<0) then
icliplev  =         .99
          endif

; pre limiting here helps catch clipping on extreme amps
asig      limit     asig, -1.125*icliplev, icliplev*1.125
kclip     rms       asig

          if (kclip>=icliplev) then
kclip     =         1
          else
kclip     =         0
          endif

          xout      asig, kclip
          endop

; stereo version of quickclip calls mono version
          opcode    quickclip, aak, aaj
asigL, asigR, icliplev xin
asigL, kclipL quickclip asigL, icliplev
asigR, kclipR quickclip asigR, icliplev
kclip     =         kclipL==1 || kclipR==1 ? 1 : 0
          xout      asigL, asigR, kclip
          endop

          instr     1

ktest     init      0                   ; In/out: Test

kmono     init      0                   ; In/out: On
kbypass   init      0                   ; In/out: OL
kpostgain =         ampdb(0)
kdrywet   init      1                   ; In/out: Dry/wet, -1 to 1
kbalance  init      0                   ; In/out: Balance, -1 to 1

kfscale   init      1                   ; Controls: Frequency scale, 0.01 to 20000
kascale   init      1                   ; Controls: Amplitude scale, 0.01 to 100
ksplit    init      0                   ; Controls: On
kfreq1    init      .5                  ; Lfo 1: Frequency, 0.01 to 1
kfreq2    init      .75                 ; Lfo 2: Frequency, 0.01 to 1
kamp1     init      .5                  ; Lfo 1: Amplitude, 0 to 1
kamp2     init      .25                 ; Lfo 2: Amplitude, 0 to 1

; change bypass text
          if changed(kbypass)==1 then
          if (kbypass==1) then
Sbuf      strcpyk   "text(\"Bypassed\")"
Sbuf2     strcpyk   "visible(0)"
          else
Sbuf      strcpyk   "text(\"Bypass\")"
Sbuf2     strcpyk   "visible(1)"
          endif
          chnset    Sbuf, "bypass-c"
          chnset    Sbuf2, "lfo1-c"
          chnset    Sbuf2, "lfo2-c"
          chnset    Sbuf2, "drywet-c"
          chnset    Sbuf2, "gain-c"
          chnset    Sbuf2, "mono-c"
          chnset    Sbuf2, "control-c"
          endif

; change mono/stereo text
          if changed(kmono)==1 then
          if (kmono==1) then
Sbuf      strcpyk   "text(\"Mono L+R\")"
          else
Sbuf      strcpyk   "text(\"Stereo In\")"
          endif
          chnset    Sbuf, "mono-c"
          endif

; change mono/stereo effect text
          if changed(ksplit)==1 then
          if (ksplit==1) then
Sbuf      strcpyk   "text(\"Stereo Chorus\")"
          else
Sbuf      strcpyk   "text(\"Mono Chorus\")"
          endif
          chnset    Sbuf, "split-c"
          endif

; handle audio inputs
ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      diskin2   "fox.wav", 1, 0, 1  ; the live input

          if ktest==1 then
ainL      oscil     .75, 440
; ainL        diskin "fox.wav", 1, 0, 1
ainR      =         ainL
; ainL, ainR diskin "stereotest.wav", 1, 0, 1
          endif
          igoto test_init
          kgoto init_skip
test_init:
Sbuf      strcpyk   "visible(1)"
          chnset    Sbuf, "test-c"

init_skip:

; mono collapse
          if kmono==0 then
asigL     =         ainL
asigR     =         ainR
          else
asigL     =         (ainL+ainR)*.5
asigR     =         asigL
          endif

; store for dry/wet
asrcL     =         asigL
asrcR     =         asigR

; check for and display input clipping
asigL, asigR, kclip quickclip asrcL, asrcR
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "in-clip-c"
          endif

asigL, asigR solina_chorus_stereo asigL, asigR, kfreq1, kamp1, kfreq2, kamp2, ksplit

; dry/wet balance snippet
asigL     =         (asrcL*abs((kdrywet*.5)-.5))+ ( asigL*((kdrywet*.5)+.5))
asigR     =         (asrcR*abs((kdrywet*.5)-.5))+ ( asigR*((kdrywet*.5)+.5))

; apply gain
asigL     =         asigL*kpostgain
asigR     =         asigR*kpostgain

; smooth bypass swap to avoid clicks
kbypass   port      kbypass, .005
abypass   interp    kbypass
asigL     =         (ainL*abypass)+(asigL*(1-abypass))
asigR     =         (ainR*abypass)+(asigR*(1-abypass))

; stereo balance snippet
abalL     =         (asigL*abs((kbalance-1)*.5 ))+(asigR*max(0, (kbalance*-.5)))
abalR     =         (asigR*abs((kbalance+1)*.5))+(asigL*max(0, (kbalance*.5)))

; check for and display output clipping
asigL, asigR, kclip quickclip abalL, abalR
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "clip-c"
          endif

          outs      asigL*.76, asigR*.76
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
