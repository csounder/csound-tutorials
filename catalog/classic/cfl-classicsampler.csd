<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-classicsampler.csd: Classic Sampler
; John Clements. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; john clements 2011 with help from dr. richard boulanger, takahiko tsuchiya, colman o'reilly, and the entire csound community

; grabs string pre-header init via --strset1 ="[my string]" command-line header used in csound~

giLoaded  init      1
giTable   ftgen     1, 0, 0, 1, "flute.aiff", 0, 0, 1
giChannels init      1

          instr     1

; receive number of channels from max

          if giLoaded==0 then
          turnoff
          igoto EMPTY
          endif
ichnum    =         giChannels

iamp      =         1*p5/127

kgain_    init      -12    ; Amp gain, -96 to 6
kgain     =         kgain_
kgain     =         ampdbfs(kgain)

iatk      =         0.002  ; Attack, 0.002 to 8
idcy      =         1      ; Decay, 0.002 to 8
isus      =         1      ; Sustain, 0 to 1
irel      =         1      ; Release, 0.008 to 12

kampenv   madsr     iatk, idcy, isus, irel

kamp      =         kgain * iamp * kampenv

ipbrng    =         2      ; Pitch bend range, 0 to 12

kcps      =         cpsmidinn(p4)

ibase     =         0      ; Base note, -60 to 68
ifm       =         powoftwo(ibase / 12)

kpitch    =         kcps * ifm

          if ichnum = 1 then

asig      loscil3   iamp*kamp, kpitch, 1, 261.626
asigL     =         asig
asigR     =         asig

          else

asigL, asigR loscil3   iamp*kamp, kpitch, 1, 261.626

          endif
          outs      asigL*2.8, asigR*2.8
EMPTY:
          endin
</CsInstruments>
<CsScore>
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
