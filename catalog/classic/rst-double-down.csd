<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-double-down.csd: Double Down
; Kevin Welsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; opcode to clip to a certain level and report back if clipped
          opcode    quickclip, aak, aaj
asigL, asigR, icliplev xin
kclipL    rms       asigL
kclipR    rms       asigR

          if (icliplev<0) then
icliplev  =         .99
          endif

          if (kclipL>=icliplev) || (kclipR>=icliplev) then
kclip     =         1
          else
kclip     =         0
          endif

asigL     limit     asigL, -1*icliplev, icliplev
asigR     limit     asigR, -1*icliplev, icliplev

          xout      asigL, asigR, kclip
          endop

          instr     1

; read widget inputs
ktest     init      0                   ; Test
kdelay    =         0                   ; Doubler: Amount, 0 to 1
kspread   init      0                   ; Doubler: L/R spread, -1 to 1
kdrywet   init      1                   ; Dry/wet, -1 to 1
kbalance  init      0                   ; Balance, -1 to 1
kbypass   init      0                   ; Input, mono L+R
kgain     =         ampdb(0)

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
          chnset    Sbuf2, "doubler-c"

          endif

; read audio inputs
asrcL     diskin2   "fox.wav", 1, 0, 1  ; the live input
asrcR     diskin2   "fox.wav", 1, 0, 1  ; the live input

; test code only active if DEBUG is defined

          if ktest==1 then
asrcL     oscil     .75, 440
; asrcL diskin "fox.wav", 1, 0, 1
asrcR     =         asrcL
          endif
kinit     init      0
          if (kinit<=50) then
Sbuf      strcpyk   "visible(1)"
          chnset    Sbuf, "test-c"
kinit     =         kinit+1
          endif

; check for and display input clipping
asrcL, asrcR, kclip quickclip asrcL, asrcR
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "in-clip-c"
          endif

; collapse input to mono
asig      =         (asrcL+asrcR)*.5*kgain

; smooth delay time
kdelay    port      kdelay, .5
adelay    interp    kdelay

; delayed signal
adel      vdelay    asig, adelay, 75

; l/r spread snippet
asigL     =         (asig*min(1-kspread, 1)+adel*min(kspread+1, 1))*(1-(.5*(1-abs(kspread))))
asigR     =         (adel*min(1-kspread, 1)+asig*min(kspread+1, 1))*(1-(.5*(1-abs(kspread))))

; dry/wet balance snippet
asigL     =         (asrcL*abs((kdrywet*.5)-.5))+(asigL*((kdrywet*.5)+.5))
asigR     =         (asrcR*abs((kdrywet*.5)-.5))+(asigR*((kdrywet*.5)+.5))

; stereo balanced output snippet
aoutL     =         ((asigL*min(abs(kbalance-1), 1))+(asigR*abs(max((-1*kbalance), 0))))*min(1, (1+(kbalance*.5)))
aoutR     =         ((asigR*min(abs(kbalance+1), 1))+(asigL*abs(max(kbalance, 0))))*min(1, (1-(kbalance*.5)))

; check for and display output clipping
aoutL, aoutR, kclip quickclip aoutL, aoutR
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "clip-c"
          endif

; smooth bypass swap to avoid clicks
kbypass   port      kbypass, .1
abypass   interp    kbypass
aoutL     =         (asrcL*abypass)+(aoutL*(1-abypass))
aoutR     =         (asrcR*abypass)+(aoutR*(1-abypass))
          outs      aoutL*.86, aoutR*.86
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
