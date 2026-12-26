<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-crossfadelooper-modern.csd: Crossfade Looper
// John Clements. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// john clements 2011 with help from dr. richard boulanger, takahiko tsuchiya, colman o'reilly, and the entire csound community
          seed      0

// grabs string pre-header init via --strset1 ="[my string]" command-line header used in csound~
// chn_S "my_string", 3 ; 3 = 1 (input) + 2 (output) ; makes a string channel

// Sfoo   strget 1
// make a gen1 table
// gir  ftgen  ifn, itime, isize, igen, iarga
// gi1   ftgen   1, 0,  0,   1,  Sfoo, 0, 0, 0
gi1       ftgen     1, 0, 0, 1, "flute.aiff", 0, 0, 1
giLength  filelen   "flute.aiff"

          instr     1
// receive number of channels from max
          if giLength<=0 then
          turnoff
          igoto EMPTY
          endif
istart    =         0      // Sample start, 0 to 100
iloopmd   =         0      // Loop mode, 0 to 2
ichnum    =         0      // ichnum
iamp      =         1*p5/127

kloopstart_ init      0.4  // Loop start, 0 to 1000
kloopstart =         kloopstart_

kloopend_ init      1.2    // Loop end, 0 to 1000
kloopend  =         kloopend_
// crossfade length should be limited to looplength
kcrossfade_ init      0.1  // Crossfade time, 0.001 to 5
kcrossfade =         kcrossfade_
kgain_    init      -12    // Amp gain, -96 to 6
kgain     =         kgain_
kgain     =         ampdbfs(kgain)
iatk      =         0.002  // Attack, 0.002 to 8
idcy      =         1      // Decay, 0.002 to 8
isus      =         1      // Sustain, 0 to 1
irel      =         1      // Release, 0.008 to 12
kampenv   madsr     iatk, idcy, isus, irel
kamp      =         kgain * iamp * kampenv
ipbrng    =         2      // Pitch bend range, 0 to 12
inotenum  =         p4
ibase     =         60     // Base note, 0 to 128
ifm       =         powoftwo((inotenum - ibase) / 12)
kpb       init      0
ipbrng    =         2      // Pitch bend range, 0 to 12
kpb       =         powoftwo(kpb * ipbrng / 12)
kpitch    =         ifm * kpb

// if ichnum = 1 then

// i1   ftgenonce   1, 0,  0,   1, gSfoo, 0, 0, 0

kloopstart limit     kloopstart, 0, max(0, giLength-2/sr)
kloopend  limit     kloopend, kloopstart+1/sr, giLength
kcrossfade limit     kcrossfade, 0, kloopend-kloopstart
istart    limit     istart, 0, max(0, giLength-1/sr)
asig      flooper2  iamp*kamp, kpitch, kloopstart, kloopend, kcrossfade, gi1, istart, iloopmd, 0, 0
// asig   loscil3   iamp*kamp, kpitch, 1, 261.626
asig      dcblock2  asig
// dam asig, kthresh, icomp1, icomp2, irtime, iftime
asig      clip      asig, 0, .9, .5

asigL     =         asig
asigR     =         asig
// else

// i1   ftgenonce   1, 0,  0,   1, gSfoo, 0, 0, 1
// i2   ftgenonce   2, 0,  0,   1, gSfoo, 0, 0, 2

// asigL flooper2 iamp*kamp, kpitch, kloopstart, kloopend, kcrossfade, 1, istart, iloopmd, 0, 0
// asigL, asigR loscil3   iamp*kamp, kpitch, 1, 261.626
// asigR flooper2 iamp*kamp, kpitch, kloopstart, kloopend, kcrossfade, 2, istart, iloopmd, 0, 0
// asigL, asigR loscil3   iamp*kamp, kpitch, 1, 261.626
// endif
          outs      asigL*2.3, asigR*2.3
EMPTY:

          endin

// timout
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
