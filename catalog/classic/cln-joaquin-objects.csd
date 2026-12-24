<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cln-joaquin-objects.csd: Instruments as Objects
; Jacob Joaquin. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Create new Object.Member
          opcode    objnew_i, 0, SS
Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
          chn_k     Sname, 3
          endop

          opcode    objnew_k, 0, SS
Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
          chn_k     Sname, 3
          endop

          opcode    objnew_a, 0, SS
Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
          chn_a     Sname, 3
          endop

          opcode    objnew_S, 0, SS
Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
          chn_S     Sname, 3
          endop

; Set value of Object.Member
          opcode    objset_i, 0, iSS
ival, Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
          chnset    ival, Sname
          endop

          opcode    objset_k, 0, kSS
kval, Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
          chnset    kval, Sname
          endop

          opcode    objset_a, 0, aSS
aval, Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
          chnset    aval, Sname
          endop

          opcode    objset_S, 0, SSS
Sval, Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
          chnset    Sval, Sname
          endop

; Get value from Object.Member

          opcode    objget_i, i, SS
Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
iout      chnget    Sname
          xout      iout
          endop

          opcode    objget_k, k, SS
Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
kout      chnget    Sname
          xout      kout
          endop

          opcode    objget_a, a, SS
Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
aout      chnget    Sname
          xout      aout
          endop

          opcode    objget_S, S, SS
Sobject, Smember xin
Sname     sprintf   "%s.%s", Sobject, Smember
Sout      chnget    Sname
          xout      Sout
          endop

; Instrument Definitions

; Tempo

          instr     1
Sobject   strget    p4

; Create members of Sobject
          objnew_k  Sobject, "kPitch"
          objnew_k  Sobject, "kPitchMod"
          objnew_k  Sobject, "kOsc1Transpose"
          objnew_k  Sobject, "kOsc1TransposeMod"
          objnew_k  Sobject, "kOsc1Waveform"
          objnew_k  Sobject, "kOsc1Amplitude"
          objnew_k  Sobject, "kOsc1AmplitudeMod"
          objnew_k  Sobject, "kOsc2Transpose"
          objnew_k  Sobject, "kOsc2TransposeMod"
          objnew_k  Sobject, "kOsc2Waveform"
          objnew_k  Sobject, "kOsc2Amplitude"
          objnew_k  Sobject, "kOsc2AmplitudeMod"
          objnew_k  Sobject, "kFilterMode"
          objnew_k  Sobject, "kFilterModeMod"
          objnew_k  Sobject, "kFilterFreq"
          objnew_k  Sobject, "kFilterFreqMod"
          objnew_k  Sobject, "kFilterRes"
          objnew_k  Sobject, "kFilterResMod"
          objnew_k  Sobject, "kAmplitude"
          objnew_k  Sobject, "kAmplitudeMod"
          objnew_k  Sobject, "kAmpAttack"
          objnew_k  Sobject, "kAmpRelease"
          objnew_k  Sobject, "kAmpEnv"
          objnew_k  Sobject, "kAmpEnvCurve"
          objnew_a  Sobject, "aAudioOut"

; Set default values for members
          objset_i  0, Sobject, "kPitch"
          objset_i  0, Sobject, "kPitchMod"
          objset_i  0, Sobject, "kOsc1Transpose"
          objset_i  0, Sobject, "kOsc1TransposeMod"
          objset_i  1, Sobject, "kOsc1Waveform"
          objset_i  1, Sobject, "kOsc1Amplitude"
          objset_i  1, Sobject, "kOsc1AmplitudeMod"
          objset_i  0, Sobject, "kOsc2Transpose"
          objset_i  0, Sobject, "kOsc2TransposeMod"
          objset_i  1, Sobject, "kOsc2Waveform"
          objset_i  1, Sobject, "kOsc2Amplitude"
          objset_i  1, Sobject, "kOsc2AmplitudeMod"
          objset_i  0, Sobject, "kFilterMode"
          objset_i  0, Sobject, "kFilterModeMod"
          objset_i  22050, Sobject, "kFilterFreq"
          objset_i  0, Sobject, "kFilterFreqMod"
          objset_i  0.0, Sobject, "kFilterRes"
          objset_i  0.0, Sobject, "kFilterResMod"
          objset_i  0.0, Sobject, "kAmplitude"
          objset_i  1.0, Sobject, "kAmplitudeMod"
          objset_i  2.0, Sobject, "kAmpAttack"
          objset_i  6.0, Sobject, "kAmpRelease"
          objset_i  0, Sobject, "kAmpEnv"
          objset_i  2, Sobject, "kAmpEnvCurve"
          endin

          instr     2
Sobject   strget    p4

; Create members of Sobject
          objnew_S  Sobject, "SaAudioIn"
          objnew_k  Sobject, "kFreq"
          objnew_k  Sobject, "kFreqMod"
          objnew_k  Sobject, "kTable"
          objnew_k  Sobject, "kMix"
          objnew_k  Sobject, "kMixMod"
          objnew_a  Sobject, "aAudioOut"

; Set Default Internal Parameters
          objset_i  440, Sobject, "kFreq"
          objset_i  0, Sobject, "kFreqMod"
          objset_i  1, Sobject, "kTable"
          objset_i  0.5, Sobject, "kMix"
          objset_i  0, Sobject, "kMixMod"
          endin

          instr     3
Sobject   strget    p4

; Create members of Sobject
          objnew_S  Sobject, "SaAudioIn"
          objnew_k  Sobject, "kTime"
          objnew_k  Sobject, "kTimeMod"
          objnew_k  Sobject, "kDiffuse"
          objnew_k  Sobject, "kDiffuseMod"
          objnew_k  Sobject, "kMix"
          objnew_k  Sobject, "kMixMod"
          objnew_a  Sobject, "aAudioOut"

; Set Default Internal Parameters
          objset_i  1, Sobject, "kTime"
          objset_i  0, Sobject, "kTimeMod"
          objset_i  0, Sobject, "kDiffuse"
          objset_i  0, Sobject, "kDiffuseMod"
          objset_i  0.5, Sobject, "kMix"
          objset_i  0, Sobject, "kMixMod"
          endin

          instr     4
Sobject   strget    p4

; Create members of Sobject
          objnew_S  Sobject, "SaAudioIn"
          objnew_k  Sobject, "kAmp"
          objnew_k  Sobject, "kAmpMod"
          objnew_k  Sobject, "kPan"
          objnew_k  Sobject, "kPanMod"
          objnew_a  Sobject, "aAudioOut"

; Set Default Internal Parameters
          objset_i  1, Sobject, "kAmp"
          objset_i  0, Sobject, "kAmpMod"
          objset_i  0.5, Sobject, "kPan"
          objset_i  0, Sobject, "kPanMod"
          endin

          instr     5
Smember   strget    p4

; Parse Smember
istrlen   strlen    Smember
idelimiter strindex  Smember, ":"
Sobject   strsub    Smember, 0, idelimiter
SmodSource strsub    Smember, idelimiter + 1, istrlen
          chnset    SmodSource, Sobject
          endin

          instr     6
Smember   strget    p4
ivalue    =         p5
          chnset    ivalue, Smember
          endin

          instr     7
idur      =         p3
Smember   strget    p4
ivalue    =         p5
isteepness =         p6
ioldvalue chnget    Smember

          if ( isteepness == 1.0 ) kgoto line

kphasor   phasor    1 / idur
kline     expcurve  kphasor, isteepness

          kgoto end

line:

kline     line      0, idur, 1

end:

kline     =         kline * ( ivalue - ioldvalue ) + ioldvalue
          chnset    kline, Smember
          endin

          instr     8
idur      =         p3
Smember   strget    p4
ivalue1   =         p5
ivalue2   =         p6
isteepness =         p7
kget      chnget    Smember

          if ( isteepness == 1.0 ) kgoto line

kphasor   phasor    1 / idur
kline     expcurve  kphasor, isteepness

          kgoto end

line:

kline     line      0, idur, 1

end:

kline     =         kline * ( ivalue2 - ivalue1 ) + ivalue1
          chnset    kline + kget, Smember
          endin

          instr     9
idur      =         p3
Smember   strget    p4
ifreq     =         p5  ; In Beats
ishape    =         p6
imin      =         p7
imax      =         p8
iphase    =         p9
kget      chnget    Smember

koscil    oscil     0.5, ifreq * 135 / 60, ishape, iphase
koscil    =         ( koscil + 0.5 ) * ( imax - imin ) + imin
          chnset    koscil + kget, Smember
          endin

          instr     10
idur      =         p3
Smember   strget    p4
ifreq     =         p5
imin      =         p6
imax      =         p7
idistribution =         p8
kget      chnget    Smember

krnd      randh     0.5, ifreq * 135 / 60
krnd      =         ( krnd + 0.5 )

          if ( idistribution <= 1.0 ) kgoto skip

krnd      expcurve  krnd, idistribution

skip:

krnd      =         krnd * ( imax - imin ) + imin
          chnset    krnd + kget, Smember
          endin

          instr     11
idur      =         p3
Smember   strget    p4
ifreq     =         p5
itable    =         p6
kget      chnget    Smember

kclock    phasor    ifreq * 135 / 60 / tableng( itable )
kpattern  table     kclock, itable, -1
          chnset    kpattern + kget, Smember
          endin

          instr     12
idur      =         p3
Smember   strget    p4
ipch      =         cpspch( p5 )

kattack   objget_k  Smember, "kAmpAttack"
krelease  objget_k  Smember, "kAmpRelease"
kampEnv   objget_k  Smember, "kAmpEnv"

kampEnv   =         kampEnv + 1 / kattack / kr + 1 / krelease / kr
kampEnv   limit     kampEnv, 0, 1

          objset_i  ipch, Smember, "kPitch"
          objset_k  kampEnv, Smember, "kAmpEnv"
          endin

          instr     13
idur      =         p3
Sobject   strget    p4

kpitch    objget_k  Sobject, "kPitch"
kpitchMod objget_k  Sobject, "kPitchMod"
ktranspose1 objget_k  Sobject, "kOsc1Transpose"
ktransposeMod1 objget_k  Sobject, "kOsc1TransposeMod"
kwaveform1 objget_k  Sobject, "kOsc1Waveform"
kosc1Amp  objget_k  Sobject, "kOsc1Amplitude"
kosc1AmpMod objget_k  Sobject, "kOsc1AmplitudeMod"
ktranspose2 objget_k  Sobject, "kOsc2Transpose"
ktransposeMod2 objget_k  Sobject, "kOsc2TransposeMod"
kwaveform2 objget_k  Sobject, "kOsc2Waveform"
kosc2Amp  objget_k  Sobject, "kOsc2Amplitude"
kosc2AmpMod objget_k  Sobject, "kOsc2AmplitudeMod"
kfilterMode objget_k  Sobject, "kFilterMode"
kfilterModeMod objget_k  Sobject, "kFilterModeMod"
kfilterFreq objget_k  Sobject, "kFilterFreq"
kfilterFreqMod objget_k  Sobject, "kFilterFreqMod"
kfilterRes objget_k  Sobject, "kFilterRes"
kfilterResMod objget_k  Sobject, "kFilterResMod"
kamplitude objget_k  Sobject, "kAmplitude"
kamplitudeMod objget_k  Sobject, "kAmplitudeMod"
kampRelease objget_k  Sobject, "kAmpRelease"
kampEnv   objget_k  Sobject, "kAmpEnv"
kampEnvCurve objget_k  Sobject, "kAmpEnvCurve"

; Oscillator
aosc1     oscilikt  1, (kpitch)*2^((ktranspose1+ktransposeMod1+kpitchMod)/12), kwaveform1, -1
aosc2     oscilikt  1, (kpitch)*2^((ktranspose2+ktransposeMod2+kpitchMod)/12), kwaveform2, -1
aosc      =         ( aosc1 * kosc1Amp * kosc1AmpMod + aosc2 * kosc2Amp * kosc2AmpMod  ) * 0.5

; Filter
alp       moogladder aosc, kfilterFreq + kfilterFreqMod, kfilterRes + kfilterResMod, 0
ahp       buthp     aosc, kfilterFreq + kfilterFreqMod
afilter   =         alp * ( 1 - ( kfilterMode + kfilterModeMod ) ) + ahp * ( kfilterMode + kfilterModeMod )

; Amplifier
kampEnvFunction expcurve  kampEnv, kampEnvCurve
avca      =         afilter * ( kamplitude * kamplitudeMod ) * kampEnvFunction

; Output
          objset_a  avca, Sobject, "aAudioOut"

; Setup for next pass
          objset_k  0, Sobject, "kPitchMod"
          objset_k  0, Sobject, "kOsc1TransposeMod"
          objset_k  0, Sobject, "kOsc2TransposeMod"
          objset_k  1, Sobject, "kOsc1AmplitudeMod"
          objset_k  1, Sobject, "kOsc2AmplitudeMod"
          objset_k  0, Sobject, "kFilterModeMod"
          objset_k  0, Sobject, "kFilterFreqMod"
          objset_k  0, Sobject, "kFilterResMod"
          objset_k  1, Sobject, "kAmplitudeMod"
kampEnv   =         kampEnv - 1 / kampRelease / kr
kampEnv   limit     kampEnv, 0, 1
          objset_k  kampEnv, Sobject, "kAmpEnv"
          endin

          instr     14
Sobject   strget    p4

SaaudioIn objget_S  Sobject, "SaAudioIn"
aaudioIn  chnget    SaaudioIn
kfreq     objget_k  Sobject, "kFreq"
kfreqMod  objget_k  Sobject, "kFreqMod"
ktable    objget_k  Sobject, "kTable"
kmix      objget_k  Sobject, "kMix"
kmixMod   objget_k  Sobject, "kMixMod"

kmix      =         kmix + kmixMod
kmix      limit     kmix, 0, 1

a1        oscilikt  1, kfreq + kfreqMod, ktable
a1        =         aaudioIn * ( 1 - kmix ) + aaudioIn * a1 * kmix

          objset_k  0, Sobject, "kFreqMod"
          objset_k  0, Sobject, "kMixMod"
          objset_a  a1, Sobject, "aAudioOut"
          endin

          instr     15
Sobject   strget    p4

SaaudioIn objget_S  Sobject, "SaAudioIn"
aaudioIn  chnget    SaaudioIn
ktime     objget_k  Sobject, "kTime"
ktimeMod  objget_k  Sobject, "kTimeMod"
kdiffuse  objget_k  Sobject, "kDiffuse"
kdiffuseMod objget_k  Sobject, "kDiffuseMod"
kmix      objget_k  Sobject, "kMix"
kmixMod   objget_k  Sobject, "kMixMod"

kdiffuse  =         kdiffuse + kdiffuseMod
kdiffuse  limit     kdiffuse, 0, 1

kmix      =         kmix + kmixMod
kmix      limit     kmix, 0, 1

areverb   nreverb   aaudioIn, ktime + ktimeMod, kdiffuse
aaudioOut =         aaudioIn * ( 1 - kmix ) + areverb * kmix

          objset_a  aaudioOut, Sobject, "aAudioOut"

; Setup for next pass
          objset_k  0, Sobject, "kTimeMod"
          objset_k  0, Sobject, "kMixMod"
          endin

          instr     16
Sobject   strget    p4

SaaudioIn objget_S  Sobject, "SaAudioIn"
aaudioIn  chnget    SaaudioIn
kamp      objget_k  Sobject, "kAmp"
kampMod   objget_k  Sobject, "kAmpMod"
kpan      objget_k  Sobject, "kPan"
kpanMod   objget_k  Sobject, "kPanMod"

aaudioIn  =         aaudioIn * ( kamp * kampMod ) * 0dbfs

kpan      =         kpan + kpanMod
kpan      limit     kpan, 0, 1

aleft     =         aaudioIn * ( 1 - kpan )
aright    =         aaudioIn * kpan

          outs      aleft, aright

          objset_k  1, Sobject, "kAmpMod"
          objset_k  0, Sobject, "kPanMod"
          endin
</CsInstruments>
<CsScore>
; Instrument Definitions

; Tempo

; f-tables

; Waveforms

f 1 0 65537 10 1  ; Sine
f 2 0 65537 -7 0 16384 1 32768 -1 16386 0  ; Triangle
f 3 0 65537 -7 1 32768 1 0 -1 32768 -1  ; Square
f 4 0 65537 -7 -1 65526 1  ; Saw Up
f 5 0 65537 21 1  ; White Noise
f 10 0 65537 10 1 0 -0.090909 0 0.052632 0 -0.037037 0 0.028571  ; Band-limited Triangle
f 11 0 65537 10 1 0 0.333333 0 0.2 0 0.142857 0 0.111111  ; Band-limited Square
f 12 0 65537 10 1 0.5 0.333333 0.25 0.2 0.166667 0.142857 0.125 0.111111  ; Band-limited Saw

; Note Patterns

f 22 0 9 -2 12 9 4 0 12 9 4 11
; f23 0 9 -2 12 7 3 -2 -2 12 7 0
; f23 0 9 -2 12 7 7 -2 3 3 12 0
f 23 0 9 -2 12 7 7 -2 3 3 -2 5

; Windows

f 50 0 513 -7 1 32 -1 480 -1  ; Window for perc amp
f 51 0 4096 -7 1 2000 1 48 -1 2000 -1 48 1  ; Window for lead amp output gating
f 52 0 5 -7 440 880 262 100

; Half second delay before starting audio

s

s

; Tempo

t 0 135

; Create Objects

i 1 0 1 "perc"
i 4 0 1 "percOut"
i 1 0 1 "lead"
i 2 0 1 "leadRing"
i 3 0 1 "leadVerb"
i 4 0 1 "leadOutput"

; Turn on Objects

i 13 0 77 "perc"
i 16 0 77 "percOut"
i 13 0 77 "lead"
i 14 0 77 "leadRing"
i 15 0 77 "leadVerb"
i 16 0 77 "leadOutput"

; Assemble Audio Chain

i 5 0 1 "percOut.SaAudioIn:perc.aAudioOut"
i 5 0 1 "leadRing.SaAudioIn:lead.aAudioOut"
i 5 0 1 "leadVerb.SaAudioIn:leadRing.aAudioOut"
i 5 0 1 "leadOutput.SaAudioIn:leadVerb.aAudioOut"

; Set Initial Parameter

; synth

i 6 0 1 "lead.kOsc1Waveform"  2
i 6 0 1 "lead.kOsc2Waveform"  2
i 6 0 1 "lead.kOsc2Transpose" 0.1
i 6 0 1 "lead.kOsc1Amplitude" 1
i 6 0 1 "lead.kOsc2Amplitude" 1
i 6 0 1 "lead.kAmplitude"     0.25
i 6 0 1 "lead.kAmpAttack"     0.05
i 6 0 1 "lead.kAmpRelease"    3
i 6 0 1 "lead.kAmpEnvCurve"   10000

i 6 0 1 "perc.kOsc1Waveform"  5
i 6 0 1 "perc.kOsc2Waveform"  2
i 6 0 1 "perc.kOsc2Transpose" 0
i 6 0 1 "perc.kOsc1Amplitude" 1
i 6 0 1 "perc.kOsc2Amplitude" 1.25
i 6 0 1 "perc.kFilterMode"    0.9
i 6 0 1 "perc.kFilterFreq"    100
i 6 0 1 "perc.kAmplitude"     0.25
i 6 0 1 "perc.kAmpAttack"     0.001
i 6 0 1 "perc.kAmpRelease"    0.01
i 6 0 1 "perc.kAmpEnvCurve"   10000

; fx

i 6 0 1 "leadRing.kMix"  0
i 6 0 1 "leadRing.kFreq" 440

i 6 0 1 "leadVerb.kMix"     0.1
i 6 0 1 "leadVerb.kTime"    1
i 6 0 1 "leadVerb.kDiffuse" 0.5

; mixers

i 6 0 1 "leadOutput.kAmp" 3
i 6 0 1 "percOut.kAmp"    2.5

; Synth Music Demo

; Measures 1 - 8

i 6  0  1     "percOut.kPan"       0.7
i 9  17 11    "perc.kAmplitudeMod" 0.5  50 -1 0 0
i 12 17 10.25 "perc"               8.00

i 9  28 0.5  "perc.kAmplitudeMod" 0.5  50 -1 0 0
i 12 28 0.25 "perc"               8.00

i 11 0 28 "lead.kPitchMod" 4 22

i 12 0  1 "lead" 7.00
i 12 4  . "lead" 7.07
i 12 8  . "lead" 7.09
i 12 12 . "lead" 7.04
i 12 16 . "lead" 7.00
i 12 20 . "lead" 7.07
i 12 24 . "lead" 7.09

i 6 28 1 "lead.kOsc1Waveform"  4
i 6 28 1 "lead.kOsc2Waveform"  4
i 6 28 1 "lead.kOsc1Transpose" -0.1
i 6 28 1 "lead.kOsc2Transpose" 0.1
i 6 28 1 "lead.kFilterMode"    0
i 6 28 1 "lead.kFilterFreq"    1200
i 6 28 1 "lead.kFilterRes"     0.9
i 6 28 1 "lead.kAmplitude"     0.3
i 7 28 4 "leadVerb.kMixMod"    0.8  2

i 12 28 4 "lead" 5.00

i 9 30 2 "leadOutput.kPanMod" 8 1  -0.25 0.25 0
i 8 30 2 "lead.kPitchMod"     0 48 2

; Measures 9 - 17

i 9 31 33 "perc.kAmplitudeMod" 0.5 50 -1 0 0

i 12 31 32.5 "perc" 8.00

i 6 32 1 "lead.kOsc1Waveform"  2
i 6 32 1 "lead.kOsc2Waveform"  3
i 6 32 1 "lead.kOsc2Transpose" 0.1
i 6 32 1 "lead.kOsc1Amplitude" 1
i 6 32 1 "lead.kOsc2Amplitude" .25
i 6 32 1 "lead.kFilterMode"    0
i 6 32 1 "lead.kFilterFreq"    22000
i 6 32 1 "lead.kFilterRes"     0.0
i 6 32 1 "lead.kAmplitude"     0.25
i 6 32 1 "lead.kAmpAttack"     0.05
i 6 32 1 "lead.kAmpRelease"    3
i 6 32 1 "lead.kAmpEnvCurve"   10000

i 6  32 1   "leadVerb.kMix"      0.1
i 6  32 1   "leadVerb.kTime"     1
i 7  32 0.1 "leadVerb.kMixMod"   0.1
i 6  32 1   "leadOutput.kPan"    0.4
i 9  32 32  "leadOutput.kPanMod" 0.333 1  -0.15 0.15 0
i 11 32 32  "lead.kPitchMod"     4     23

i 7  32 32 "leadRing.kFreq"    1000 2
i 9  32 32 "leadRing.kFreqMod" 2    3  0 440 0
i 11 32 32 "leadRing.kFreqMod" 1    52

i 12 32   2.5 "lead"             7.00
i 6  34.5 1   "leadRing.kMix"    1
i 8  34   2   "leadVerb.kMixMod" 0    0.4 2

i 12 36   2.5 "lead"             7.05
i 6  36   1   "leadRing.kMix"    0
i 6  38.5 1   "leadRing.kMix"    1
i 8  38   2   "leadVerb.kMixMod" 0    0.4 2

i 12 40   2.5 "lead"             7.00
i 6  40   1   "leadRing.kMix"    0
i 6  42.5 1   "leadRing.kMix"    1
i 8  42   2   "leadVerb.kMixMod" 0    0.4 2

i 12 44 2.5 "lead"               7.07
i 6  44 1   "leadRing.kMix"      0
i 8  46 2   "leadVerb.kMixMod"   0    0.4 2
i 9  46 2   "leadOutput.kAmpMod" 5    51  0 1 0.0

i 9 48 16 "lead.kOsc2TransposeMod" 1 3 7 12 0

i 12 48 2.5 "lead"             7.00
i 8  50 2   "leadRing.kMixMod" 0    0.7 2
i 8  50 2   "leadVerb.kMixMod" 0    0.9 2

i 12 52 2.5 "lead"             7.05
i 8  54 2   "leadRing.kMixMod" 0    0.7 2
i 8  54 2   "leadVerb.kMixMod" 0    0.9 2

i 12 56 2.5 "lead"             7.00
i 8  58 2   "leadRing.kMixMod" 0    0.7 2
i 8  58 2   "leadVerb.kMixMod" 0    0.9 2

i 12 60 2.5 "lead"               7.07
i 8  62 2   "leadRing.kMixMod"   0    0.7 2
i 8  62 2   "leadVerb.kMixMod"   0    0.9 2
i 9  62 2   "leadOutput.kAmpMod" 3.3  51  0 1 0.0

i 6 64 1 "lead.kOsc1Waveform"  4
i 6 64 1 "lead.kOsc2Waveform"  4
i 6 64 1 "lead.kOsc1Transpose" -0.1
i 6 64 1 "lead.kOsc2Transpose" 0.1
i 6 64 1 "lead.kOsc1Amplitude" 1
i 6 64 1 "lead.kOsc2Amplitude" 1
i 6 64 1 "lead.kFilterMode"    0
i 6 64 1 "lead.kFilterFreq"    1200
i 6 64 1 "lead.kFilterRes"     0.9
i 6 64 1 "lead.kAmpRelease"    6

i 12 64 4 "lead" 5.00

i 7 68 7 "lead.kFilterFreq" 50 100

i 6 64 1 "perc.kOsc1Waveform"  5
i 6 64 1 "perc.kOsc2Waveform"  5
i 6 64 1 "perc.kOsc2Transpose" 0
i 6 64 1 "perc.kOsc1Amplitude" 1
i 6 64 1 "perc.kOsc2Amplitude" 1
i 6 64 1 "perc.kFilterMode"    0
i 6 64 1 "perc.kFilterFreq"    100
i 6 64 1 "perc.kFilterRes"     0.9
i 6 64 1 "perc.kAmplitude"     0.125
i 6 64 1 "perc.kAmpAttack"     0.05
i 6 64 1 "perc.kAmpRelease"    0.25
i 6 64 1 "perc.kAmpEnvCurve"   2

i 6  64 1  "percOut.kPan"        0
i 7  64 2  "perc.kAmplitude"     0.125 2
i 10 64 12 "perc.kFilterFreqMod" 2     0 2000 2
i 10 64 12 "percOut.kPanMod"     2     0 1    2
i 7  66 10 "perc.kAmplitude"     0     2

i 12 64   0.1 "perc" 7.00
i 12 64.5 .   "perc" .
i 12 65   .   "perc" .
i 12 65.5 .   "perc" .
i 12 66   .   "perc" .
i 12 66.5 .   "perc" .
i 12 67   .   "perc" .
i 12 67.5 .   "perc" .
i 12 68   .   "perc" .
i 12 68.5 .   "perc" .
i 12 69   .   "perc" .
i 12 69.5 .   "perc" .
i 12 70   .   "perc" .
i 12 70.5 .   "perc" .
i 12 71   .   "perc" .
i 12 71.5 .   "perc" .
i 12 72   .   "perc" .
i 12 72.5 .   "perc" .
i 12 73   .   "perc" .
i 12 73.5 .   "perc" .
i 12 74   .   "perc" .
i 12 74.5 .   "perc" .
i 12 75   .   "perc" .
i 12 75.5 .   "perc" .
i 12 76   .   "perc" .
i 12 76.5 .   "perc" .

e 77
</CsScore>
</CsoundSynthesizer>
