<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; csm-amplitude-modulator.csd: COSMO: Amplitude Modulator
; Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Ampmod, a, akkkkOOPO
aIn, kmodOffset0, kmodFreq0, kmodFreqMulti0, kmix0, kmode, kmodIndex0, kfeed, kWave xin
kmodOffset =         kmodOffset0
kmodFreq  =         kmodFreq0
kmodFreqMulti =         kmodFreqMulti0
kmix      =         kmix0
kmodIndex =         kmodIndex0
kmodOffset scale     kmodOffset, 0.5, 0
kmodOffset limit     kmodOffset, 0, 0.5
kmodIndex scale     kmodIndex, 10, 1
kmodFreq  expcurve  kmodFreq, 30
kmodFreq  scale     kmodFreq, 30, 0.05
kmodFreqMulti scale     kmodFreqMulti, 100, 1
kmodFreq  *=        kmodFreqMulti
kmix      scale     kmix, 1, 0
kmix      limit     kmix, 0, 1
kmodIndex port      kmodIndex, 0.01
kmodFreq  port      kmodFreq, 0.05
itab      chnget    "ringmod.table"
; TABLE INIT
          if(itab == 0) then
; generate table according to formula 2 in document
itablen   =         2^16
itab      ftgen     0, 0, itablen, -2, 0
i_vb      =         0.2
i_vl      =         0.4
i_h       =         .1
i_vl_vb_denom =         ((2 * i_vl) - (2 * i_vb))
i_vl_add  =         i_h * ( ((i_vl - i_vb)^2) / i_vl_vb_denom)
i_h_vl    =         i_h * i_vl
indx      =         0
          chnset    itab, "ringmod.table"
ihalf     =         itablen / 2
          until (indx >= itablen) do
iv        =         (indx - ihalf) / ihalf
iv        =         abs(iv)
          if(iv <= i_vb) then
          tableiw   0, indx, itab, 0, 0, 2
          elseif(iv <= i_vl) then
ival      =         i_h * ( ((iv - i_vb)^2) / i_vl_vb_denom)
          tableiw   ival, indx, itab, 0, 0, 2
          else
ival      =         (i_h * iv) - i_h_vl + i_vl_add
          tableiw   ival, indx, itab, 0, 0, 2
          endif
indx      +=        1
          od
          endif
; END TABLE INIT
          if (kWave < 1) then                    ; Sine
aMod      lfo       0.5, kmodFreq, 0
          elseif (kWave >= 1 && kWave < 2) then  ; Tri
aMod      lfo       0.5, kmodFreq, 1
          elseif (kWave >= 2 && kWave < 3) then  ; Pulse
aMod      lfo       0.5, kmodFreq, 3
          elseif (kWave >= 3 && kWave < 4) then  ; Saw
aMod      lfo       0.5, kmodFreq, 4
          elseif (kWave >= 4 && kWave < 5) then  ; RevSaw
aMod      lfo       0.5, kmodFreq, 5
          endif
aMod      +=        kmodOffset
aMod      *=        kmodIndex
iSine     ftgen     0, 0, 65536, 10, 1           ; sine
aFeed     init      0
          if kmode == 0 then
kPostGain =         (kmodIndex > 1) ? 1/kmodIndex : 1
aAM       =         (aIn+aFeed) * (aMod) * kPostGain
          elseif kmode = 1 then
ain1      =         ((aIn+aFeed) * .5)
amod2     =         aMod + ain1
ain2      =         aMod - ain1
asig1     table3    amod2, itab, 1, 0.5
asig2     table3    amod2 * -1, itab, 1, 0.5
asig3     table3    ain2, itab, 1, 0.5
asig4     table3    ain2 * -1, itab, 1, 0.5
asiginv   =         (asig3 + asig4) * -1
aAM       sum       asig1, asig2, asiginv
          endif
aFeed     =         aAM * kfeed
aOut      ntrpol    aIn, aAM, kmix
          xout      aOut
          endop

          instr     1
kOffset   init      1                            ; From ring to amplitude modulation, 0 to 1
kFreq     init      0.4                          ; Frequency, 0 to 1
kMulti    init      0.1                          ; Multiply the frequency, 0 to 1
kMix      init      0.8                          ; Mix, 0 to 1
kMode     init      0                            ; Model, 0 to 1: amplitude|diode ring
kIndex    init      0.2                          ; Index, 0 to 1
kFeed     init      0.1                          ; Feedback, 0 to 0.9
kWave     init      0                            ; Wave, 0 to 4: sine|triangle|pulse|saw|falling saw
ain       diskin2   "fox.wav", 1, 0, 1           ; the live input
aout      Ampmod    ain, kOffset, kFreq, kMulti, kMix, kMode, kIndex, kFeed, kWave
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
