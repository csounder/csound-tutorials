<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-the-kicker.csd: The Kicker
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; headroom before OL lights and clipping is applied

; opcode to clip to a certain level and report back if clipped
          opcode    quickclip, ak, aj
asig, icliplev xin
kclip     rms       asig

          if (icliplev<0) then
icliplev  =         db(-.25)
          endif

          if (kclip>=icliplev) then
kclip     =         1
          else
kclip     =         0
          endif
asig      limit     asig, -1*icliplev, icliplev

          xout      asig, kclip
          endop

; init non 0 widgets just in case
          chnset    1, "pchamt"
          chnset    .98, "speed"
          chnset    2.6, "dec"
          chnset    .01, "att"
          chnset    .3, "rel"
          chnset    -3, "level"
          chnset    1, "ft"

          instr     1
iattack   =         .01  ; Envelope: Attack, 0.001 to 10
idecay    =         2.6  ; Envelope: Decay, 0.01 to 10
irel      =         .3   ; Envelope: Release, 0.01 to 10
ipchamt   =         1    ; Oscil: Portamento amount, -3 to 3
ispeed    =         .98  ; Oscil: Portamento speed, 0 to 1
ispeed    =         1-ispeed
klevel    =         ampdb(-3)
ift       =         1    ; Oscil: Type, 1 to 2: 808 Kick | Pure Sine

; scale down base freq, want bass drums near middle c
ifrq2     =         cpsmidinn(p4) * .125
; derive starting freq for portamento, scale +/- X to +/- octaves
ifrq1     =         ipchamt>=0 ? ifrq2*(2^ipchamt) : ifrq2*(1/(2^abs(ipchamt)))
; amount of time for portamento
iport     =         0.006+(ispeed*.3)
; scale out idur a little
idecay    =         idecay*2
; create pitch envelope
afrq      expsega   ifrq1, iport, ifrq2, idecay, ifrq2
; create amp envelope
aenv      mxadsr    iattack, idecay, .00001, irel, .00001
; oscil
asig      poscil    aenv, afrq, ift
; mix in velocity and output level
asig      =         asig*(p5/127*0dbfs)*klevel
; check for and display output clipping
asig, kclip quickclip asig
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "clip-c"
          endif
          outs      asig*.74, asig*.74
          endin
</CsInstruments>
<CsScore>
; 808 table
f 1 0 1024 9 1 .8 0 2 1 0
; sine table
f 2 0 1024 10 1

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
