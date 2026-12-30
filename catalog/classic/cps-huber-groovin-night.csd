<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-huber-groovin-night.csd: Groovin’ Night
; Thomas Huber. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Song name:           Grooving Night
; Tempo:               103 bpm
; Duration:            8 min 46 s
; Composer:            Thomas Huber
; Email: /
; Last changed:        17.5.99

; CD quality

; Assign MIDI channels to instruments.
; Each instrument has to use its own MIDI channel to use
; its own MIDI controller values. Note that the same instrument
; is included mulptiple times, but is fed with different
; controller values, so it sounds different. Think of an
; instrument as a whole synthesizer, being able to produce
; a whole bunch of different sounds.

; reset global reverb and mixer bus
gahalll   init      0                                      ; left reverb channel
gahallr   init      0                                      ; right reverb channel
galeft    init      0                                      ; left mixer input channel
garight   init      0                                      ; right mixer input channel

; the controllers of the MIDI file: one table for each channel
gicc1     ftgen     901, 0, 128, -2, 0
gicc2     ftgen     902, 0, 128, -2, 0
gicc3     ftgen     903, 0, 128, -2, 0
gicc4     ftgen     904, 0, 128, -2, 0
gicc5     ftgen     905, 0, 128, -2, 0
gicc6     ftgen     906, 0, 128, -2, 0
          instr     900                                    ; a controller moves: p4 = channel, p5 = controller, p6 = value
          tableiw   p6, p5, 900+p4
          endin

          instr     1
; Instrument:             Analog Drum
; Author:                 Thomas Huber
; Email: /
; Credits:                A significant part of the code is
; taken from Josep M Comajuncosas's 'bdrum' code
; Last changed:           16.5.99
; Description:
; This instrument is able to produce a variety of Bass drums. It
; contains two oscillators and a noise source. The initial frequency of
; Osc1 is adjustable, the initial frequency of Osc2 is fixed at 4 kHz.
; Osc2 also has a fixed envelope decay time. For both oscillators, the
; initial frequency can be enveloped to decay with time.
; Osc1 simulates the low frequency oscillation of the drum, Osc2/Noise
; simulate the initial noise when the drum is beaten.
; Sound:
; Produces deep analog bass drums
; Controllers: (Kawai K5000 controller box used)
; #16:            Osc1 amplitude decay time
; #18:            Osc1 Base frequency
; #17:            Frequency decay envelope level
; #19:            Noise source level
; #74:            Osci1/Osc2 mix
; #82:            Reverb amount
; #83:            Instrument output level (used as mixer)

; controllers
idecay    =         table:i(16, 901)
idecay    =         (idecay+1)/90
ibase     =         table:i(18, 901)
ibasefrq  tablei    (ibase/128), 3, 1
ibasefrq  =         ibasefrq*800 + 25

; Oscillator envelopes
kenv3     mxadsr    0.001, idecay, 0.000001, 0.0001
kenv4     mxadsr    0.001, 0.01, 0.000001, 0.0001

; To prevent too strong reverb caused by sharp attack times
kreverbenv madsr     0.15, idecay, 0.0001, 0.01

ilower    =         table:i(17, 901)
ilower    =         ilower/128
kfreq1    madsr     0.0005, 0.3, 0, 0
kfreq2    madsr     0.0005, 0.007, 0, 0
kfreq1    =         (1-ilower)+ilower*kfreq1
kfreq2    =         (1-ilower)+ilower*kfreq2

          xtratim   0.3

; Noise source
iwheel3   =         table:i(19, 901)
arand     randi     (iwheel3/128)*8000, 3000
anoise    =         arand*kenv3

; The two oscillators
aosc1     oscili    20000*kenv3, kfreq1*ibasefrq+25, 1
aosc2     oscili    10000*kenv4, kfreq2*4000+1000, 1

; osci1/osc2 balance
imix      =         table:i(74, 901)
imix      =         imix/128
aout2     =         imix*aosc1 + (1-imix)*aosc2 + anoise

; Sine distorter
aout3     =         sin(aout2/7000)*32000
aout      butterlp  aout3, ibasefrq*5
kwheel1   =         table:k(83, 901)
kvolume   tablei    (kwheel1/128), 3, 1

; Send to reverb unit
kwheel2   =         table:k(82, 901)
kreverb   tablei    (kwheel2/128), 3, 1
gahalll   =         gahalll + kreverbenv*kreverb*0.5*aout
gahallr   =         gahallr + kreverbenv*kreverb*0.5*aout

; Output
adrum     =         0.61*aout*kvolume

; Send to mixer bus
galeft    =         galeft + adrum
garight   =         garight + adrum
          endin

          instr     2
; Instrument:             TB-303
; Author:                 Thomas Huber
; Email: /
; Credits:                A significant part of the code is
; taken from Josep M Comajuncosas's TB-303 code
; Last changed:           16.5.99
; Description:
; This instrument is inspired by the famous Roland TB303. It's
; a Sawtooth filtered through a enveloped, resonant lowpass
; filter (moogvcf used). In addition to the cutoff frequency,
; also the resonance can be enveloped
; Sound:
; Produces liquid TB303 acid sounds.
; Controllers: (Kawai K5000 controller box used)
; #74:            Filter cutoff frequency
; #73:            Filter cutoff envelope attack time
; #78:            Filter cutoff envelope decay time
; #72:            Filter cutoff envelope sustain level
; #81:            Filter cutoff envelope level
; #77:            Filter resonance
; #16:            Filter resonance envelope attack time
; #17:            Filter resonance envelope decay time
; #71:            Filter resonance envelope sustain level
; #76:            Filter resonance envelope level
; #82:            Distorsion level
; #83:            Instrument output level (used as mixer)

; Get frequency from MIDI note numer
knote     =         cpsmidinn(p4)
; Limit for cutoff frequency
khighest  =         (22050/2.2)/knote
; MIDI note velocity is used to modify the filter cutoff
; in addition to the controller
iveloc    =         1*p5/127

iattack   =         1 + (300-(1))*table:i(73, 902)/127
idecay    =         10 + (500-(10))*table:i(78, 902)/127
isustain  =         20 + (127-(20))*table:i(72, 902)/127

iqattack  =         2 + (127-(2))*table:i(16, 902)/127
iqdecay   =         10 + (127-(10))*table:i(17, 902)/127
iqsustain =         10 + (127-(10))*table:i(71, 902)/127

          xtratim   0.01
kgate     madsr     0.02, 0.2, 1, 0.005
kdecayraw madsr     iattack/400, idecay/456, isustain/128, 0.01
kqdecayraw madsr     iqattack/400, iqdecay/456, iqsustain/128, 0.02

; transpose 1 Octave down
knote     =         knote/2

; controllers
kwh1      =         34 + (127-(34))*table:k(74, 902)/127
kwh2      =         24 + (127-(24))*table:k(77, 902)/127
kwh4      =         table:k(76, 902)
kwh6      =         table:k(81, 902)
kwh7      =         1 + (127-(1))*table:k(82, 902)/127
kwh8      =         10 + (127-(10))*table:k(83, 902)/127

; controllers only have 7bit resolution. To prevent
; stepping, they are integrated. However at the beginning,
; the controller must reach its value immediately. So the
; integration constant (parameter of portk) is variable.
; See Tips & Tricks section in night.txt Text file
kstep     linseg    0.00001, 0.075, 0.03
kwheel1   portk     kwh1, kstep
kwheel2   portk     kwh2, kstep
kwheel4   portk     kwh4, kstep
kwheel6   portk     kwh6, kstep
kwheel7   portk     kwh7, kstep
kwheel8   portk     kwh8, kstep

; Filter cutoff
kcutoff   tablei    (kwheel1/128), 3, 1                    ; logarithmic scale
kcutoff   =         khighest*kcutoff

kamount   tablei    (kwheel6/128), 3, 1
kamount2  tablei    (kwheel4/128), 3, 1
kdecay    =         (1-kamount)+kamount*kdecayraw
kqdecay   =         (1-kamount2)+kamount2*kqdecayraw

; Limit check
kfrq      =         knote * kdecay * kcutoff * iveloc + 50
kfrq      =         (kfrq > 22050/2.2 ? 22050/2.2 : kfrq)
kres      =         ((kwheel2/128) + kqdecay)/2

; Generate Sawtooths (stereo, slightly detuned)
a1        buzz      1, knote, 44100/(4*knote), 1, 0        ; bandlimited pulse
a2        buzz      1, knote*0.99, 44100/(4*knote), 1, 0
asawl     filter2   a1, 1, 1, 1, -.99                      ; leaky integrator
asawr     filter2   a2, 1, 1, 1, -.99

; pass through moog analog filter
arawtmpl  moogvcf   0.5*asawl, kfrq, kres
arawtmpr  moogvcf   0.5*asawr, kfrq, kres

; adjust output level (if cutoff is low, the output would
; drop)
arawl     balance   arawtmpl, asawl
arawr     balance   arawtmpr, asawr

; "Sinus-Distorter". The output is fed into a sine function.
; The sine is linear for small arguments, and increasingly
; nonlinear for higher arguments. Another possibility would
; be tanh.
kdist     tablei    (kwheel7/128), 3, 1
kdist     =         kdist * 10
kpostgain =         (kdist > 1 ? 1 : kdist)
aaudiol   =         sin(kdist*(kwheel8/127)*arawl*kgate)/(kpostgain+0.0001)
aaudior   =         sin(kdist*(kwheel8/127)*arawr*kgate)/(kpostgain+0.0001)

; Filter too low frequencies
aaudiol   butterhp  aaudiol, 25
aaudior   butterhp  aaudior, 25

; Apply envelope
aleft     =         0.6*10000*(kwheel8/127)*aaudiol*kgate  ;
aright    =         0.6*10000*(kwheel8/127)*aaudior*kgate  ;

; Pass to reverb unit
gahalll   =         gahalll + 0.25*aleft
gahallr   =         gahallr + 0.25*aright

; Add to global Mixer bus
galeft    =         galeft + aleft
garight   =         garight + aright
          endin

          instr     3
; Instrument:             TB-303
; Author:                 Thomas Huber
; Email: /
; Credits:                A significant part of the code is
; taken from Josep M Comajuncosas's TB-303 code
; Last changed:           16.5.99
; Description:
; This instrument is inspired by the famous Roland TB303. It's
; a Sawtooth filtered through a enveloped, resonant lowpass
; filter (moogvcf used). In addition to the cutoff frequency,
; also the resonance can be enveloped
; Sound:
; Produces liquid TB303 acid sounds.
; Controllers: (Kawai K5000 controller box used)
; #74:            Filter cutoff frequency
; #73:            Filter cutoff envelope attack time
; #78:            Filter cutoff envelope decay time
; #72:            Filter cutoff envelope sustain level
; #81:            Filter cutoff envelope level
; #77:            Filter resonance
; #16:            Filter resonance envelope attack time
; #17:            Filter resonance envelope decay time
; #71:            Filter resonance envelope sustain level
; #76:            Filter resonance envelope level
; #82:            Distorsion level
; #83:            Instrument output level (used as mixer)

; Get frequency from MIDI note numer
knote     =         cpsmidinn(p4)
; Limit for cutoff frequency
khighest  =         (22050/2.2)/knote
; MIDI note velocity is used to modify the filter cutoff
; in addition to the controller
iveloc    =         1*p5/127

iattack   =         1 + (300-(1))*table:i(73, 903)/127
idecay    =         10 + (500-(10))*table:i(78, 903)/127
isustain  =         20 + (127-(20))*table:i(72, 903)/127

iqattack  =         2 + (127-(2))*table:i(16, 903)/127
iqdecay   =         10 + (127-(10))*table:i(17, 903)/127
iqsustain =         10 + (127-(10))*table:i(71, 903)/127

          xtratim   0.01

kgate     madsr     0.02, 0.2, 1, 0.005
kdecayraw madsr     iattack/400, idecay/456, isustain/128, 0.01
kqdecayraw madsr     iqattack/400, iqdecay/456, iqsustain/128, 0.02

; transpose 1 Octave down
knote     =         knote/2

; controllers
kwh1      =         34 + (127-(34))*table:k(74, 903)/127
kwh2      =         24 + (127-(24))*table:k(77, 903)/127
kwh4      =         table:k(76, 903)
kwh6      =         table:k(81, 903)
kwh7      =         1 + (127-(1))*table:k(82, 903)/127
kwh8      =         10 + (127-(10))*table:k(83, 903)/127

; controllers only have 7bit resolution. To prevent
; stepping, they are integrated. However at the beginning,
; the controller must reach its value immediately. So the
; integration constant (parameter of portk) is variable.
; See Tips & Tricks section in night.txt Text file
kstep     linseg    0.00001, 0.075, 0.03
kwheel1   portk     kwh1, kstep
kwheel2   portk     kwh2, kstep
kwheel4   portk     kwh4, kstep
kwheel6   portk     kwh6, kstep
kwheel7   portk     kwh7, kstep
kwheel8   portk     kwh8, kstep

; Filter cutoff
kcutoff   tablei    (kwheel1/128), 3, 1                    ; logarithmic scale
kcutoff   =         khighest*kcutoff

kamount   tablei    (kwheel6/128), 3, 1
kamount2  tablei    (kwheel4/128), 3, 1
kdecay    =         (1-kamount)+kamount*kdecayraw
kqdecay   =         (1-kamount2)+kamount2*kqdecayraw

; Limit check
kfrq      =         knote * kdecay * kcutoff * iveloc + 50
kfrq      =         (kfrq > 22050/2.2 ? 22050/2.2 : kfrq)
kres      =         ((kwheel2/128) + kqdecay)/2

; Generate Sawtooths (stereo, slightly detuned)
a1        buzz      1, knote, 44100/(4*knote), 1, 0        ; bandlimited pulse
a2        buzz      1, knote*0.99, 44100/(4*knote), 1, 0
asawl     filter2   a1, 1, 1, 1, -.99                      ; leaky integrator
asawr     filter2   a2, 1, 1, 1, -.99

; pass through moog analog filter
arawtmpl  moogvcf   0.5*asawl, kfrq, kres
arawtmpr  moogvcf   0.5*asawr, kfrq, kres

; adjust output level (if cutoff is low, the output would
; drop)
arawl     balance   arawtmpl, asawl
arawr     balance   arawtmpr, asawr

; "Sinus-Distorter". The output is fed into a sine function.
; The sine is linear for small arguments, and increasingly
; nonlinear for higher arguments. Another possibility would
; be tanh.
kdist     tablei    (kwheel7/128), 3, 1
kdist     =         kdist * 10
kpostgain =         (kdist > 1 ? 1 : kdist)
aaudiol   =         sin(kdist*(kwheel8/127)*arawl*kgate)/(kpostgain+0.0001)
aaudior   =         sin(kdist*(kwheel8/127)*arawr*kgate)/(kpostgain+0.0001)

; Filter too low frequencies
aaudiol   butterhp  aaudiol, 25
aaudior   butterhp  aaudior, 25

; Apply envelope
aleft     =         0.6*10000*(kwheel8/127)*aaudiol*kgate  ;
aright    =         0.6*10000*(kwheel8/127)*aaudior*kgate  ;

; Pass to reverb unit
gahalll   =         gahalll + 0.25*aleft
gahallr   =         gahallr + 0.25*aright

; Add to global Mixer bus
galeft    =         galeft + aleft
garight   =         garight + aright
          endin

          instr     4
; Instrument:     MS404
; Author:         Thomas Huber
; Email: /
; Last change:    16.5.99
; Principle:
; This instrument was originally inspired by the MS404
; Analog Synthesizer. It contains 4 stereo VCO's that
; are PWM modulated by LFO's. The output is filtered
; through a MOOG VCF filter with adjustable enveloped and/or
; modulated cutoff. The cutoff is also modulateable by a
; chaotic source (lorenz opcode).
; Sound:
; This instrument produces a very warm, analog-like
; sound. If the filter envelope decay time is set short,
; also very sharp, percussive sounds can be produced
; Controllers: (controlled by a Kawai K5000 controller box)
; #73:            Filter envelope attack time
; #78:            Filter envelope decay time
; #72:            Filter envelope sustain level
; #74;            Filter cutoff frequency
; #77;            Filter resonance
; #71:            Filter envelope level
; #16;            LFO frequency
; #17:            LFO amplitude
; #75:            Chaotic source amplitude (modulates filter cutoff)
; #80:            PWM LFO frequency
; #81:            PWM LFO amplitude
; #82:            Distorsion amount
; #83:            Overall instrument level (used as mixer)

; Convert MIDI notenumber to frequency
inote     =         cpsmidinn(p4)
; Limit for filter cutoff
ihighest  =         (sr/2)/inote*1.5
; final step size for portk to integrate controller values
istepsize =         0.03

; Instrument envelope
kgate     madsr     0.003, 0.2, 0.9, 0.12

; Filter envelope
iattack   =         1 + (127-(1))*table:i(73, 904)/127
idecay    =         10 + (500-(10))*table:i(78, 904)/127
isustain  =         10 + (127-(10))*table:i(72, 904)/127
kdecayraw madsr     iattack/400, (idecay+1)/456, (isustain+8)/128, 0.1

; controllers
kwh1      =         14 + (127-(14))*table:k(74, 904)/127
kwh2      =         14 + (127-(14))*table:k(77, 904)/127
kwh3      =         1 + (127-(1))*table:k(16, 904)/127
kwh4      =         1 + (127-(1))*table:k(17, 904)/127
kwh5      =         14 + (127-(14))*table:k(80, 904)/127
kwh6      =         table:k(81, 904)
iwheel7   =         1 + (127-(1))*table:i(82, 904)/127
kwh8      =         5 + (127-(5))*table:k(83, 904)/127
kwh10     =         table:k(75, 904)
kwh11     =         table:k(71, 904)

; Controllers only have 7bit resolution. To prevent
; stepping, they are integrated. However at the beginning,
; the controller must reach its value immediately. So the
; integration constant (parameter of portk) is variable and
; very small at the beginning, reaching it's final value
; after 75 ms.
; See Tips & Tricks section in night.txt Text file
kstep     linseg    0.00001, 0.075, istepsize
kwheel1   portk     kwh1, kstep
kwheel2   portk     kwh2, kstep
kwheel3   portk     kwh3, kstep
kwheel4   portk     kwh4, kstep
kwheel5   portk     kwh5, kstep
kwheel6   portk     kwh6, kstep
kwheel8   portk     kwh8, kstep
kwheel10  portk     kwh10, kstep
kwheel11  portk     kwh11, kstep

kamount   tablei    (kwheel11/128), 3, 1
kdecay    =         (1-kamount)+kamount*kdecayraw
kcutoff   tablei    (kwheel1/128), 3, 1                    ; logarithmic scale
kcutoff   =         ihighest*kcutoff/2

; range checks. The low boundary check is used because
; for low krates, madsr can produce negative values
kfrq2     =         (inote * kdecay * kcutoff * 1.8) + 100
kfrq3     =         (kfrq2 > sr/3 ? sr/3 : kfrq2)
kfrq      =         (kfrq3 <= 100 ? 101 : kfrq3)
kres      =         (kwheel2/128)

; LFO's for FM and cutoff-modulation. The trinagle is
; used for FM modulation of the sound frequency, the other
; is a chaotic source used to modulate the cutoff of the
; filter
klfofreq  tablei    (kwheel3/128), 3, 1
klfofreq  =         klfofreq*40+0.00001
klfo      lfo       0.5, klfofreq, 1

; Lorenz chaotic source
achaos, ay, az lorenz    10, 28, 8/3, 0.005, 0.6, 0.6, 0.6, 1
kchaos    downsamp  achaos
kchaos    =         (kchaos > 3 ? 3 : kchaos)
kchaos    =         (kchaos < -3 ? -3 : kchaos)

klfo1     =         1+(kwheel4/128)*klfo*0.02
klfo2     =         1+(kwheel10/128)*kchaos*0.1
kpwfrq    tablei    (kwheel5/128), 3, 1

; LFO's for the pulse width modulation. Amount of
; modulation controllable
kpwamp    tablei    (kwheel6/128), 3, 1
kpw       lfo       0.30*kpwamp, kpwfrq*27, 0
kpw2      lfo       0.30*kpwamp, kpwfrq*20, 0
kpw3      lfo       0.30*kpwamp, kpwfrq*18, 0
kpw4      lfo       0.30*kpwamp, kpwfrq*23, 0
kpw       =         kpw + 0.5
kpw2      =         kpw2 + 0.5
kpw3      =         kpw3 + 0.5
kpw4      =         kpw4 + 0.5

; PWM modulated Sawtooth. If you think pulse width and
; sawtooth are incompatible, think of a saw/ramp-ratio
; modulated sawtooth. But it all the same sounds PWM-ish
; Per channel, 4 vco's that are slightly detuned in the
; percent range are mixed. All vco's on the left channel
; are tuned lower, all vco's on the right channel are
; tuned higher. Two different PWM frequency are used
; per stereo channel. These two produce a nice stereo effect
asaw1l    vco       0.25, klfo1*inote*0.99951, 2, kpw, 1, 1/inote
asaw2l    vco       0.25, klfo1*inote*0.98209, 2, kpw, 1, 1/inote
asaw3l    vco       0.25, klfo1*inote*0.99121, 2, kpw2, 1, 1/inote
asaw4l    vco       0.25, klfo1*inote*0.99344, 2, kpw2, 1, 1/inote
ainputleft =         0.26*(asaw1l+asaw2l+asaw3l+asaw4l)

asaw1r    vco       0.25, klfo1*inote*1.00259, 2, kpw3, 1, 1/inote
asaw2r    vco       0.25, klfo1*inote*1.02109, 2, kpw3, 1, 1/inote
asaw3r    vco       0.25, klfo1*inote*1.01221, 2, kpw4, 1, 1/inote
asaw4r    vco       0.25, klfo1*inote*1.00744, 2, kpw4, 1, 1/inote
ainputright =         0.26*(asaw1r+asaw2r+asaw3r+asaw4r)

; Now the stuff is filtered. The LFO is used for a stereo
; panning effect
kpan      lfo       0.25, 0.3, 1
kpan      =         kpan + 0.5
; MOOG analog filter
aoutleft  moogvcf   0.4*(kpan)*ainputleft, kfrq*klfo2, kres
aoutright moogvcf   0.4*(1-kpan)*ainputright, kfrq*klfo2, kres

; Apply envelope
atmpr     =         32000*(kwheel8/127)*aoutleft*kgate     ;
atmpl     =         32000*(kwheel8/127)*aoutright*kgate    ;

; Distorter
; The distort1 opcode is used, but I'm not too happy
; with it. I'll have to learn about Chebychef Polynomials
; for a good distorter.
idist     tablei    (iwheel7/128), 3, 1                    ; amount of distorsion
idist     =         idist*100
aaudiol   distort1  atmpl, idist, 1/sqrt(idist), 0.5, 0.5
aaudior   distort1  atmpr, idist, 1/sqrt(idist), 0.5, 0.5

; Send to Reverb Unit
gahalll   =         gahalll + 0.2*aaudiol
gahallr   =         gahallr + 0.2*aaudior

; Add to global Audio Bus
galeft    =         galeft + aaudiol
garight   =         garight + aaudior
          endin

          instr     5
; Instrument:     MS404
; Author:         Thomas Huber
; Email: /
; Last change:    16.5.99
; Principle:
; This instrument was originally inspired by the MS404
; Analog Synthesizer. It contains 4 stereo VCO's that
; are PWM modulated by LFO's. The output is filtered
; through a MOOG VCF filter with adjustable enveloped and/or
; modulated cutoff. The cutoff is also modulateable by a
; chaotic source (lorenz opcode).
; Sound:
; This instrument produces a very warm, analog-like
; sound. If the filter envelope decay time is set short,
; also very sharp, percussive sounds can be produced
; Controllers: (controlled by a Kawai K5000 controller box)
; #73:            Filter envelope attack time
; #78:            Filter envelope decay time
; #72:            Filter envelope sustain level
; #74;            Filter cutoff frequency
; #77;            Filter resonance
; #71:            Filter envelope level
; #16;            LFO frequency
; #17:            LFO amplitude
; #75:            Chaotic source amplitude (modulates filter cutoff)
; #80:            PWM LFO frequency
; #81:            PWM LFO amplitude
; #82:            Distorsion amount
; #83:            Overall instrument level (used as mixer)

; Convert MIDI notenumber to frequency
inote     =         cpsmidinn(p4)
; Limit for filter cutoff
ihighest  =         (sr/2)/inote*1.5
; final step size for portk to integrate controller values
istepsize =         0.03

; Instrument envelope
kgate     madsr     0.003, 0.2, 0.9, 0.12

; Filter envelope
iattack   =         1 + (127-(1))*table:i(73, 905)/127
idecay    =         10 + (500-(10))*table:i(78, 905)/127
isustain  =         10 + (127-(10))*table:i(72, 905)/127
kdecayraw madsr     iattack/400, (idecay+1)/456, (isustain+8)/128, 0.1

; controllers
kwh1      =         14 + (127-(14))*table:k(74, 905)/127
kwh2      =         14 + (127-(14))*table:k(77, 905)/127
kwh3      =         1 + (127-(1))*table:k(16, 905)/127
kwh4      =         1 + (127-(1))*table:k(17, 905)/127
kwh5      =         14 + (127-(14))*table:k(80, 905)/127
kwh6      =         table:k(81, 905)
iwheel7   =         1 + (127-(1))*table:i(82, 905)/127
kwh8      =         5 + (127-(5))*table:k(83, 905)/127
kwh10     =         table:k(75, 905)
kwh11     =         table:k(71, 905)

; Controllers only have 7bit resolution. To prevent
; stepping, they are integrated. However at the beginning,
; the controller must reach its value immediately. So the
; integration constant (parameter of portk) is variable and
; very small at the beginning, reaching it's final value
; after 75 ms.
; See Tips & Tricks section in night.txt Text file
kstep     linseg    0.00001, 0.075, istepsize
kwheel1   portk     kwh1, kstep
kwheel2   portk     kwh2, kstep
kwheel3   portk     kwh3, kstep
kwheel4   portk     kwh4, kstep
kwheel5   portk     kwh5, kstep
kwheel6   portk     kwh6, kstep
kwheel8   portk     kwh8, kstep
kwheel10  portk     kwh10, kstep
kwheel11  portk     kwh11, kstep

kamount   tablei    (kwheel11/128), 3, 1
kdecay    =         (1-kamount)+kamount*kdecayraw
kcutoff   tablei    (kwheel1/128), 3, 1                    ; logarithmic scale
kcutoff   =         ihighest*kcutoff/2

; range checks. The low boundary check is used because
; for low krates, madsr can produce negative values
kfrq2     =         (inote * kdecay * kcutoff * 1.8) + 100
kfrq3     =         (kfrq2 > sr/3 ? sr/3 : kfrq2)
kfrq      =         (kfrq3 <= 100 ? 101 : kfrq3)
kres      =         (kwheel2/128)

; LFO's for FM and cutoff-modulation. The trinagle is
; used for FM modulation of the sound frequency, the other
; is a chaotic source used to modulate the cutoff of the
; filter
klfofreq  tablei    (kwheel3/128), 3, 1
klfofreq  =         klfofreq*40+0.00001
klfo      lfo       0.5, klfofreq, 1

; Lorenz chaotic source
achaos, ay, az lorenz    10, 28, 8/3, 0.005, 0.6, 0.6, 0.6, 1
kchaos    downsamp  achaos
kchaos    =         (kchaos > 3 ? 3 : kchaos)
kchaos    =         (kchaos < -3 ? -3 : kchaos)

klfo1     =         1+(kwheel4/128)*klfo*0.02
klfo2     =         1+(kwheel10/128)*kchaos*0.1
kpwfrq    tablei    (kwheel5/128), 3, 1

; LFO's for the pulse width modulation. Amount of
; modulation controllable
kpwamp    tablei    (kwheel6/128), 3, 1
kpw       lfo       0.30*kpwamp, kpwfrq*27, 0
kpw2      lfo       0.30*kpwamp, kpwfrq*20, 0
kpw3      lfo       0.30*kpwamp, kpwfrq*18, 0
kpw4      lfo       0.30*kpwamp, kpwfrq*23, 0
kpw       =         kpw + 0.5
kpw2      =         kpw2 + 0.5
kpw3      =         kpw3 + 0.5
kpw4      =         kpw4 + 0.5

; PWM modulated Sawtooth. If you think pulse width and
; sawtooth are incompatible, think of a saw/ramp-ratio
; modulated sawtooth. But it all the same sounds PWM-ish
; Per channel, 4 vco's that are slightly detuned in the
; percent range are mixed. All vco's on the left channel
; are tuned lower, all vco's on the right channel are
; tuned higher. Two different PWM frequency are used
; per stereo channel. These two produce a nice stereo effect
asaw1l    vco       0.25, klfo1*inote*0.99951, 2, kpw, 1, 1/inote
asaw2l    vco       0.25, klfo1*inote*0.98209, 2, kpw, 1, 1/inote
asaw3l    vco       0.25, klfo1*inote*0.99121, 2, kpw2, 1, 1/inote
asaw4l    vco       0.25, klfo1*inote*0.99344, 2, kpw2, 1, 1/inote
ainputleft =         0.26*(asaw1l+asaw2l+asaw3l+asaw4l)

asaw1r    vco       0.25, klfo1*inote*1.00259, 2, kpw3, 1, 1/inote
asaw2r    vco       0.25, klfo1*inote*1.02109, 2, kpw3, 1, 1/inote
asaw3r    vco       0.25, klfo1*inote*1.01221, 2, kpw4, 1, 1/inote
asaw4r    vco       0.25, klfo1*inote*1.00744, 2, kpw4, 1, 1/inote
ainputright =         0.26*(asaw1r+asaw2r+asaw3r+asaw4r)

; Now the stuff is filtered. The LFO is used for a stereo
; panning effect
kpan      lfo       0.25, 0.3, 1
kpan      =         kpan + 0.5
; MOOG analog filter
aoutleft  moogvcf   0.4*(kpan)*ainputleft, kfrq*klfo2, kres
aoutright moogvcf   0.4*(1-kpan)*ainputright, kfrq*klfo2, kres

; Apply envelope
atmpr     =         32000*(kwheel8/127)*aoutleft*kgate     ;
atmpl     =         32000*(kwheel8/127)*aoutright*kgate    ;

; Distorter
; The distort1 opcode is used, but I'm not too happy
; with it. I'll have to learn about Chebychef Polynomials
; for a good distorter.
idist     tablei    (iwheel7/128), 3, 1                    ; amount of distorsion
idist     =         idist*100
aaudiol   distort1  atmpl, idist, 1/sqrt(idist), 0.5, 0.5
aaudior   distort1  atmpr, idist, 1/sqrt(idist), 0.5, 0.5

; Send to Reverb Unit
gahalll   =         gahalll + 0.2*aaudiol
gahallr   =         gahallr + 0.2*aaudior

; Add to global Audio Bus
galeft    =         galeft + aaudiol
garight   =         garight + aaudior
          endin

          instr     6
; Instrument:     MS404
; Author:         Thomas Huber
; Email: /
; Last change:    16.5.99
; Principle:
; This instrument was originally inspired by the MS404
; Analog Synthesizer. It contains 4 stereo VCO's that
; are PWM modulated by LFO's. The output is filtered
; through a MOOG VCF filter with adjustable enveloped and/or
; modulated cutoff. The cutoff is also modulateable by a
; chaotic source (lorenz opcode).
; Sound:
; This instrument produces a very warm, analog-like
; sound. If the filter envelope decay time is set short,
; also very sharp, percussive sounds can be produced
; Controllers: (controlled by a Kawai K5000 controller box)
; #73:            Filter envelope attack time
; #78:            Filter envelope decay time
; #72:            Filter envelope sustain level
; #74;            Filter cutoff frequency
; #77;            Filter resonance
; #71:            Filter envelope level
; #16;            LFO frequency
; #17:            LFO amplitude
; #75:            Chaotic source amplitude (modulates filter cutoff)
; #80:            PWM LFO frequency
; #81:            PWM LFO amplitude
; #82:            Distorsion amount
; #83:            Overall instrument level (used as mixer)

; Convert MIDI notenumber to frequency
inote     =         cpsmidinn(p4)
; Limit for filter cutoff
ihighest  =         (sr/2)/inote*1.5
; final step size for portk to integrate controller values
istepsize =         0.03

; Instrument envelope
kgate     madsr     0.003, 0.2, 0.9, 0.12

; Filter envelope
iattack   =         1 + (127-(1))*table:i(73, 906)/127
idecay    =         10 + (500-(10))*table:i(78, 906)/127
isustain  =         10 + (127-(10))*table:i(72, 906)/127
kdecayraw madsr     iattack/400, (idecay+1)/456, (isustain+8)/128, 0.1

; controllers
kwh1      =         14 + (127-(14))*table:k(74, 906)/127
kwh2      =         14 + (127-(14))*table:k(77, 906)/127
kwh3      =         1 + (127-(1))*table:k(16, 906)/127
kwh4      =         1 + (127-(1))*table:k(17, 906)/127
kwh5      =         14 + (127-(14))*table:k(80, 906)/127
kwh6      =         table:k(81, 906)
iwheel7   =         1 + (127-(1))*table:i(82, 906)/127
kwh8      =         5 + (127-(5))*table:k(83, 906)/127
kwh10     =         table:k(75, 906)
kwh11     =         table:k(71, 906)

; Controllers only have 7bit resolution. To prevent
; stepping, they are integrated. However at the beginning,
; the controller must reach its value immediately. So the
; integration constant (parameter of portk) is variable and
; very small at the beginning, reaching it's final value
; after 75 ms.
; See Tips & Tricks section in night.txt Text file
kstep     linseg    0.00001, 0.075, istepsize
kwheel1   portk     kwh1, kstep
kwheel2   portk     kwh2, kstep
kwheel3   portk     kwh3, kstep
kwheel4   portk     kwh4, kstep
kwheel5   portk     kwh5, kstep
kwheel6   portk     kwh6, kstep
kwheel8   portk     kwh8, kstep
kwheel10  portk     kwh10, kstep
kwheel11  portk     kwh11, kstep

kamount   tablei    (kwheel11/128), 3, 1
kdecay    =         (1-kamount)+kamount*kdecayraw
kcutoff   tablei    (kwheel1/128), 3, 1                    ; logarithmic scale
kcutoff   =         ihighest*kcutoff/2

; range checks. The low boundary check is used because
; for low krates, madsr can produce negative values
kfrq2     =         (inote * kdecay * kcutoff * 1.8) + 100
kfrq3     =         (kfrq2 > sr/3 ? sr/3 : kfrq2)
kfrq      =         (kfrq3 <= 100 ? 101 : kfrq3)
kres      =         (kwheel2/128)

; LFO's for FM and cutoff-modulation. The trinagle is
; used for FM modulation of the sound frequency, the other
; is a chaotic source used to modulate the cutoff of the
; filter
klfofreq  tablei    (kwheel3/128), 3, 1
klfofreq  =         klfofreq*40+0.00001
klfo      lfo       0.5, klfofreq, 1

; Lorenz chaotic source
achaos, ay, az lorenz    10, 28, 8/3, 0.005, 0.6, 0.6, 0.6, 1
kchaos    downsamp  achaos
kchaos    =         (kchaos > 3 ? 3 : kchaos)
kchaos    =         (kchaos < -3 ? -3 : kchaos)

klfo1     =         1+(kwheel4/128)*klfo*0.02
klfo2     =         1+(kwheel10/128)*kchaos*0.1
kpwfrq    tablei    (kwheel5/128), 3, 1

; LFO's for the pulse width modulation. Amount of
; modulation controllable
kpwamp    tablei    (kwheel6/128), 3, 1
kpw       lfo       0.30*kpwamp, kpwfrq*27, 0
kpw2      lfo       0.30*kpwamp, kpwfrq*20, 0
kpw3      lfo       0.30*kpwamp, kpwfrq*18, 0
kpw4      lfo       0.30*kpwamp, kpwfrq*23, 0
kpw       =         kpw + 0.5
kpw2      =         kpw2 + 0.5
kpw3      =         kpw3 + 0.5
kpw4      =         kpw4 + 0.5

; PWM modulated Sawtooth. If you think pulse width and
; sawtooth are incompatible, think of a saw/ramp-ratio
; modulated sawtooth. But it all the same sounds PWM-ish
; Per channel, 4 vco's that are slightly detuned in the
; percent range are mixed. All vco's on the left channel
; are tuned lower, all vco's on the right channel are
; tuned higher. Two different PWM frequency are used
; per stereo channel. These two produce a nice stereo effect
asaw1l    vco       0.25, klfo1*inote*0.99951, 2, kpw, 1, 1/inote
asaw2l    vco       0.25, klfo1*inote*0.98209, 2, kpw, 1, 1/inote
asaw3l    vco       0.25, klfo1*inote*0.99121, 2, kpw2, 1, 1/inote
asaw4l    vco       0.25, klfo1*inote*0.99344, 2, kpw2, 1, 1/inote
ainputleft =         0.26*(asaw1l+asaw2l+asaw3l+asaw4l)

asaw1r    vco       0.25, klfo1*inote*1.00259, 2, kpw3, 1, 1/inote
asaw2r    vco       0.25, klfo1*inote*1.02109, 2, kpw3, 1, 1/inote
asaw3r    vco       0.25, klfo1*inote*1.01221, 2, kpw4, 1, 1/inote
asaw4r    vco       0.25, klfo1*inote*1.00744, 2, kpw4, 1, 1/inote
ainputright =         0.26*(asaw1r+asaw2r+asaw3r+asaw4r)

; Now the stuff is filtered. The LFO is used for a stereo
; panning effect
kpan      lfo       0.25, 0.3, 1
kpan      =         kpan + 0.5
; MOOG analog filter
aoutleft  moogvcf   0.4*(kpan)*ainputleft, kfrq*klfo2, kres
aoutright moogvcf   0.4*(1-kpan)*ainputright, kfrq*klfo2, kres

; Apply envelope
atmpr     =         32000*(kwheel8/127)*aoutleft*kgate     ;
atmpl     =         32000*(kwheel8/127)*aoutright*kgate    ;

; Distorter
; The distort1 opcode is used, but I'm not too happy
; with it. I'll have to learn about Chebychef Polynomials
; for a good distorter.
idist     tablei    (iwheel7/128), 3, 1                    ; amount of distorsion
idist     =         idist*100
aaudiol   distort1  atmpl, idist, 1/sqrt(idist), 0.5, 0.5
aaudior   distort1  atmpr, idist, 1/sqrt(idist), 0.5, 0.5

; Send to Reverb Unit
gahalll   =         gahalll + 0.2*aaudiol
gahallr   =         gahallr + 0.2*aaudior

; Add to global Audio Bus
galeft    =         galeft + aaudiol
garight   =         garight + aaudior
          endin

          instr     98
; Instrument:             Ultra Reverbator
; Author:                 Thomas Huber
; Email: /
; Last changed:           15.5.99
; Principle:
; Simple stereo reverbator based on a lot of delays (60 per channel)
; with 9 main delay times. The reverbator is configurable by
; the following room characteristics:
; size:           Room size. Useful values: 0.2...3
; diffusion:      Diffusion factor. 0...1
; reflectivity:   Wall reflectivity, feedback value. 0..0.999
; cutoff:         Room cutoff frequency
; amount:         damping factor of frequencies below cutoff in dB
; 24..0
; gain:           Overall gain of the reverb unit
; Sound:
; Well... not bad, but to be optimised, especially for big
; rooms and high reflectivity factors

isize     =         p4+0.1                                 ; Room size. 1 = normal, >1 bigger, <1 smaller
idiff     =         p5                                     ; Diffusion factor
irefl     =         p6                                     ; Reflectivity of walls 0..1
icutoff   =         p7                                     ; Room cutoff frequency
iamount   =         p8                                     ; Cut in db per pass
igain     =         p9                                     ; Reverb gain

; 9 main delay times. Direct and a few indirect reflections at
; the walls of the oom
idelay1   =         0.070*isize
idelay2   =         0.074*isize
idelay3   =         0.081*isize
idelay4   =         0.087*isize
idelay5   =         0.092*isize
idelay6   =         0.104*isize
idelay7   =         0.102*isize
idelay8   =         0.118*isize
idelay9   =         0.120*isize
idelay10  =         0.148*isize

; clear old reverb out. The old values are used for the feedback
; (reflectivity)
aleftold  init      0
arightold init      0

; Parametric equalizer used to simulate room cutoff frequency
alastl    pareq     aleftold, icutoff, ampdb(iamount), sqrt(.5), 1

; input from left global reverb channel
ain       =         gahalll+irefl*alastl

; A lot of delays... (60)
adel1     delay     ain, idelay1
adel2     delay     ain, idelay1*(1-0.21242*idiff)
adel3     delay     ain, idelay1*(1-0.11273*idiff)
adel4     delay     ain, idelay1*(1-0.03927*idiff)
adel5     delay     ain, idelay1+(idelay2-idelay1)*0.11091*idiff
adel6     delay     ain, idelay1+(idelay2-idelay1)*0.24627*idiff

adelayed  =         adel1 + 0.9*adel2 + 0.95*adel3 + 0.85*adel4+ 0.85*adel5 + 0.8*adel6
ifact     =         5.8

adel7     delay     ain, idelay2
adel8     delay     ain, idelay2-(idelay2-idelay1)*0.86445*idiff
adel9     delay     ain, idelay2-(idelay2-idelay1)*0.48500*idiff
adel10    delay     ain, idelay2+(idelay3-idelay2)*0.10407*idiff
adel11    delay     ain, idelay2+(idelay3-idelay2)*0.60050*idiff
adel12    delay     ain, idelay2+(idelay3-idelay2)*0.74800*idiff

adelayed  =         adelayed + 0.8*adel7 + 0.86*adel8 + 0.82*adel9 + 0.75*adel10 + 0.78*adel11 + 0.73*adel12
ifact     =         ifact + 4.74

adel13    delay     ain, idelay3
adel14    delay     ain, idelay3-(idelay3-idelay2)*0.749063*idiff
adel15    delay     ain, idelay3-(idelay3-idelay2)*0.566399*idiff
adel16    delay     ain, idelay3+(idelay4-idelay3)*0.277363*idiff
adel17    delay     ain, idelay3+(idelay4-idelay3)*0.689000*idiff
adel18    delay     ain, idelay3+(idelay4-idelay3)*0.895003*idiff

adelayed  =         adelayed + 0.74*adel13 + 0.66*adel14 + 0.65*adel15 + 0.78*adel16 + 0.67*adel17 + 0.6*adel18
ifact     =         ifact + 4.10

adel19    delay     ain, idelay4
adel20    delay     ain, idelay4-(idelay4-idelay3)*0.391666*idiff
adel21    delay     ain, idelay4-(idelay4-idelay3)*0.401646*idiff
adel22    delay     ain, idelay4+(idelay5-idelay4)*0.151369*idiff
adel23    delay     ain, idelay4+(idelay5-idelay4)*0.691636*idiff
adel24    delay     ain, idelay4+(idelay5-idelay4)*0.737666*idiff

adelayed  =         adelayed + 0.64*adel19 + 0.61*adel20 + 0.59*adel21 + 0.55*adel22 + 0.63*adel23 + 0.6*adel24
ifact     =         ifact + 3.62

adel25    delay     ain, idelay5
adel26    delay     ain, idelay5-(idelay5-idelay4)*0.990076*idiff
adel27    delay     ain, idelay5-(idelay5-idelay4)*0.692245*idiff
adel28    delay     ain, idelay5-(idelay5-idelay4)*0.492245*idiff
adel29    delay     ain, idelay5+(idelay6-idelay5)*0.592245*idiff
adel30    delay     ain, idelay5+(idelay6-idelay5)*0.792245*idiff

adelayed  =         adelayed + 0.6*adel25 + 0.65*adel26 + 0.57*adel27 + 0.68*adel28 + 0.55*adel29 + 0.53*adel30
ifact     =         ifact + 3.58

adel31    delay     ain, idelay6
adel32    delay     ain, idelay6-(idelay6-idelay5)*0.790076*idiff
adel33    delay     ain, idelay6-(idelay6-idelay5)*0.592245*idiff
adel34    delay     ain, idelay6+(idelay7-idelay6)*0.292245*idiff
adel35    delay     ain, idelay6+(idelay7-idelay6)*0.892245*idiff

adelayed  =         adelayed + 0.55*adel31 + 0.54*adel32 + 0.48*adel33+ 0.47*adel34 + 0.46*adel35
ifact     =         ifact + 2.5

adel36    delay     ain, idelay7
adel37    delay     ain, idelay7-(idelay7-idelay6)*0.290076*idiff
adel38    delay     ain, idelay7-(idelay7-idelay6)*0.592245*idiff
adel39    delay     ain, idelay7+(idelay8-idelay7)*0.592245*idiff
adel40    delay     ain, idelay7+(idelay8-idelay7)*0.592245*idiff

adelayed  =         adelayed + 0.5*adel36 + 0.49*adel37 + 0.41*adel38+ 0.43*adel39 + 0.4*adel40
ifact     =         ifact + 2.23

adel41    delay     ain, idelay8
adel42    delay     ain, idelay8-(idelay8-idelay7)*0.290076*idiff
adel43    delay     ain, idelay8-(idelay8-idelay7)*0.592245*idiff
adel44    delay     ain, idelay8+(idelay9-idelay8)*0.592245*idiff
adel45    delay     ain, idelay8+(idelay9-idelay8)*0.592245*idiff
adel46    delay     ain, idelay8+(idelay9-idelay8)*0.592245*idiff

adelayed  =         adelayed + 0.4*adel41 + 0.39*adel42 + 0.35*adel43+ 0.38*adel44 + 0.3*adel45 + 0.36*adel46
ifact     =         ifact + 2.18

adel47    delay     ain, idelay9
adel48    delay     ain, idelay9-(idelay9-idelay8)*0.290076*idiff
adel49    delay     ain, idelay9-(idelay9-idelay8)*0.592245*idiff
adel50    delay     ain, idelay9-(idelay9-idelay8)*0.592245*idiff
adel51    delay     ain, idelay9*(1+0.292245*idiff)
adel52    delay     ain, idelay9*(1+0.592245*idiff)
adel53    delay     ain, idelay9*(1+0.892245*idiff)
adel54    delay     ain, idelay9*(1+1.392245*idiff)

adelayed  =         adelayed + 0.35*adel47 + 0.31*adel48 + 0.3*adel49+ 0.28*adel50 + 0.25*adel51 + 0.21*adel52 + 0.27*adel53+ 0.18*adel54
ifact     =         ifact + 2.15

; scale to have unity gain (is this correct ?)
areverbleft =         adelayed/ifact
aleftold  =         areverbleft

; The same procedure for the right channel
; Parametric equalizer used to simulate room cutoff
alastr    pareq     arightold, icutoff, ampdb(iamount), sqrt(.5), 1

; input from left global reverb channel
ain2      =         gahallr+irefl*alastr

adel1     delay     ain2, idelay1
adel2     delay     ain2, idelay1*(1-0.31242*idiff)
adel3     delay     ain2, idelay1*(1-0.21273*idiff)
adel4     delay     ain2, idelay1*(1-0.11117*idiff)
adel5     delay     ain2, idelay1+(idelay2-idelay1)*0.11091*idiff
adel6     delay     ain2, idelay1+(idelay2-idelay1)*0.18627*idiff

adelayed  =         adel1 + 0.9*adel2 + 0.95*adel3 + 0.8*adel4+ 0.85*adel5 + 0.8*adel6
ifact     =         5.3

adel7     delay     ain2, idelay2
adel8     delay     ain2, idelay2-(idelay2-idelay1)*0.95445*idiff
adel9     delay     ain2, idelay2-(idelay2-idelay1)*0.57500*idiff
adel10    delay     ain2, idelay2+(idelay3-idelay2)*0.21407*idiff
adel11    delay     ain2, idelay2+(idelay3-idelay2)*0.30050*idiff
adel12    delay     ain2, idelay2+(idelay3-idelay2)*0.54800*idiff

adelayed  =         adelayed + 0.8*adel7 + 0.86*adel8 + 0.82*adel9 + 0.75*adel10 + 0.78*adel11 + 0.73*adel12
ifact     =         ifact + 4.74

adel13    delay     ain2, idelay3
adel14    delay     ain2, idelay3-(idelay3-idelay2)*0.849063*idiff
adel15    delay     ain2, idelay3-(idelay3-idelay2)*0.766399*idiff
adel16    delay     ain2, idelay3+(idelay4-idelay3)*0.377363*idiff
adel17    delay     ain2, idelay3+(idelay4-idelay3)*0.689000*idiff
adel18    delay     ain2, idelay3+(idelay4-idelay3)*0.795003*idiff

adelayed  =         adelayed + 0.8*adel13 + 0.66*adel14 + 0.65*adel15 + 0.78*adel16 + 0.67*adel17 + 0.6*adel18
ifact     =         ifact + 4.16

adel19    delay     ain2, idelay4
adel20    delay     ain2, idelay4-(idelay4-idelay3)*0.891666*idiff
adel21    delay     ain2, idelay4-(idelay4-idelay3)*0.501646*idiff
adel22    delay     ain2, idelay4+(idelay5-idelay4)*0.251369*idiff
adel23    delay     ain2, idelay4+(idelay5-idelay4)*0.491636*idiff
adel24    delay     ain2, idelay4+(idelay5-idelay4)*0.937666*idiff

adelayed  =         adelayed + 0.64*adel19 + 0.61*adel20 + 0.59*adel21 + 0.55*adel22 + 0.63*adel23 + 0.6*adel24
ifact     =         ifact + 3.62

adel25    delay     ain2, idelay5
adel26    delay     ain2, idelay5-(idelay5-idelay4)*0.590076*idiff
adel27    delay     ain2, idelay5-(idelay5-idelay4)*0.292245*idiff
adel28    delay     ain2, idelay5-(idelay5-idelay4)*0.192245*idiff
adel29    delay     ain2, idelay5+(idelay6-idelay5)*0.292245*idiff
adel30    delay     ain2, idelay5+(idelay6-idelay5)*0.892245*idiff

adelayed  =         adelayed + 0.6*adel25 + 0.65*adel26 + 0.57*adel27 + 0.58*adel28 + 0.65*adel29 + 0.53*adel30
ifact     =         ifact + 3.58

adel31    delay     ain2, idelay6
adel32    delay     ain2, idelay6-(idelay6-idelay5)*0.870076*idiff
adel33    delay     ain2, idelay6-(idelay6-idelay5)*0.652245*idiff
adel34    delay     ain2, idelay6+(idelay7-idelay6)*0.132245*idiff
adel35    delay     ain2, idelay6+(idelay7-idelay6)*0.692245*idiff

adelayed  =         adelayed + 0.55*adel31 + 0.54*adel32 + 0.48*adel33+ 0.47*adel34 + 0.46*adel35
ifact     =         ifact + 2.5

adel36    delay     ain2, idelay7
adel37    delay     ain2, idelay7-(idelay7-idelay6)*0.880076*idiff
adel38    delay     ain2, idelay7-(idelay7-idelay6)*0.432245*idiff
adel39    delay     ain2, idelay7+(idelay8-idelay7)*0.352245*idiff
adel40    delay     ain2, idelay7+(idelay8-idelay7)*0.452245*idiff

adelayed  =         adelayed + 0.5*adel36 + 0.49*adel37 + 0.41*adel38+ 0.43*adel39 + 0.4*adel40
ifact     =         ifact + 2.23

adel41    delay     ain2, idelay8
adel42    delay     ain2, idelay8-(idelay8-idelay7)*0.690076*idiff
adel43    delay     ain2, idelay8-(idelay8-idelay7)*0.392245*idiff
adel44    delay     ain2, idelay8+(idelay9-idelay8)*0.292245*idiff
adel45    delay     ain2, idelay8+(idelay9-idelay8)*0.492245*idiff
adel46    delay     ain2, idelay8+(idelay9-idelay8)*0.992245*idiff

adelayed  =         adelayed + 0.3*adel41 + 0.31*adel42 + 0.35*adel43+ 0.38*adel44 + 0.3*adel45 + 0.36*adel46
ifact     =         ifact + 2

adel47    delay     ain2, idelay9
adel48    delay     ain2, idelay9-(idelay9-idelay8)*0.490076*idiff
adel49    delay     ain2, idelay9-(idelay9-idelay8)*0.692245*idiff
adel50    delay     ain2, idelay9-(idelay9-idelay8)*0.292245*idiff
adel51    delay     ain2, idelay9*(1+0.192245*idiff)
adel52    delay     ain2, idelay9*(1+0.392245*idiff)
adel53    delay     ain2, idelay9*(1+0.802245*idiff)
adel54    delay     ain2, idelay9*(1+1.192245*idiff)

adelayed  =         adelayed + 0.35*adel47 + 0.31*adel48 + 0.3*adel49+ 0.28*adel50 + 0.25*adel51 + 0.31*adel52 + 0.27*adel53+ 0.18*adel54
ifact     =         ifact + 2.25

areverbright =         adelayed/ifact
arightold =         areverbright

; Add to global Mixer bus
galeft    =         galeft  + igain*areverbleft
garight   =         garight + igain*areverbright

; reset global hall variable
gahalll   =         0
gahallr   =         0
          endin

          instr     99
; Instrument:             Mixer / Equalizer / Compressor
; Author:                 Thomas Huber
; Email: /
; Last change:            15.5.99
; Principle:
; Equalize and compress the output from the global mixer bus and
; output to disk.
; Sound:
; Equalizer not used in this song. Compressor is very nice.
; The attack and decay times of the compressor can be set via
; parameters.
; It might be necessary to use the Equalizer if you burn the
; song on a CD because of the deemphasis in CD players. The
; deemphasis attenuates high frequencies, so we should amplify
; the high frequencies here.

; get attack & decay times
iattack   =         p4                                     ; compressor attack time [s]
irelease  =         p5                                     ; compressor release time [s]
iattack   =         (iattack  < 0.001 ? 0.001 : iattack )
irelease  =         (irelease < 0.001 ? 0.001 : irelease)

; reset old audio level. Used to calculate if the
; amplitude is rising or falling
koldlevel init      0

; Equalizer
; Boost high frequencies above 4 kHz
; aoutleft       pareq galeft, 4000, ampdb(+3), sqrt(.5), 2
; aoutright      pareq garight, 4000, ampdb(+3), sqrt(.5), 2

; Input to compressor unit
aoutleft  =         galeft
aoutright =         garight

; Take the average of the two channels
amono     =         (aoutleft + aoutright)/2

; klevel: 0-32000
klevel    rms       amono

; Different reaction times of the compressor in
; rising and in falling amplitude cases
          if (klevel < koldlevel) goto down                ;
; compressor attack time
kstep     =         iattack
          goto skip
down:
; compressor release time
kstep     =         irelease
skip:
koldlevel =         klevel
; look up gain factor for corresponding amplitude level
; The values in the tables are scale by 1/10
kcomp     tablei    (klevel/10), 10
; integrate gain factor
kcompression portk     kcomp, kstep

; Scale output by compression factor and output to speaker
          outs      (aoutleft*kcompression)/40454, (aoutright*kcompression)/40454

; reset mixer bus
galeft    =         0
garight   =         0
          endin
</CsInstruments>
<CsScore>
; Song name: Grooving Night
; Tempo: 103 bpm
; Duration: 8 min 46 s
; Composer: Thomas Huber
; Email: /
; Last changed: 16.5.99

; Tables
f 1 0 8192 10 1  ; Sinus
f 2 0 256 7 0 128 1 0 -1 128 0  ; Sawtooth
f 3 0 256 5 0.001 255 1  ; Exponential

; Compressor lookup table
; Amplitudes on x-axis, gain factors on y axis
; Note that amplitudes are scaled by 1/10
; Amplitude: Gain factor
;  0-1000: 1.2     don't compress small levels
;  1000-19000    1.2...0.75  decrease gain with increasing amplitude (compress)
;  19000-39000 0.75..0.45  stronger compression for high levels
; The table goes above 3200 because the table length has to be a power
; of two.
f 10 0 8192 7 1.2 100 1.2 1800 0.75 2000 0.45 1100 0.4 3192 0.4

; Effects & Processors
; Hall Unit
;  Parameters:       Roomsize   Diffusion  Reflectivity Cutoff  Amount Gain
i 98 0.00 526 1.8 0.45 0.95 600 -8 11

; Mixer/Compressor
; Parameters: Attack Release (compressor timings)
i 99 0.00 526 0.05 0.5

; the controllers of the MIDI file
i 900 0       .01 4 83 0
i 900 0.388   .01 2 16 37
i 900 0.388   .01 2 17 26
i 900 0.388   .01 2 18 23
i 900 0.388   .01 2 71 72
i 900 0.388   .01 2 71 75
i 900 0.388   .01 2 71 79
i 900 0.388   .01 2 71 76
i 900 0.388   .01 2 71 73
i 900 0.388   .01 2 72 11
i 900 0.388   .01 2 72 14
i 900 0.388   .01 2 72 18
i 900 0.388   .01 2 72 14
i 900 0.388   .01 2 74 68
i 900 0.388   .01 2 74 65
i 900 0.388   .01 2 74 60
i 900 0.388   .01 2 74 63
i 900 0.388   .01 2 74 66
i 900 0.388   .01 2 75 12
i 900 0.388   .01 2 75 15
i 900 0.388   .01 2 75 12
i 900 0.388   .01 2 76 23
i 900 0.388   .01 2 76 19
i 900 0.388   .01 2 76 22
i 900 0.388   .01 2 76 26
i 900 0.388   .01 2 77 87
i 900 0.388   .01 2 77 84
i 900 0.388   .01 2 77 81
i 900 0.388   .01 2 77 85
i 900 0.388   .01 2 78 13
i 900 0.388   .01 2 78 10
i 900 0.388   .01 2 78 7
i 900 0.388   .01 2 78 10
i 900 0.388   .01 2 78 13
i 900 0.388   .01 2 80 60
i 900 0.388   .01 2 80 55
i 900 0.388   .01 2 80 52
i 900 0.388   .01 2 80 56
i 900 0.388   .01 2 80 59
i 900 0.388   .01 2 81 69
i 900 0.388   .01 2 81 64
i 900 0.388   .01 2 81 59
i 900 0.388   .01 2 81 56
i 900 0.388   .01 2 81 61
i 900 0.388   .01 2 81 65
i 900 0.388   .01 2 82 81
i 900 0.388   .01 2 82 76
i 900 0.388   .01 2 82 73
i 900 0.388   .01 2 82 76
i 900 0.388   .01 2 83 59
i 900 0.388   .01 2 83 55
i 900 0.388   .01 2 83 51
i 900 0.388   .01 2 83 48
i 900 0.388   .01 2 83 52
i 900 0.388   .01 2 83 56
i 900 0.388   .01 2 83 59
i 900 0.631   .01 3 17 24
i 900 0.631   .01 3 18 60
i 900 0.631   .01 3 19 80
i 900 0.631   .01 3 71 67
i 900 0.631   .01 3 71 64
i 900 0.631   .01 3 71 60
i 900 0.631   .01 3 71 63
i 900 0.631   .01 3 71 67
i 900 0.631   .01 3 72 5
i 900 0.631   .01 3 72 8
i 900 0.631   .01 3 72 12
i 900 0.631   .01 3 72 16
i 900 0.631   .01 3 72 13
i 900 0.631   .01 3 72 10
i 900 0.631   .01 3 73 6
i 900 0.631   .01 3 73 12
i 900 0.631   .01 3 73 16
i 900 0.631   .01 3 73 11
i 900 0.631   .01 3 73 7
i 900 0.631   .01 3 73 1
i 900 0.631   .01 3 74 52
i 900 0.631   .01 3 74 56
i 900 0.631   .01 3 74 59
i 900 0.631   .01 3 74 62
i 900 0.631   .01 3 74 59
i 900 0.631   .01 3 76 46
i 900 0.631   .01 3 76 52
i 900 0.631   .01 3 76 56
i 900 0.631   .01 3 76 60
i 900 0.631   .01 3 76 55
i 900 0.631   .01 3 76 52
i 900 0.631   .01 3 77 37
i 900 0.631   .01 3 77 34
i 900 0.631   .01 3 77 31
i 900 0.631   .01 3 77 34
i 900 0.631   .01 3 77 29
i 900 0.631   .01 3 77 24
i 900 0.631   .01 3 77 20
i 900 0.631   .01 3 77 16
i 900 0.631   .01 3 77 13
i 900 0.631   .01 3 77 17
i 900 0.631   .01 3 77 20
i 900 0.631   .01 3 78 2
i 900 0.631   .01 3 78 5
i 900 0.631   .01 3 78 9
i 900 0.631   .01 3 78 6
i 900 0.631   .01 3 78 9
i 900 0.631   .01 3 78 13
i 900 0.631   .01 3 80 48
i 900 0.631   .01 3 80 52
i 900 0.631   .01 3 80 56
i 900 0.631   .01 3 80 60
i 900 0.631   .01 3 80 55
i 900 0.631   .01 3 80 52
i 900 0.631   .01 3 81 3
i 900 0.631   .01 3 81 6
i 900 0.631   .01 3 81 9
i 900 0.631   .01 3 81 12
i 900 0.631   .01 3 81 9
i 900 0.631   .01 3 81 5
i 900 0.631   .01 3 81 2
i 900 0.631   .01 3 82 102
i 900 0.631   .01 3 82 99
i 900 0.631   .01 3 82 96
i 900 0.631   .01 3 82 99
i 900 0.631   .01 3 82 95
i 900 0.631   .01 3 82 0
i 900 0.631   .01 3 83 80
i 900 0.631   .01 3 83 83
i 900 0.631   .01 3 83 86
i 900 0.631   .01 3 83 82
i 900 0.631   .01 3 83 78
i 900 0.631   .01 3 83 73
i 900 0.631   .01 3 83 70
i 900 0.631   .01 3 83 67
i 900 0.825   .01 1 16 127
i 900 0.825   .01 1 17 12
i 900 0.825   .01 1 18 27
i 900 0.825   .01 1 19 127
i 900 0.825   .01 1 74 124
i 900 0.825   .01 1 74 119
i 900 0.825   .01 1 74 127
i 900 0.825   .01 1 77 92
i 900 0.825   .01 1 77 96
i 900 0.825   .01 1 77 93
i 900 0.825   .01 1 82 10
i 900 0.825   .01 1 82 20
i 900 0.825   .01 1 82 27
i 900 0.825   .01 1 82 32
i 900 0.825   .01 1 82 36
i 900 0.825   .01 1 82 39
i 900 0.825   .01 1 83 121
i 900 0.825   .01 1 83 113
i 900 0.825   .01 1 83 110
i 900 0.825   .01 1 83 115
i 900 0.825   .01 1 83 127
i 900 1.807   .01 4 16 46
i 900 1.807   .01 4 17 0
i 900 1.807   .01 4 18 63
i 900 1.807   .01 4 19 26
i 900 1.807   .01 4 71 125
i 900 1.807   .01 4 71 122
i 900 1.807   .01 4 71 119
i 900 1.807   .01 4 71 115
i 900 1.807   .01 4 71 112
i 900 1.807   .01 4 71 108
i 900 1.807   .01 4 71 104
i 900 1.807   .01 4 71 101
i 900 1.807   .01 4 71 97
i 900 1.807   .01 4 71 94
i 900 1.807   .01 4 71 91
i 900 1.807   .01 4 71 95
i 900 1.807   .01 4 71 99
i 900 1.807   .01 4 71 105
i 900 1.807   .01 4 71 111
i 900 1.807   .01 4 71 115
i 900 1.807   .01 4 71 119
i 900 1.807   .01 4 71 123
i 900 1.807   .01 4 71 126
i 900 1.807   .01 4 71 123
i 900 1.807   .01 4 71 120
i 900 1.807   .01 4 71 116
i 900 1.807   .01 4 71 113
i 900 1.807   .01 4 71 109
i 900 1.807   .01 4 71 106
i 900 1.807   .01 4 71 103
i 900 1.807   .01 4 71 100
i 900 1.807   .01 4 71 97
i 900 1.807   .01 4 71 94
i 900 1.807   .01 4 71 100
i 900 1.807   .01 4 71 103
i 900 1.807   .01 4 71 108
i 900 1.807   .01 4 71 112
i 900 1.807   .01 4 71 115
i 900 1.807   .01 4 71 119
i 900 1.807   .01 4 71 122
i 900 1.807   .01 4 71 125
i 900 1.807   .01 4 71 121
i 900 1.807   .01 4 71 118
i 900 1.807   .01 4 71 115
i 900 1.807   .01 4 71 112
i 900 1.807   .01 4 71 109
i 900 1.807   .01 4 71 106
i 900 1.807   .01 4 72 85
i 900 1.807   .01 4 72 77
i 900 1.807   .01 4 72 67
i 900 1.807   .01 4 72 59
i 900 1.807   .01 4 72 50
i 900 1.807   .01 4 72 45
i 900 1.807   .01 4 72 41
i 900 1.807   .01 4 72 38
i 900 1.807   .01 4 72 35
i 900 1.807   .01 4 73 5
i 900 1.807   .01 4 73 8
i 900 1.807   .01 4 73 4
i 900 1.807   .01 4 73 0
i 900 1.807   .01 4 74 118
i 900 1.807   .01 4 74 114
i 900 1.807   .01 4 74 109
i 900 1.807   .01 4 74 104
i 900 1.807   .01 4 74 96
i 900 1.807   .01 4 74 90
i 900 1.807   .01 4 74 97
i 900 1.807   .01 4 74 102
i 900 1.807   .01 4 74 107
i 900 1.807   .01 4 74 110
i 900 1.807   .01 4 74 106
i 900 1.807   .01 4 74 103
i 900 1.807   .01 4 75 2
i 900 1.807   .01 4 75 5
i 900 1.807   .01 4 75 10
i 900 1.807   .01 4 75 13
i 900 1.807   .01 4 75 17
i 900 1.807   .01 4 75 20
i 900 1.807   .01 4 75 23
i 900 1.807   .01 4 75 26
i 900 1.807   .01 4 75 31
i 900 1.807   .01 4 75 34
i 900 1.807   .01 4 75 39
i 900 1.807   .01 4 75 43
i 900 1.807   .01 4 75 46
i 900 1.807   .01 4 75 50
i 900 1.807   .01 4 75 53
i 900 1.807   .01 4 75 56
i 900 1.807   .01 4 75 59
i 900 1.807   .01 4 75 63
i 900 1.807   .01 4 75 69
i 900 1.807   .01 4 75 72
i 900 1.807   .01 4 75 76
i 900 1.807   .01 4 75 80
i 900 1.807   .01 4 75 83
i 900 1.807   .01 4 75 86
i 900 1.807   .01 4 75 89
i 900 1.807   .01 4 75 85
i 900 1.807   .01 4 75 79
i 900 1.807   .01 4 75 74
i 900 1.807   .01 4 75 70
i 900 1.807   .01 4 75 67
i 900 1.807   .01 4 75 64
i 900 1.807   .01 4 75 61
i 900 1.807   .01 4 75 56
i 900 1.807   .01 4 75 52
i 900 1.807   .01 4 75 48
i 900 1.807   .01 4 75 44
i 900 1.807   .01 4 75 41
i 900 1.807   .01 4 75 38
i 900 1.807   .01 4 75 35
i 900 1.807   .01 4 75 32
i 900 1.807   .01 4 75 29
i 900 1.807   .01 4 75 26
i 900 1.807   .01 4 75 22
i 900 1.807   .01 4 75 18
i 900 1.807   .01 4 75 22
i 900 1.807   .01 4 75 26
i 900 1.807   .01 4 75 30
i 900 1.807   .01 4 75 34
i 900 1.807   .01 4 75 39
i 900 1.807   .01 4 75 44
i 900 1.807   .01 4 75 52
i 900 1.807   .01 4 75 59
i 900 1.807   .01 4 75 66
i 900 1.807   .01 4 75 73
i 900 1.807   .01 4 75 79
i 900 1.807   .01 4 75 85
i 900 1.807   .01 4 75 89
i 900 1.807   .01 4 75 92
i 900 1.807   .01 4 75 95
i 900 1.807   .01 4 75 98
i 900 1.807   .01 4 75 101
i 900 1.807   .01 4 75 104
i 900 1.807   .01 4 75 107
i 900 1.807   .01 4 75 111
i 900 1.807   .01 4 75 114
i 900 1.807   .01 4 75 118
i 900 1.807   .01 4 75 121
i 900 1.807   .01 4 75 124
i 900 1.807   .01 4 75 127
i 900 1.807   .01 4 75 122
i 900 1.807   .01 4 75 117
i 900 1.807   .01 4 75 110
i 900 1.807   .01 4 75 102
i 900 1.807   .01 4 75 93
i 900 1.807   .01 4 75 84
i 900 1.807   .01 4 75 74
i 900 1.807   .01 4 75 65
i 900 1.807   .01 4 75 56
i 900 1.807   .01 4 75 48
i 900 1.807   .01 4 75 42
i 900 1.807   .01 4 75 37
i 900 1.807   .01 4 75 33
i 900 1.807   .01 4 75 29
i 900 1.807   .01 4 75 23
i 900 1.807   .01 4 75 18
i 900 1.807   .01 4 75 14
i 900 1.807   .01 4 75 11
i 900 1.807   .01 4 75 8
i 900 1.807   .01 4 75 5
i 900 1.807   .01 4 77 85
i 900 1.807   .01 4 77 80
i 900 1.807   .01 4 77 73
i 900 1.807   .01 4 77 67
i 900 1.807   .01 4 77 72
i 900 1.807   .01 4 77 77
i 900 1.807   .01 4 77 82
i 900 1.807   .01 4 77 85
i 900 1.807   .01 4 77 89
i 900 1.807   .01 4 77 92
i 900 1.807   .01 4 77 96
i 900 1.807   .01 4 77 99
i 900 1.807   .01 4 77 93
i 900 1.807   .01 4 77 88
i 900 1.807   .01 4 77 85
i 900 1.807   .01 4 77 88
i 900 1.807   .01 4 77 91
i 900 1.807   .01 4 77 94
i 900 1.807   .01 4 78 56
i 900 1.807   .01 4 78 52
i 900 1.807   .01 4 78 46
i 900 1.807   .01 4 78 40
i 900 1.807   .01 4 78 37
i 900 1.807   .01 4 78 33
i 900 1.807   .01 4 78 30
i 900 1.807   .01 4 80 46
i 900 1.807   .01 4 80 49
i 900 1.807   .01 4 80 56
i 900 1.807   .01 4 80 62
i 900 1.807   .01 4 80 67
i 900 1.807   .01 4 80 62
i 900 1.807   .01 4 80 59
i 900 1.807   .01 4 80 62
i 900 1.807   .01 4 80 65
i 900 1.807   .01 4 80 68
i 900 1.807   .01 4 80 72
i 900 1.807   .01 4 80 76
i 900 1.807   .01 4 80 79
i 900 1.807   .01 4 80 82
i 900 1.807   .01 4 80 85
i 900 1.807   .01 4 80 88
i 900 1.807   .01 4 80 91
i 900 1.807   .01 4 80 95
i 900 1.807   .01 4 80 98
i 900 1.807   .01 4 80 101
i 900 1.807   .01 4 80 105
i 900 1.807   .01 4 80 108
i 900 1.807   .01 4 80 111
i 900 1.807   .01 4 80 116
i 900 1.807   .01 4 80 119
i 900 1.807   .01 4 80 125
i 900 1.807   .01 4 80 120
i 900 1.807   .01 4 80 113
i 900 1.807   .01 4 80 106
i 900 1.807   .01 4 80 98
i 900 1.807   .01 4 80 91
i 900 1.807   .01 4 80 86
i 900 1.807   .01 4 80 82
i 900 1.807   .01 4 80 79
i 900 1.807   .01 4 80 76
i 900 1.807   .01 4 80 73
i 900 1.807   .01 4 80 70
i 900 1.807   .01 4 80 65
i 900 1.807   .01 4 80 62
i 900 1.807   .01 4 80 58
i 900 1.807   .01 4 80 55
i 900 1.807   .01 4 80 52
i 900 1.807   .01 4 80 49
i 900 1.807   .01 4 80 52
i 900 1.807   .01 4 80 55
i 900 1.807   .01 4 80 58
i 900 1.807   .01 4 80 61
i 900 1.807   .01 4 81 105
i 900 1.807   .01 4 81 102
i 900 1.807   .01 4 81 99
i 900 1.807   .01 4 81 96
i 900 1.807   .01 4 81 92
i 900 1.807   .01 4 81 97
i 900 1.807   .01 4 81 102
i 900 1.807   .01 4 81 109
i 900 1.807   .01 4 81 117
i 900 1.807   .01 4 81 127
i 900 1.807   .01 4 81 124
i 900 1.807   .01 4 81 119
i 900 1.807   .01 4 82 73
i 900 1.807   .01 4 82 67
i 900 1.807   .01 4 82 63
i 900 1.807   .01 4 82 60
i 900 1.807   .01 4 82 56
i 900 1.807   .01 4 82 53
i 900 1.807   .01 4 82 50
i 900 1.807   .01 4 82 47
i 900 1.807   .01 4 82 44
i 900 1.807   .01 4 82 41
i 900 2.87    .01 2 74 55
i 900 3.172   .01 2 74 58
i 900 3.674   .01 2 74 61
i 900 3.897   .01 2 74 64
i 900 4.199   .01 2 74 67
i 900 4.664   .01 2 74 70
i 900 5.104   .01 2 74 73
i 900 5.606   .01 2 74 76
i 900 5.867   .01 2 74 79
i 900 6.108   .01 2 74 82
i 900 6.33    .01 2 74 85
i 900 6.631   .01 2 74 88
i 900 6.893   .01 2 74 91
i 900 7.176   .01 2 74 94
i 900 7.519   .01 2 74 97
i 900 7.839   .01 2 74 100
i 900 8.141   .01 2 74 103
i 900 8.363   .01 2 74 106
i 900 8.745   .01 2 74 109
i 900 9.108   .01 2 74 112
i 900 9.268   .01 2 74 115
i 900 9.57    .01 2 74 118
i 900 9.954   .01 2 74 115
i 900 10.093  .01 2 74 112
i 900 10.195  .01 2 74 109
i 900 10.336  .01 2 74 106
i 900 10.438  .01 2 74 103
i 900 10.517  .01 2 74 100
i 900 10.598  .01 2 74 97
i 900 10.678  .01 2 74 94
i 900 10.779  .01 2 74 91
i 900 10.881  .01 4 83 1
i 900 10.9    .01 2 74 88
i 900 11.081  .01 2 74 85
i 900 11.165  .01 2 74 82
i 900 11.248  .01 2 74 79
i 900 11.285  .01 2 74 76
i 900 11.318  .01 4 83 4
i 900 11.346  .01 2 74 73
i 900 11.426  .01 2 74 70
i 900 11.65   .01 4 74 80
i 900 11.755  .01 4 83 7
i 900 12.087  .01 4 74 82
i 900 12.191  .01 2 74 55
i 900 12.192  .01 4 83 10
i 900 12.493  .01 2 74 58
i 900 12.524  .01 4 74 84
i 900 12.629  .01 4 83 13
i 900 12.92   .01 4 83 16
i 900 12.961  .01 4 74 86
i 900 12.994  .01 2 74 61
i 900 13.217  .01 2 74 64
i 900 13.357  .01 4 83 19
i 900 13.398  .01 4 74 88
i 900 13.519  .01 2 74 67
i 900 13.794  .01 4 83 22
i 900 13.835  .01 4 74 90
i 900 13.984  .01 2 74 70
i 900 14.231  .01 4 83 25
i 900 14.272  .01 4 74 92
i 900 14.425  .01 2 74 73
i 900 14.667  .01 4 83 28
i 900 14.709  .01 4 74 94
i 900 14.926  .01 2 74 76
i 900 15.104  .01 4 83 32
i 900 15.146  .01 4 74 96
i 900 15.187  .01 2 74 79
i 900 15.428  .01 2 74 82
i 900 15.541  .01 4 83 35
i 900 15.65   .01 2 74 85
i 900 15.728  .01 4 74 99
i 900 15.951  .01 2 74 88
i 900 15.978  .01 4 83 38
i 900 16.165  .01 4 74 101
i 900 16.214  .01 2 74 91
i 900 16.415  .01 4 83 41
i 900 16.496  .01 2 74 94
i 900 16.602  .01 4 74 103
i 900 16.84   .01 2 74 97
i 900 16.852  .01 4 83 44
i 900 17.159  .01 2 74 100
i 900 17.184  .01 4 74 106
i 900 17.289  .01 4 83 48
i 900 17.461  .01 2 74 103
i 900 17.621  .01 4 74 108
i 900 17.683  .01 2 74 106
i 900 17.726  .01 4 83 51
i 900 18.058  .01 4 74 110
i 900 18.066  .01 2 74 109
i 900 18.163  .01 4 83 54
i 900 18.428  .01 2 74 112
i 900 18.495  .01 4 74 112
i 900 18.589  .01 2 74 115
i 900 18.6    .01 4 83 57
i 900 18.891  .01 2 74 118
i 900 19.036  .01 4 83 60
i 900 19.078  .01 4 74 115
i 900 19.274  .01 2 74 115
i 900 19.296  .01 5 16 85
i 900 19.296  .01 5 18 71
i 900 19.296  .01 5 72 31
i 900 19.296  .01 5 72 34
i 900 19.296  .01 5 72 37
i 900 19.296  .01 5 72 32
i 900 19.296  .01 5 72 29
i 900 19.296  .01 5 74 124
i 900 19.296  .01 5 74 121
i 900 19.296  .01 5 74 118
i 900 19.296  .01 5 74 121
i 900 19.296  .01 5 74 124
i 900 19.296  .01 5 75 54
i 900 19.296  .01 5 75 49
i 900 19.296  .01 5 75 45
i 900 19.296  .01 5 76 41
i 900 19.296  .01 5 76 45
i 900 19.296  .01 5 76 49
i 900 19.296  .01 5 76 45
i 900 19.296  .01 5 76 42
i 900 19.296  .01 5 77 85
i 900 19.296  .01 5 77 88
i 900 19.296  .01 5 77 91
i 900 19.296  .01 5 77 94
i 900 19.296  .01 5 77 91
i 900 19.296  .01 5 77 88
i 900 19.296  .01 5 80 69
i 900 19.296  .01 5 80 66
i 900 19.296  .01 5 80 63
i 900 19.296  .01 5 80 67
i 900 19.296  .01 5 80 71
i 900 19.296  .01 5 82 87
i 900 19.296  .01 5 82 84
i 900 19.296  .01 5 82 81
i 900 19.296  .01 5 82 77
i 900 19.296  .01 5 82 80
i 900 19.296  .01 5 82 83
i 900 19.296  .01 5 83 4
i 900 19.296  .01 5 83 8
i 900 19.325  .01 4 83 63
i 900 19.414  .01 2 74 112
i 900 19.515  .01 4 74 117
i 900 19.516  .01 2 74 109
i 900 19.657  .01 2 74 106
i 900 19.758  .01 2 74 103
i 900 19.837  .01 2 74 100
i 900 19.919  .01 2 74 97
i 900 19.945  .01 4 74 118
i 900 19.999  .01 2 74 94
i 900 20.1    .01 2 74 91
i 900 20.221  .01 2 74 88
i 900 20.306  .01 4 74 115
i 900 20.402  .01 2 74 85
i 900 20.485  .01 2 74 82
i 900 20.553  .01 4 74 111
i 900 20.568  .01 2 74 79
i 900 20.606  .01 2 74 76
i 900 20.666  .01 2 74 73
i 900 20.682  .01 5 83 2
i 900 20.746  .01 2 74 70
i 900 20.859  .01 4 74 108
i 900 20.971  .01 5 83 6
i 900 21.296  .01 4 74 105
i 900 21.511  .01 2 74 55
i 900 21.733  .01 4 74 102
i 900 21.813  .01 2 74 58
i 900 22.17   .01 4 74 99
i 900 22.314  .01 2 74 61
i 900 22.538  .01 2 74 64
i 900 22.607  .01 4 74 96
i 900 22.84   .01 2 74 67
i 900 23.044  .01 4 74 93
i 900 23.305  .01 2 74 70
i 900 23.481  .01 4 74 90
i 900 23.745  .01 2 74 73
i 900 23.917  .01 4 74 87
i 900 24.246  .01 2 74 76
i 900 24.354  .01 4 74 84
i 900 24.507  .01 2 74 79
i 900 24.646  .01 4 74 81
i 900 24.749  .01 2 74 82
i 900 24.971  .01 2 74 85
i 900 25.083  .01 4 74 78
i 900 25.272  .01 2 74 88
i 900 25.519  .01 4 74 75
i 900 25.534  .01 2 74 91
i 900 25.817  .01 2 74 94
i 900 25.93   .01 4 74 72
i 900 26.16   .01 2 74 97
i 900 26.371  .01 4 74 69
i 900 26.479  .01 2 74 100
i 900 26.782  .01 2 74 103
i 900 26.794  .01 4 74 66
i 900 27.004  .01 2 74 106
i 900 27.386  .01 2 74 109
i 900 27.396  .01 4 74 67
i 900 27.749  .01 2 74 112
i 900 27.909  .01 2 74 115
i 900 27.938  .01 4 74 69
i 900 28.211  .01 2 74 118
i 900 28.402  .01 4 74 72
i 900 28.595  .01 2 74 115
i 900 28.734  .01 2 74 112
i 900 28.836  .01 2 74 109
i 900 28.839  .01 4 74 74
i 900 28.977  .01 2 74 106
i 900 29.079  .01 2 74 103
i 900 29.158  .01 2 74 100
i 900 29.239  .01 2 74 97
i 900 29.275  .01 4 74 77
i 900 29.319  .01 2 74 94
i 900 29.42   .01 2 74 91
i 900 29.541  .01 2 74 88
i 900 29.712  .01 4 74 80
i 900 29.722  .01 2 74 85
i 900 29.806  .01 2 74 82
i 900 29.888  .01 2 74 79
i 900 29.926  .01 2 74 76
i 900 29.987  .01 2 74 73
i 900 30.067  .01 2 74 70
i 900 30.149  .01 4 74 83
i 900 30.291  .01 5 83 0
i 900 30.534  .01 4 74 86
i 900 30.831  .01 2 74 55
i 900 30.951  .01 4 74 84
i 900 31.133  .01 2 74 58
i 900 31.374  .01 4 74 81
i 900 31.635  .01 2 74 61
i 900 31.794  .01 4 74 78
i 900 31.858  .01 2 74 64
i 900 32.116  .01 4 74 75
i 900 32.16   .01 2 74 67
i 900 32.597  .01 4 74 72
i 900 32.625  .01 2 74 70
i 900 33.066  .01 2 74 73
i 900 33.098  .01 4 74 69
i 900 33.567  .01 2 74 76
i 900 33.602  .01 4 74 66
i 900 33.828  .01 2 74 79
i 900 34.069  .01 2 74 82
i 900 34.083  .01 4 74 63
i 900 34.291  .01 2 74 85
i 900 34.592  .01 2 74 88
i 900 34.854  .01 2 74 91
i 900 34.869  .01 4 74 64
i 900 35.137  .01 2 74 94
i 900 35.188  .01 4 74 67
i 900 35.481  .01 2 74 97
i 900 35.549  .01 4 74 70
i 900 35.8    .01 2 74 100
i 900 35.89   .01 4 74 73
i 900 36.102  .01 2 74 103
i 900 36.132  .01 4 74 76
i 900 36.324  .01 2 74 106
i 900 36.393  .01 4 74 79
i 900 36.672  .01 4 74 82
i 900 36.706  .01 2 74 109
i 900 36.934  .01 4 74 85
i 900 37.069  .01 2 74 112
i 900 37.229  .01 2 74 115
i 900 37.238  .01 4 74 88
i 900 37.496  .01 4 74 91
i 900 37.532  .01 2 74 118
i 900 37.761  .01 4 74 94
i 900 37.915  .01 2 74 115
i 900 37.979  .01 4 74 97
i 900 38.055  .01 2 74 112
i 900 38.157  .01 2 74 109
i 900 38.22   .01 4 74 100
i 900 38.297  .01 2 74 106
i 900 38.399  .01 2 74 103
i 900 38.441  .01 4 74 103
i 900 38.478  .01 2 74 100
i 900 38.559  .01 2 74 97
i 900 38.621  .01 4 74 106
i 900 38.64   .01 2 74 94
i 900 38.74   .01 2 74 91
i 900 38.842  .01 4 74 109
i 900 38.862  .01 2 74 88
i 900 39.042  .01 2 74 85
i 900 39.042  .01 4 74 112
i 900 39.124  .01 4 74 115
i 900 39.126  .01 2 74 82
i 900 39.209  .01 2 74 79
i 900 39.246  .01 2 74 76
i 900 39.307  .01 2 74 73
i 900 39.345  .01 4 74 118
i 900 39.387  .01 2 74 70
i 900 39.612  .01 5 83 6
i 900 39.646  .01 4 74 115
i 900 39.726  .01 4 74 112
i 900 39.806  .01 4 74 109
i 900 39.927  .01 4 74 106
i 900 39.991  .01 4 74 103
i 900 40.067  .01 4 74 100
i 900 40.152  .01 2 74 55
i 900 40.167  .01 4 74 97
i 900 40.308  .01 4 74 94
i 900 40.454  .01 2 74 58
i 900 40.468  .01 4 74 91
i 900 40.61   .01 4 74 88
i 900 40.75   .01 4 74 85
i 900 40.954  .01 4 74 82
i 900 40.955  .01 2 74 61
i 900 41.175  .01 4 74 79
i 900 41.178  .01 2 74 64
i 900 41.272  .01 4 74 76
i 900 41.474  .01 4 74 73
i 900 41.481  .01 2 74 67
i 900 41.836  .01 4 74 70
i 900 41.945  .01 2 74 70
i 900 42.155  .01 4 74 67
i 900 42.377  .01 4 74 64
i 900 42.386  .01 2 74 73
i 900 42.638  .01 4 74 61
i 900 42.887  .01 2 74 76
i 900 43.08   .01 4 74 63
i 900 43.148  .01 2 74 79
i 900 43.381  .01 4 74 66
i 900 43.39   .01 2 74 82
i 900 43.602  .01 4 74 69
i 900 43.612  .01 2 74 85
i 900 43.913  .01 2 74 88
i 900 43.943  .01 4 74 72
i 900 44.175  .01 2 74 91
i 900 44.205  .01 4 74 75
i 900 44.458  .01 2 74 94
i 900 44.505  .01 4 74 78
i 900 44.746  .01 4 74 81
i 900 44.801  .01 2 74 97
i 900 45.047  .01 4 74 84
i 900 45.12   .01 2 74 100
i 900 45.248  .01 4 74 87
i 900 45.422  .01 2 74 103
i 900 45.489  .01 4 74 90
i 900 45.644  .01 2 74 106
i 900 45.811  .01 4 74 93
i 900 46.027  .01 2 74 109
i 900 46.172  .01 4 74 96
i 900 46.39   .01 2 74 112
i 900 46.413  .01 4 74 99
i 900 46.55   .01 2 74 115
i 900 46.633  .01 4 74 102
i 900 46.852  .01 2 74 118
i 900 46.874  .01 4 74 105
i 900 47.076  .01 4 74 108
i 900 47.235  .01 2 74 115
i 900 47.297  .01 4 74 111
i 900 47.375  .01 2 74 112
i 900 47.438  .01 4 74 114
i 900 47.477  .01 2 74 109
i 900 47.498  .01 4 74 117
i 900 47.578  .01 4 74 120
i 900 47.618  .01 2 74 106
i 900 47.72   .01 2 74 103
i 900 47.799  .01 2 74 100
i 900 47.88   .01 2 74 97
i 900 47.939  .01 4 74 117
i 900 47.96   .01 2 74 94
i 900 47.977  .01 4 74 113
i 900 48.061  .01 2 74 91
i 900 48.12   .01 4 74 110
i 900 48.182  .01 2 74 88
i 900 48.261  .01 4 74 107
i 900 48.363  .01 2 74 85
i 900 48.447  .01 2 74 82
i 900 48.5    .01 4 74 104
i 900 48.529  .01 2 74 79
i 900 48.567  .01 2 74 76
i 900 48.627  .01 2 74 73
i 900 48.682  .01 4 74 101
i 900 48.708  .01 2 74 70
i 900 48.885  .01 4 74 98
i 900 48.932  .01 5 83 0
i 900 49.084  .01 4 74 95
i 900 49.089  .01 4 77 89
i 900 49.324  .01 4 74 92
i 900 49.47   .01 4 77 92
i 900 49.472  .01 2 74 55
i 900 49.606  .01 4 74 89
i 900 49.692  .01 4 77 95
i 900 49.774  .01 2 74 58
i 900 49.871  .01 4 77 98
i 900 49.888  .01 4 74 86
i 900 50.073  .01 4 77 101
i 900 50.189  .01 4 74 83
i 900 50.275  .01 2 74 61
i 900 50.374  .01 4 77 104
i 900 50.499  .01 2 74 64
i 900 50.592  .01 4 74 80
i 900 50.695  .01 4 77 107
i 900 50.801  .01 2 74 67
i 900 50.911  .01 4 74 77
i 900 51.266  .01 2 74 70
i 900 51.333  .01 4 74 74
i 900 51.706  .01 2 74 73
i 900 51.835  .01 4 74 71
i 900 52.207  .01 2 74 76
i 900 52.417  .01 4 74 68
i 900 52.468  .01 2 74 79
i 900 52.71   .01 2 74 82
i 900 52.799  .01 4 74 65
i 900 52.932  .01 2 74 85
i 900 53.233  .01 2 74 88
i 900 53.481  .01 4 74 63
i 900 53.495  .01 2 74 91
i 900 53.582  .01 4 74 60
i 900 53.778  .01 2 74 94
i 900 53.803  .01 4 74 57
i 900 54.121  .01 2 74 97
i 900 54.346  .01 4 74 54
i 900 54.441  .01 2 74 100
i 900 54.511  .01 4 77 106
i 900 54.743  .01 2 74 103
i 900 54.828  .01 4 74 51
i 900 54.965  .01 2 74 106
i 900 55.195  .01 4 77 104
i 900 55.274  .01 4 77 101
i 900 55.347  .01 2 74 109
i 900 55.354  .01 4 77 98
i 900 55.388  .01 4 74 52
i 900 55.535  .01 4 77 95
i 900 55.671  .01 4 74 55
i 900 55.71   .01 2 74 112
i 900 55.717  .01 4 77 92
i 900 55.87   .01 2 74 115
i 900 55.972  .01 4 74 58
i 900 56.036  .01 4 77 89
i 900 56.172  .01 2 74 118
i 900 56.375  .01 4 74 61
i 900 56.421  .01 4 77 86
i 900 56.556  .01 2 74 115
i 900 56.655  .01 4 74 64
i 900 56.695  .01 2 74 112
i 900 56.797  .01 2 74 109
i 900 56.898  .01 4 74 67
i 900 56.938  .01 2 74 106
i 900 57.034  .01 4 74 70
i 900 57.04   .01 2 74 103
i 900 57.119  .01 2 74 100
i 900 57.157  .01 4 74 73
i 900 57.2    .01 2 74 97
i 900 57.28   .01 2 74 94
i 900 57.377  .01 4 74 76
i 900 57.381  .01 2 74 91
i 900 57.502  .01 2 74 88
i 900 57.539  .01 4 74 79
i 900 57.683  .01 2 74 85
i 900 57.758  .01 4 74 82
i 900 57.767  .01 2 74 82
i 900 57.805  .01 4 77 84
i 900 57.849  .01 2 74 79
i 900 57.887  .01 2 74 76
i 900 57.948  .01 2 74 73
i 900 58.025  .01 4 77 81
i 900 58.028  .01 2 74 70
i 900 58.201  .01 4 74 85
i 900 58.252  .01 5 83 6
i 900 58.502  .01 4 74 88
i 900 58.792  .01 2 74 55
i 900 58.803  .01 4 74 91
i 900 58.816  .01 3 74 72
i 900 58.856  .01 3 74 76
i 900 59.044  .01 4 74 94
i 900 59.095  .01 2 74 58
i 900 59.096  .01 3 74 79
i 900 59.136  .01 3 74 82
i 900 59.176  .01 3 74 85
i 900 59.245  .01 4 74 97
i 900 59.278  .01 3 74 88
i 900 59.527  .01 4 74 100
i 900 59.596  .01 2 74 61
i 900 59.618  .01 3 74 91
i 900 59.678  .01 3 74 94
i 900 59.721  .01 3 74 97
i 900 59.758  .01 3 74 101
i 900 59.779  .01 3 74 104
i 900 59.819  .01 2 74 64
i 900 59.819  .01 3 74 107
i 900 59.888  .01 4 74 103
i 900 60.099  .01 3 74 102
i 900 60.12   .01 3 74 99
i 900 60.121  .01 2 74 67
i 900 60.129  .01 4 74 106
i 900 60.163  .01 3 74 95
i 900 60.218  .01 3 74 92
i 900 60.28   .01 3 74 88
i 900 60.3    .01 3 74 85
i 900 60.341  .01 3 74 82
i 900 60.37   .01 4 74 109
i 900 60.586  .01 2 74 70
i 900 60.703  .01 3 74 79
i 900 60.741  .01 3 74 76
i 900 60.783  .01 3 74 72
i 900 60.812  .01 4 74 112
i 900 60.823  .01 3 74 69
i 900 60.843  .01 3 74 66
i 900 60.883  .01 3 74 62
i 900 61.027  .01 2 74 73
i 900 61.234  .01 4 74 115
i 900 61.263  .01 3 74 67
i 900 61.305  .01 3 74 71
i 900 61.365  .01 3 74 74
i 900 61.428  .01 3 74 79
i 900 61.484  .01 3 74 82
i 900 61.528  .01 2 74 76
i 900 61.566  .01 3 74 85
i 900 61.756  .01 4 74 118
i 900 61.789  .01 2 74 79
i 900 61.826  .01 3 74 88
i 900 61.869  .01 3 74 91
i 900 61.926  .01 3 74 94
i 900 61.987  .01 3 74 97
i 900 62.03   .01 2 74 82
i 900 62.049  .01 3 74 100
i 900 62.108  .01 3 74 103
i 900 62.218  .01 4 74 117
i 900 62.252  .01 2 74 85
i 900 62.409  .01 3 74 99
i 900 62.448  .01 3 74 95
i 900 62.489  .01 3 74 92
i 900 62.55   .01 3 74 88
i 900 62.553  .01 2 74 88
i 900 62.587  .01 3 74 84
i 900 62.7    .01 4 74 115
i 900 62.816  .01 2 74 91
i 900 62.953  .01 3 74 81
i 900 62.961  .01 4 74 112
i 900 62.991  .01 3 74 77
i 900 63.032  .01 3 74 73
i 900 63.055  .01 3 74 70
i 900 63.072  .01 3 74 67
i 900 63.092  .01 3 74 63
i 900 63.098  .01 2 74 94
i 900 63.101  .01 4 74 109
i 900 63.112  .01 3 74 59
i 900 63.133  .01 3 74 56
i 900 63.172  .01 3 74 53
i 900 63.274  .01 3 74 50
i 900 63.286  .01 4 77 82
i 900 63.322  .01 4 74 106
i 900 63.442  .01 2 74 97
i 900 63.515  .01 3 74 53
i 900 63.534  .01 3 74 56
i 900 63.542  .01 4 74 103
i 900 63.549  .01 4 77 85
i 900 63.553  .01 3 74 60
i 900 63.574  .01 3 74 63
i 900 63.595  .01 3 74 66
i 900 63.632  .01 3 74 69
i 900 63.694  .01 3 74 72
i 900 63.761  .01 2 74 100
i 900 63.809  .01 4 77 88
i 900 63.888  .01 4 74 100
i 900 63.99   .01 4 77 91
i 900 64.063  .01 2 74 103
i 900 64.116  .01 3 74 75
i 900 64.158  .01 3 74 80
i 900 64.17   .01 4 77 94
i 900 64.176  .01 3 74 83
i 900 64.216  .01 3 74 87
i 900 64.245  .01 4 74 97
i 900 64.285  .01 2 74 106
i 900 64.297  .01 3 74 90
i 900 64.311  .01 4 77 97
i 900 64.397  .01 3 74 93
i 900 64.459  .01 3 74 96
i 900 64.527  .01 4 74 94
i 900 64.667  .01 2 74 109
i 900 64.739  .01 3 74 93
i 900 64.779  .01 3 74 89
i 900 64.8    .01 3 74 86
i 900 64.879  .01 3 74 83
i 900 64.928  .01 4 74 91
i 900 64.941  .01 3 74 80
i 900 65      .01 3 74 76
i 900 65.03   .01 2 74 112
i 900 65.191  .01 2 74 115
i 900 65.316  .01 4 77 96
i 900 65.341  .01 3 74 73
i 900 65.349  .01 4 74 88
i 900 65.381  .01 3 74 68
i 900 65.402  .01 3 74 65
i 900 65.442  .01 3 74 61
i 900 65.482  .01 3 74 57
i 900 65.493  .01 2 74 118
i 900 65.663  .01 3 74 54
i 900 65.831  .01 4 74 85
i 900 65.876  .01 2 74 115
i 900 65.883  .01 3 74 58
i 900 65.924  .01 3 74 63
i 900 65.943  .01 3 74 66
i 900 65.965  .01 3 74 70
i 900 66.004  .01 3 74 73
i 900 66.016  .01 2 74 112
i 900 66.104  .01 3 74 76
i 900 66.118  .01 2 74 109
i 900 66.214  .01 4 74 82
i 900 66.224  .01 3 74 79
i 900 66.258  .01 2 74 106
i 900 66.36   .01 2 74 103
i 900 66.439  .01 2 74 100
i 900 66.505  .01 3 74 83
i 900 66.521  .01 2 74 97
i 900 66.527  .01 3 74 87
i 900 66.55   .01 3 74 90
i 900 66.567  .01 3 74 93
i 900 66.575  .01 4 74 79
i 900 66.601  .01 2 74 94
i 900 66.701  .01 2 74 91
i 900 66.746  .01 3 74 96
i 900 66.797  .01 4 74 76
i 900 66.823  .01 2 74 88
i 900 66.825  .01 3 74 99
i 900 67.004  .01 2 74 85
i 900 67.068  .01 3 74 95
i 900 67.087  .01 2 74 82
i 900 67.108  .01 3 74 90
i 900 67.129  .01 3 74 87
i 900 67.17   .01 2 74 79
i 900 67.178  .01 4 74 73
i 900 67.207  .01 2 74 76
i 900 67.209  .01 3 74 84
i 900 67.249  .01 3 74 81
i 900 67.268  .01 2 74 73
i 900 67.269  .01 3 74 78
i 900 67.309  .01 3 74 74
i 900 67.348  .01 2 74 70
i 900 67.573  .01 5 83 0
i 900 67.64   .01 4 74 70
i 900 67.732  .01 3 74 73
i 900 67.771  .01 3 74 70
i 900 67.811  .01 3 74 65
i 900 67.831  .01 3 74 62
i 900 67.851  .01 3 74 59
i 900 67.891  .01 3 74 55
i 900 68.061  .01 4 74 68
i 900 68.113  .01 2 74 55
i 900 68.232  .01 3 74 59
i 900 68.272  .01 3 74 63
i 900 68.324  .01 4 74 65
i 900 68.334  .01 3 74 67
i 900 68.374  .01 3 74 72
i 900 68.396  .01 3 74 76
i 900 68.415  .01 2 74 58
i 900 68.433  .01 3 74 80
i 900 68.834  .01 4 74 64
i 900 68.835  .01 3 74 82
i 900 68.875  .01 3 74 85
i 900 68.916  .01 2 74 61
i 900 68.916  .01 3 74 90
i 900 68.956  .01 3 74 93
i 900 69.046  .01 4 74 67
i 900 69.076  .01 3 74 96
i 900 69.14   .01 2 74 64
i 900 69.14   .01 3 74 99
i 900 69.22   .01 3 74 102
i 900 69.246  .01 4 74 70
i 900 69.442  .01 2 74 67
i 900 69.478  .01 3 74 99
i 900 69.499  .01 3 74 96
i 900 69.518  .01 3 74 93
i 900 69.558  .01 3 74 90
i 900 69.659  .01 3 74 87
i 900 69.707  .01 4 74 73
i 900 69.716  .01 3 74 84
i 900 69.907  .01 2 74 70
i 900 69.981  .01 3 74 81
i 900 70.01   .01 4 74 76
i 900 70.04   .01 3 74 78
i 900 70.08   .01 3 74 73
i 900 70.101  .01 3 74 70
i 900 70.12   .01 3 74 65
i 900 70.141  .01 3 74 61
i 900 70.182  .01 3 74 56
i 900 70.309  .01 4 74 79
i 900 70.347  .01 2 74 73
i 900 70.625  .01 3 74 58
i 900 70.632  .01 4 74 82
i 900 70.642  .01 3 74 62
i 900 70.663  .01 3 74 67
i 900 70.683  .01 3 74 71
i 900 70.722  .01 3 74 75
i 900 70.848  .01 2 74 76
i 900 71.034  .01 4 74 85
i 900 71.109  .01 2 74 79
i 900 71.204  .01 3 74 76
i 900 71.245  .01 3 74 81
i 900 71.266  .01 3 74 85
i 900 71.285  .01 3 74 88
i 900 71.305  .01 3 74 91
i 900 71.351  .01 2 74 82
i 900 71.476  .01 4 74 88
i 900 71.573  .01 2 74 85
i 900 71.788  .01 3 74 89
i 900 71.828  .01 3 74 85
i 900 71.847  .01 3 74 82
i 900 71.874  .01 2 74 88
i 900 71.875  .01 4 74 91
i 900 71.888  .01 3 74 78
i 900 71.987  .01 3 74 75
i 900 72.136  .01 2 74 91
i 900 72.369  .01 3 74 72
i 900 72.379  .01 4 74 94
i 900 72.41   .01 3 74 67
i 900 72.419  .01 2 74 94
i 900 72.43   .01 3 74 64
i 900 72.47   .01 3 74 59
i 900 72.51   .01 3 74 56
i 900 72.65   .01 3 74 53
i 900 72.762  .01 2 74 97
i 900 72.801  .01 4 74 97
i 900 72.972  .01 3 74 56
i 900 72.991  .01 3 74 59
i 900 73.033  .01 3 74 62
i 900 73.081  .01 2 74 100
i 900 73.092  .01 3 74 65
i 900 73.131  .01 3 74 69
i 900 73.174  .01 3 74 72
i 900 73.207  .01 4 77 93
i 900 73.211  .01 3 74 75
i 900 73.223  .01 4 74 98
i 900 73.313  .01 3 74 78
i 900 73.326  .01 4 77 90
i 900 73.383  .01 2 74 103
i 900 73.407  .01 4 77 87
i 900 73.453  .01 3 74 81
i 900 73.489  .01 4 77 84
i 900 73.547  .01 4 77 81
i 900 73.555  .01 3 74 84
i 900 73.606  .01 2 74 106
i 900 73.63   .01 4 77 78
i 900 73.654  .01 3 74 87
i 900 73.729  .01 4 77 75
i 900 73.737  .01 3 74 90
i 900 73.765  .01 4 74 101
i 900 73.795  .01 3 74 93
i 900 73.835  .01 3 74 96
i 900 73.896  .01 3 74 99
i 900 73.932  .01 4 77 72
i 900 73.985  .01 4 74 104
i 900 73.988  .01 2 74 109
i 900 74.116  .01 3 74 95
i 900 74.157  .01 3 74 91
i 900 74.206  .01 4 74 107
i 900 74.216  .01 3 74 88
i 900 74.257  .01 3 74 85
i 900 74.297  .01 3 74 81
i 900 74.351  .01 2 74 112
i 900 74.357  .01 3 74 78
i 900 74.511  .01 2 74 115
i 900 74.648  .01 4 74 110
i 900 74.76   .01 3 74 76
i 900 74.8    .01 3 74 72
i 900 74.813  .01 2 74 118
i 900 74.819  .01 3 74 69
i 900 74.84   .01 3 74 66
i 900 74.859  .01 3 74 63
i 900 74.879  .01 3 74 60
i 900 74.921  .01 3 74 57
i 900 75.068  .01 4 74 113
i 900 75.197  .01 2 74 115
i 900 75.322  .01 3 74 60
i 900 75.336  .01 2 74 112
i 900 75.342  .01 3 74 63
i 900 75.402  .01 3 74 66
i 900 75.432  .01 4 74 116
i 900 75.438  .01 2 74 109
i 900 75.442  .01 3 74 72
i 900 75.462  .01 3 74 76
i 900 75.483  .01 3 74 80
i 900 75.523  .01 3 74 83
i 900 75.579  .01 2 74 106
i 900 75.681  .01 2 74 103
i 900 75.76   .01 2 74 100
i 900 75.832  .01 4 74 114
i 900 75.841  .01 2 74 97
i 900 75.904  .01 3 74 87
i 900 75.921  .01 2 74 94
i 900 75.925  .01 3 74 90
i 900 75.942  .01 3 74 94
i 900 75.984  .01 3 74 98
i 900 76.013  .01 4 74 111
i 900 76.022  .01 2 74 91
i 900 76.064  .01 3 74 101
i 900 76.107  .01 3 74 105
i 900 76.143  .01 2 74 88
i 900 76.164  .01 3 74 108
i 900 76.197  .01 4 74 108
i 900 76.324  .01 2 74 85
i 900 76.354  .01 4 74 105
i 900 76.408  .01 2 74 82
i 900 76.465  .01 3 74 102
i 900 76.488  .01 3 74 98
i 900 76.49   .01 2 74 79
i 900 76.506  .01 3 74 95
i 900 76.527  .01 3 74 92
i 900 76.528  .01 2 74 76
i 900 76.536  .01 4 74 102
i 900 76.567  .01 3 74 89
i 900 76.589  .01 2 74 73
i 900 76.607  .01 3 74 86
i 900 76.669  .01 2 74 70
i 900 76.687  .01 3 74 83
i 900 76.735  .01 4 74 99
i 900 76.893  .01 5 83 6
i 900 76.996  .01 4 74 96
i 900 77.023  .01 4 77 74
i 900 77.09   .01 3 74 82
i 900 77.129  .01 3 74 78
i 900 77.149  .01 3 74 75
i 900 77.169  .01 3 74 72
i 900 77.189  .01 3 74 69
i 900 77.209  .01 3 74 66
i 900 77.218  .01 4 74 93
i 900 77.244  .01 4 77 77
i 900 77.249  .01 3 74 62
i 900 77.36   .01 4 74 90
i 900 77.364  .01 4 77 80
i 900 77.433  .01 2 74 55
i 900 77.464  .01 4 77 83
i 900 77.585  .01 4 77 86
i 900 77.674  .01 3 74 66
i 900 77.692  .01 3 74 70
i 900 77.711  .01 3 74 74
i 900 77.729  .01 3 74 77
i 900 77.735  .01 2 74 58
i 900 77.751  .01 3 74 80
i 900 77.826  .01 4 77 89
i 900 77.841  .01 4 74 87
i 900 77.948  .01 4 77 92
i 900 78.089  .01 4 77 95
i 900 78.153  .01 3 74 83
i 900 78.183  .01 4 74 84
i 900 78.193  .01 3 74 88
i 900 78.214  .01 3 74 92
i 900 78.233  .01 3 74 95
i 900 78.237  .01 2 74 61
i 900 78.252  .01 3 74 98
i 900 78.294  .01 3 74 101
i 900 78.348  .01 4 77 98
i 900 78.374  .01 3 74 104
i 900 78.433  .01 3 74 107
i 900 78.444  .01 4 74 81
i 900 78.46   .01 2 74 64
i 900 78.715  .01 3 74 103
i 900 78.726  .01 4 74 78
i 900 78.735  .01 3 74 99
i 900 78.755  .01 3 74 95
i 900 78.762  .01 2 74 67
i 900 78.774  .01 3 74 92
i 900 78.835  .01 3 74 89
i 900 78.948  .01 4 74 75
i 900 79.227  .01 2 74 70
i 900 79.246  .01 4 74 72
i 900 79.3    .01 3 74 88
i 900 79.318  .01 3 74 85
i 900 79.337  .01 3 74 82
i 900 79.357  .01 3 74 77
i 900 79.397  .01 3 74 73
i 900 79.499  .01 3 74 70
i 900 79.527  .01 4 74 69
i 900 79.667  .01 2 74 73
i 900 79.888  .01 4 74 66
i 900 79.919  .01 3 74 73
i 900 79.94   .01 3 74 77
i 900 79.959  .01 3 74 81
i 900 80      .01 3 74 84
i 900 80.16   .01 3 74 87
i 900 80.169  .01 2 74 76
i 900 80.271  .01 4 74 63
i 900 80.43   .01 2 74 79
i 900 80.522  .01 3 74 91
i 900 80.542  .01 3 74 94
i 900 80.553  .01 4 74 60
i 900 80.582  .01 3 74 98
i 900 80.671  .01 2 74 82
i 900 80.701  .01 3 74 101
i 900 80.803  .01 3 74 104
i 900 80.893  .01 2 74 85
i 900 80.914  .01 4 74 57
i 900 81.045  .01 3 74 99
i 900 81.064  .01 3 74 95
i 900 81.106  .01 3 74 91
i 900 81.135  .01 4 74 54
i 900 81.194  .01 2 74 88
i 900 81.456  .01 2 74 91
i 900 81.61   .01 3 74 89
i 900 81.646  .01 3 74 86
i 900 81.667  .01 4 74 53
i 900 81.669  .01 3 74 83
i 900 81.707  .01 3 74 78
i 900 81.717  .01 4 74 56
i 900 81.727  .01 3 74 75
i 900 81.739  .01 2 74 94
i 900 81.767  .01 3 74 72
i 900 81.857  .01 4 74 59
i 900 81.998  .01 4 74 62
i 900 82.082  .01 2 74 97
i 900 82.178  .01 4 74 65
i 900 82.229  .01 3 74 75
i 900 82.249  .01 3 74 79
i 900 82.271  .01 3 74 82
i 900 82.36   .01 4 74 68
i 900 82.402  .01 2 74 100
i 900 82.43   .01 3 74 85
i 900 82.62   .01 4 74 71
i 900 82.704  .01 2 74 103
i 900 82.852  .01 3 74 87
i 900 82.892  .01 3 74 93
i 900 82.911  .01 3 74 98
i 900 82.922  .01 4 74 74
i 900 82.926  .01 2 74 106
i 900 82.953  .01 3 74 102
i 900 83.203  .01 4 74 77
i 900 83.308  .01 2 74 109
i 900 83.354  .01 3 74 99
i 900 83.364  .01 4 74 80
i 900 83.394  .01 3 74 95
i 900 83.434  .01 3 74 92
i 900 83.665  .01 4 74 83
i 900 83.671  .01 2 74 112
i 900 83.831  .01 2 74 115
i 900 83.886  .01 4 74 86
i 900 83.916  .01 3 74 91
i 900 83.956  .01 3 74 87
i 900 83.977  .01 3 74 84
i 900 83.996  .01 3 74 80
i 900 84.016  .01 3 74 76
i 900 84.133  .01 2 74 118
i 900 84.167  .01 4 74 89
i 900 84.517  .01 2 74 115
i 900 84.529  .01 4 74 92
i 900 84.539  .01 3 74 79
i 900 84.579  .01 3 74 83
i 900 84.619  .01 3 74 86
i 900 84.657  .01 2 74 112
i 900 84.758  .01 2 74 109
i 900 84.899  .01 2 74 106
i 900 84.91   .01 4 74 95
i 900 84.973  .01 4 77 96
i 900 85.001  .01 2 74 103
i 900 85.08   .01 2 74 100
i 900 85.096  .01 4 77 93
i 900 85.11   .01 4 74 98
i 900 85.141  .01 3 74 89
i 900 85.161  .01 2 74 97
i 900 85.181  .01 3 74 94
i 900 85.201  .01 3 74 98
i 900 85.221  .01 3 74 101
i 900 85.241  .01 2 74 94
i 900 85.256  .01 4 77 90
i 900 85.342  .01 2 74 91
i 900 85.438  .01 4 77 87
i 900 85.451  .01 4 74 101
i 900 85.464  .01 2 74 88
i 900 85.598  .01 4 77 84
i 900 85.644  .01 2 74 85
i 900 85.704  .01 3 74 100
i 900 85.723  .01 3 74 97
i 900 85.728  .01 2 74 82
i 900 85.743  .01 3 74 92
i 900 85.766  .01 3 74 88
i 900 85.794  .01 4 74 104
i 900 85.811  .01 2 74 79
i 900 85.848  .01 2 74 76
i 900 85.909  .01 2 74 73
i 900 85.989  .01 2 74 70
i 900 86.035  .01 4 74 107
i 900 86.214  .01 5 83 0
i 900 86.296  .01 4 74 110
i 900 86.366  .01 3 74 86
i 900 86.407  .01 3 74 81
i 900 86.427  .01 3 74 77
i 900 86.466  .01 3 74 73
i 900 86.637  .01 4 74 107
i 900 86.754  .01 2 74 55
i 900 86.837  .01 4 74 104
i 900 86.869  .01 3 74 76
i 900 86.908  .01 3 74 79
i 900 86.978  .01 4 74 101
i 900 86.989  .01 3 74 83
i 900 87.028  .01 3 74 86
i 900 87.056  .01 2 74 58
i 900 87.138  .01 4 74 98
i 900 87.149  .01 3 74 89
i 900 87.318  .01 4 74 95
i 900 87.51   .01 3 74 94
i 900 87.533  .01 3 74 98
i 900 87.551  .01 3 74 102
i 900 87.557  .01 2 74 61
i 900 87.581  .01 4 74 92
i 900 87.78   .01 2 74 64
i 900 87.942  .01 4 74 89
i 900 88.052  .01 3 74 99
i 900 88.082  .01 2 74 67
i 900 88.093  .01 3 74 94
i 900 88.133  .01 3 74 91
i 900 88.343  .01 4 74 86
i 900 88.547  .01 2 74 70
i 900 88.635  .01 3 74 89
i 900 88.675  .01 3 74 86
i 900 88.684  .01 4 74 83
i 900 88.695  .01 3 74 81
i 900 88.715  .01 3 74 75
i 900 88.735  .01 3 74 71
i 900 88.777  .01 3 74 68
i 900 88.988  .01 2 74 73
i 900 89.047  .01 4 74 80
i 900 89.258  .01 3 74 73
i 900 89.278  .01 3 74 79
i 900 89.299  .01 3 74 83
i 900 89.328  .01 4 74 77
i 900 89.339  .01 3 74 86
i 900 89.489  .01 2 74 76
i 900 89.75   .01 2 74 79
i 900 89.755  .01 4 77 85
i 900 89.82   .01 3 74 89
i 900 89.83   .01 4 74 75
i 900 89.843  .01 3 74 93
i 900 89.86   .01 3 74 98
i 900 89.873  .01 4 77 88
i 900 89.88   .01 3 74 102
i 900 89.902  .01 3 74 105
i 900 89.974  .01 4 77 91
i 900 89.991  .01 2 74 82
i 900 90      .01 3 74 108
i 900 90.056  .01 4 77 94
i 900 90.195  .01 4 77 97
i 900 90.214  .01 2 74 85
i 900 90.352  .01 4 74 73
i 900 90.362  .01 3 74 105
i 900 90.382  .01 3 74 101
i 900 90.402  .01 3 74 97
i 900 90.456  .01 4 77 100
i 900 90.462  .01 3 74 94
i 900 90.515  .01 2 74 88
i 900 90.777  .01 2 74 91
i 900 90.835  .01 4 74 72
i 900 90.943  .01 3 74 93
i 900 90.984  .01 3 74 88
i 900 91.005  .01 3 74 84
i 900 91.027  .01 3 74 80
i 900 91.044  .01 3 74 75
i 900 91.059  .01 2 74 94
i 900 91.065  .01 3 74 72
i 900 91.084  .01 3 74 69
i 900 91.403  .01 2 74 97
i 900 91.419  .01 4 74 69
i 900 91.527  .01 3 74 70
i 900 91.567  .01 3 74 74
i 900 91.606  .01 3 74 78
i 900 91.647  .01 3 74 81
i 900 91.689  .01 3 74 85
i 900 91.722  .01 2 74 100
i 900 91.748  .01 3 74 88
i 900 91.938  .01 4 74 66
i 900 92.024  .01 2 74 103
i 900 92.13   .01 3 74 91
i 900 92.17   .01 3 74 95
i 900 92.189  .01 3 74 98
i 900 92.246  .01 2 74 106
i 900 92.46   .01 4 74 63
i 900 92.629  .01 2 74 109
i 900 92.672  .01 3 74 97
i 900 92.692  .01 3 74 94
i 900 92.721  .01 4 74 60
i 900 92.733  .01 3 74 89
i 900 92.751  .01 3 74 86
i 900 92.789  .01 3 74 83
i 900 92.991  .01 2 74 112
i 900 93.152  .01 2 74 115
i 900 93.163  .01 4 74 57
i 900 93.315  .01 3 74 81
i 900 93.334  .01 3 74 78
i 900 93.354  .01 3 74 75
i 900 93.374  .01 3 74 72
i 900 93.436  .01 3 74 69
i 900 93.454  .01 2 74 118
i 900 93.604  .01 4 74 58
i 900 93.766  .01 4 74 61
i 900 93.837  .01 2 74 115
i 900 93.886  .01 4 74 64
i 900 93.957  .01 3 74 68
i 900 93.977  .01 2 74 112
i 900 94.017  .01 3 74 64
i 900 94.058  .01 3 74 60
i 900 94.079  .01 2 74 109
i 900 94.107  .01 4 74 67
i 900 94.22   .01 2 74 106
i 900 94.268  .01 4 74 70
i 900 94.322  .01 2 74 103
i 900 94.393  .01 4 77 98
i 900 94.4    .01 2 74 100
i 900 94.428  .01 4 74 73
i 900 94.482  .01 2 74 97
i 900 94.562  .01 2 74 94
i 900 94.579  .01 3 74 58
i 900 94.64   .01 3 74 54
i 900 94.663  .01 2 74 91
i 900 94.695  .01 4 77 95
i 900 94.729  .01 4 74 76
i 900 94.784  .01 2 74 88
i 900 94.854  .01 4 77 92
i 900 94.931  .01 4 74 79
i 900 94.965  .01 2 74 85
i 900 95.048  .01 2 74 82
i 900 95.056  .01 4 77 89
i 900 95.131  .01 2 74 79
i 900 95.15   .01 4 74 82
i 900 95.169  .01 2 74 76
i 900 95.229  .01 2 74 73
i 900 95.309  .01 2 74 70
i 900 95.493  .01 4 74 85
i 900 95.534  .01 5 83 6
i 900 95.534  .01 5 71 127
i 900 95.534  .01 5 72 16
i 900 95.534  .01 5 74 100
i 900 95.534  .01 5 77 64
i 900 95.534  .01 5 78 4
i 900 95.682  .01 4 77 86
i 900 95.936  .01 4 74 88
i 900 96.074  .01 2 74 55
i 900 96.097  .01 3 74 72
i 900 96.137  .01 3 74 76
i 900 96.336  .01 4 74 91
i 900 96.376  .01 2 74 58
i 900 96.377  .01 3 74 79
i 900 96.417  .01 3 74 82
i 900 96.457  .01 3 74 85
i 900 96.557  .01 4 74 94
i 900 96.559  .01 3 74 88
i 900 96.699  .01 5 74 99
i 900 96.877  .01 2 74 61
i 900 96.899  .01 3 74 91
i 900 96.919  .01 4 74 97
i 900 96.96   .01 3 74 94
i 900 97.002  .01 3 74 97
i 900 97.04   .01 3 74 101
i 900 97.061  .01 3 74 104
i 900 97.101  .01 2 74 64
i 900 97.101  .01 3 74 107
i 900 97.26   .01 4 74 100
i 900 97.381  .01 3 74 102
i 900 97.402  .01 3 74 99
i 900 97.403  .01 2 74 67
i 900 97.444  .01 3 74 95
i 900 97.5    .01 3 74 92
i 900 97.562  .01 3 74 88
i 900 97.581  .01 3 74 85
i 900 97.623  .01 3 74 82
i 900 97.723  .01 4 74 103
i 900 97.864  .01 5 74 98
i 900 97.868  .01 2 74 70
i 900 97.984  .01 3 74 79
i 900 98.023  .01 3 74 76
i 900 98.064  .01 3 74 72
i 900 98.104  .01 3 74 69
i 900 98.125  .01 3 74 66
i 900 98.165  .01 3 74 62
i 900 98.184  .01 4 74 106
i 900 98.308  .01 2 74 73
i 900 98.545  .01 3 74 67
i 900 98.545  .01 4 74 109
i 900 98.586  .01 3 74 71
i 900 98.647  .01 3 74 74
i 900 98.71   .01 3 74 79
i 900 98.766  .01 3 74 82
i 900 98.809  .01 2 74 76
i 900 98.847  .01 3 74 85
i 900 99.028  .01 4 74 112
i 900 99.029  .01 5 74 97
i 900 99.07   .01 2 74 79
i 900 99.108  .01 3 74 88
i 900 99.15   .01 3 74 91
i 900 99.207  .01 3 74 94
i 900 99.268  .01 3 74 97
i 900 99.312  .01 2 74 82
i 900 99.33   .01 3 74 100
i 900 99.39   .01 3 74 103
i 900 99.43   .01 4 74 114
i 900 99.534  .01 2 74 85
i 900 99.686  .01 3 74 100
i 900 99.711  .01 3 74 97
i 900 99.751  .01 3 74 93
i 900 99.813  .01 3 74 90
i 900 99.835  .01 2 74 88
i 900 99.852  .01 3 74 86
i 900 99.871  .01 4 74 117
i 900 99.894  .01 3 74 83
i 900 100.097 .01 2 74 91
i 900 100.194 .01 5 74 96
i 900 100.254 .01 3 74 79
i 900 100.294 .01 3 74 75
i 900 100.336 .01 3 74 70
i 900 100.353 .01 3 74 67
i 900 100.37  .01 4 74 120
i 900 100.374 .01 3 74 63
i 900 100.38  .01 2 74 94
i 900 100.393 .01 3 74 59
i 900 100.415 .01 3 74 56
i 900 100.454 .01 3 74 53
i 900 100.723 .01 2 74 97
i 900 100.807 .01 4 74 119
i 900 100.815 .01 3 74 56
i 900 100.835 .01 3 74 60
i 900 100.856 .01 3 74 63
i 900 100.876 .01 3 74 66
i 900 100.914 .01 3 74 69
i 900 100.976 .01 3 74 72
i 900 101.042 .01 2 74 100
i 900 101.176 .01 4 74 116
i 900 101.345 .01 2 74 103
i 900 101.359 .01 5 74 95
i 900 101.398 .01 3 74 75
i 900 101.439 .01 3 74 80
i 900 101.457 .01 3 74 83
i 900 101.498 .01 3 74 87
i 900 101.567 .01 2 74 106
i 900 101.578 .01 4 74 113
i 900 101.579 .01 3 74 90
i 900 101.678 .01 3 74 93
i 900 101.74  .01 3 74 96
i 900 101.88  .01 4 74 110
i 900 101.949 .01 2 74 109
i 900 102.021 .01 3 74 93
i 900 102.061 .01 3 74 89
i 900 102.081 .01 3 74 86
i 900 102.16  .01 3 74 83
i 900 102.222 .01 3 74 80
i 900 102.282 .01 3 74 76
i 900 102.301 .01 4 74 109
i 900 102.312 .01 2 74 112
i 900 102.472 .01 2 74 115
i 900 102.524 .01 4 74 106
i 900 102.524 .01 5 74 94
i 900 102.623 .01 3 74 73
i 900 102.642 .01 4 74 103
i 900 102.663 .01 3 74 68
i 900 102.683 .01 3 74 65
i 900 102.723 .01 3 74 61
i 900 102.763 .01 3 74 57
i 900 102.765 .01 4 74 100
i 900 102.774 .01 2 74 118
i 900 102.902 .01 4 74 97
i 900 102.944 .01 3 74 54
i 900 103.158 .01 2 74 115
i 900 103.165 .01 3 74 58
i 900 103.184 .01 4 74 94
i 900 103.205 .01 3 74 63
i 900 103.224 .01 3 74 66
i 900 103.246 .01 3 74 70
i 900 103.285 .01 3 74 73
i 900 103.297 .01 2 74 112
i 900 103.386 .01 3 74 76
i 900 103.399 .01 2 74 109
i 900 103.445 .01 4 74 91
i 900 103.506 .01 3 74 79
i 900 103.54  .01 2 74 106
i 900 103.642 .01 2 74 103
i 900 103.689 .01 5 74 93
i 900 103.721 .01 2 74 100
i 900 103.786 .01 3 74 83
i 900 103.802 .01 2 74 97
i 900 103.808 .01 3 74 87
i 900 103.831 .01 3 74 90
i 900 103.847 .01 4 74 88
i 900 103.848 .01 3 74 93
i 900 103.882 .01 2 74 94
i 900 103.983 .01 2 74 91
i 900 104.028 .01 3 74 96
i 900 104.104 .01 2 74 88
i 900 104.107 .01 3 74 99
i 900 104.269 .01 4 74 85
i 900 104.285 .01 2 74 85
i 900 104.349 .01 3 74 95
i 900 104.369 .01 2 74 82
i 900 104.39  .01 3 74 90
i 900 104.41  .01 3 74 87
i 900 104.451 .01 2 74 79
i 900 104.489 .01 2 74 76
i 900 104.49  .01 3 74 84
i 900 104.53  .01 3 74 81
i 900 104.55  .01 2 74 73
i 900 104.551 .01 3 74 78
i 900 104.551 .01 4 74 82
i 900 104.591 .01 3 74 74
i 900 104.63  .01 2 74 70
i 900 104.79  .01 4 74 79
i 900 104.854 .01 5 74 92
i 900 105.013 .01 3 74 73
i 900 105.032 .01 4 74 76
i 900 105.052 .01 3 74 70
i 900 105.092 .01 3 74 65
i 900 105.113 .01 3 74 62
i 900 105.132 .01 3 74 59
i 900 105.172 .01 3 74 55
i 900 105.292 .01 4 74 79
i 900 105.394 .01 2 74 55
i 900 105.454 .01 4 74 82
i 900 105.513 .01 3 74 59
i 900 105.553 .01 3 74 63
i 900 105.615 .01 3 74 67
i 900 105.655 .01 3 74 72
i 900 105.673 .01 4 74 85
i 900 105.677 .01 3 74 76
i 900 105.697 .01 2 74 58
i 900 105.715 .01 3 74 80
i 900 105.894 .01 4 74 88
i 900 106.019 .01 5 74 91
i 900 106.115 .01 4 74 91
i 900 106.116 .01 3 74 82
i 900 106.121 .01 4 77 85
i 900 106.157 .01 3 74 85
i 900 106.161 .01 4 77 82
i 900 106.198 .01 2 74 61
i 900 106.198 .01 3 74 90
i 900 106.238 .01 3 74 93
i 900 106.241 .01 4 77 79
i 900 106.342 .01 4 77 76
i 900 106.358 .01 3 74 96
i 900 106.421 .01 2 74 64
i 900 106.421 .01 3 74 99
i 900 106.501 .01 3 74 102
i 900 106.518 .01 4 74 94
i 900 106.718 .01 4 74 97
i 900 106.722 .01 4 77 73
i 900 106.723 .01 2 74 67
i 900 106.76  .01 3 74 99
i 900 106.78  .01 3 74 96
i 900 106.8   .01 3 74 93
i 900 106.806 .01 4 77 70
i 900 106.84  .01 3 74 90
i 900 106.864 .01 4 77 67
i 900 106.904 .01 4 77 64
i 900 106.94  .01 3 74 87
i 900 106.965 .01 4 77 60
i 900 106.998 .01 3 74 84
i 900 107     .01 4 74 100
i 900 107.024 .01 4 77 56
i 900 107.085 .01 4 77 53
i 900 107.146 .01 4 77 50
i 900 107.184 .01 5 74 90
i 900 107.188 .01 2 74 70
i 900 107.201 .01 4 74 103
i 900 107.262 .01 3 74 81
i 900 107.322 .01 3 74 78
i 900 107.341 .01 4 74 106
i 900 107.362 .01 3 74 73
i 900 107.382 .01 3 74 70
i 900 107.402 .01 3 74 65
i 900 107.422 .01 3 74 61
i 900 107.464 .01 3 74 56
i 900 107.582 .01 4 74 109
i 900 107.629 .01 2 74 73
i 900 107.763 .01 4 74 112
i 900 107.907 .01 3 74 58
i 900 107.922 .01 4 74 115
i 900 107.923 .01 3 74 62
i 900 107.944 .01 3 74 67
i 900 107.965 .01 3 74 71
i 900 108.004 .01 3 74 75
i 900 108.13  .01 2 74 76
i 900 108.224 .01 4 74 118
i 900 108.349 .01 5 74 89
i 900 108.391 .01 2 74 79
i 900 108.485 .01 3 74 76
i 900 108.506 .01 4 74 121
i 900 108.527 .01 3 74 81
i 900 108.547 .01 3 74 85
i 900 108.567 .01 3 74 88
i 900 108.585 .01 3 74 94
i 900 108.632 .01 2 74 82
i 900 108.854 .01 2 74 85
i 900 108.887 .01 4 74 124
i 900 109.012 .01 3 74 95
i 900 109.048 .01 3 74 92
i 900 109.085 .01 3 74 88
i 900 109.109 .01 3 74 85
i 900 109.129 .01 3 74 82
i 900 109.155 .01 2 74 88
i 900 109.17  .01 3 74 78
i 900 109.268 .01 3 74 75
i 900 109.371 .01 4 74 127
i 900 109.417 .01 2 74 91
i 900 109.515 .01 5 74 88
i 900 109.65  .01 3 74 72
i 900 109.692 .01 3 74 67
i 900 109.7   .01 2 74 94
i 900 109.711 .01 3 74 64
i 900 109.751 .01 3 74 59
i 900 109.791 .01 3 74 56
i 900 109.932 .01 3 74 53
i 900 109.989 .01 4 74 126
i 900 110.044 .01 2 74 97
i 900 110.254 .01 3 74 56
i 900 110.273 .01 3 74 59
i 900 110.314 .01 3 74 62
i 900 110.363 .01 2 74 100
i 900 110.374 .01 3 74 65
i 900 110.413 .01 3 74 69
i 900 110.426 .01 4 74 124
i 900 110.455 .01 3 74 72
i 900 110.493 .01 3 74 77
i 900 110.665 .01 2 74 103
i 900 110.68  .01 5 74 87
i 900 110.714 .01 3 74 80
i 900 110.815 .01 3 74 83
i 900 110.846 .01 3 74 79
i 900 110.863 .01 4 74 122
i 900 110.882 .01 3 74 84
i 900 110.887 .01 2 74 106
i 900 110.919 .01 3 74 89
i 900 110.955 .01 3 74 94
i 900 110.989 .01 3 74 99
i 900 111.269 .01 2 74 109
i 900 111.3   .01 4 74 120
i 900 111.398 .01 3 74 95
i 900 111.438 .01 3 74 91
i 900 111.498 .01 3 74 88
i 900 111.539 .01 3 74 85
i 900 111.579 .01 3 74 81
i 900 111.632 .01 2 74 112
i 900 111.638 .01 3 74 78
i 900 111.779 .01 4 74 117
i 900 111.792 .01 2 74 115
i 900 111.845 .01 5 74 86
i 900 111.959 .01 4 74 114
i 900 112.041 .01 3 74 76
i 900 112.081 .01 3 74 72
i 900 112.095 .01 2 74 118
i 900 112.101 .01 3 74 69
i 900 112.121 .01 3 74 66
i 900 112.121 .01 4 74 111
i 900 112.141 .01 3 74 63
i 900 112.206 .01 4 77 53
i 900 112.267 .01 4 77 56
i 900 112.319 .01 4 74 108
i 900 112.346 .01 4 77 59
i 900 112.427 .01 4 77 62
i 900 112.443 .01 3 74 60
i 900 112.478 .01 2 74 115
i 900 112.482 .01 4 74 105
i 900 112.487 .01 4 77 66
i 900 112.547 .01 4 77 69
i 900 112.586 .01 4 77 72
i 900 112.618 .01 2 74 112
i 900 112.624 .01 3 74 63
i 900 112.648 .01 4 77 75
i 900 112.663 .01 4 74 102
i 900 112.683 .01 3 74 66
i 900 112.72  .01 2 74 109
i 900 112.723 .01 3 74 72
i 900 112.744 .01 3 74 76
i 900 112.749 .01 4 77 79
i 900 112.765 .01 3 74 80
i 900 112.805 .01 3 74 83
i 900 112.848 .01 4 77 82
i 900 112.86  .01 2 74 106
i 900 112.863 .01 4 74 99
i 900 112.932 .01 5 74 85
i 900 112.949 .01 4 77 85
i 900 112.962 .01 2 74 103
i 900 113.041 .01 2 74 100
i 900 113.07  .01 4 77 88
i 900 113.104 .01 4 74 96
i 900 113.123 .01 2 74 97
i 900 113.186 .01 3 74 87
i 900 113.203 .01 2 74 94
i 900 113.206 .01 3 74 90
i 900 113.21  .01 4 77 91
i 900 113.223 .01 3 74 94
i 900 113.266 .01 3 74 98
i 900 113.303 .01 2 74 91
i 900 113.326 .01 4 74 93
i 900 113.346 .01 3 74 101
i 900 113.388 .01 3 74 105
i 900 113.411 .01 4 77 94
i 900 113.425 .01 2 74 88
i 900 113.445 .01 3 74 108
i 900 113.529 .01 4 74 90
i 900 113.606 .01 2 74 85
i 900 113.672 .01 4 77 97
i 900 113.689 .01 2 74 82
i 900 113.746 .01 3 74 102
i 900 113.769 .01 3 74 98
i 900 113.772 .01 2 74 79
i 900 113.788 .01 3 74 95
i 900 113.808 .01 3 74 92
i 900 113.809 .01 2 74 76
i 900 113.828 .01 4 74 87
i 900 113.848 .01 3 74 89
i 900 113.87  .01 2 74 73
i 900 113.888 .01 3 74 86
i 900 113.95  .01 2 74 70
i 900 113.968 .01 3 74 83
i 900 114.075 .01 4 77 100
i 900 114.154 .01 4 77 103
i 900 114.328 .01 4 74 84
i 900 114.371 .01 3 74 82
i 900 114.41  .01 3 74 78
i 900 114.431 .01 3 74 75
i 900 114.45  .01 3 74 72
i 900 114.471 .01 3 74 69
i 900 114.49  .01 3 74 66
i 900 114.53  .01 3 74 62
i 900 114.534 .01 5 74 86
i 900 114.61  .01 4 74 81
i 900 114.715 .01 2 74 55
i 900 114.945 .01 3 74 65
i 900 114.951 .01 4 74 78
i 900 114.973 .01 3 74 70
i 900 114.993 .01 3 74 74
i 900 115.011 .01 3 74 77
i 900 115.017 .01 2 74 58
i 900 115.033 .01 3 74 80
i 900 115.314 .01 4 74 75
i 900 115.434 .01 3 74 83
i 900 115.474 .01 3 74 88
i 900 115.495 .01 3 74 92
i 900 115.515 .01 3 74 95
i 900 115.518 .01 2 74 61
i 900 115.534 .01 3 74 98
i 900 115.575 .01 3 74 101
i 900 115.655 .01 3 74 104
i 900 115.715 .01 3 74 107
i 900 115.715 .01 4 74 74
i 900 115.741 .01 2 74 64
i 900 115.916 .01 4 74 71
i 900 115.99  .01 5 74 87
i 900 115.996 .01 3 74 103
i 900 116.017 .01 3 74 99
i 900 116.036 .01 3 74 95
i 900 116.044 .01 2 74 67
i 900 116.056 .01 3 74 92
i 900 116.116 .01 3 74 89
i 900 116.278 .01 4 74 68
i 900 116.508 .01 2 74 70
i 900 116.581 .01 3 74 88
i 900 116.599 .01 3 74 85
i 900 116.619 .01 3 74 82
i 900 116.638 .01 3 74 77
i 900 116.678 .01 3 74 73
i 900 116.678 .01 4 74 66
i 900 116.78  .01 3 74 70
i 900 116.949 .01 2 74 73
i 900 117.2   .01 3 74 73
i 900 117.222 .01 3 74 77
i 900 117.24  .01 3 74 81
i 900 117.281 .01 3 74 84
i 900 117.301 .01 4 74 63
i 900 117.442 .01 3 74 87
i 900 117.447 .01 5 74 88
i 900 117.45  .01 2 74 76
i 900 117.711 .01 2 74 79
i 900 117.803 .01 3 74 91
i 900 117.824 .01 3 74 94
i 900 117.864 .01 3 74 98
i 900 117.864 .01 4 74 61
i 900 117.953 .01 2 74 82
i 900 117.983 .01 3 74 101
i 900 118.085 .01 3 74 104
i 900 118.175 .01 2 74 85
i 900 118.326 .01 3 74 99
i 900 118.346 .01 3 74 95
i 900 118.387 .01 3 74 91
i 900 118.476 .01 2 74 88
i 900 118.507 .01 4 74 58
i 900 118.738 .01 2 74 91
i 900 118.892 .01 3 74 89
i 900 118.908 .01 4 74 56
i 900 118.927 .01 3 74 86
i 900 118.95  .01 3 74 83
i 900 118.989 .01 3 74 78
i 900 119.008 .01 3 74 75
i 900 119.021 .01 2 74 94
i 900 119.048 .01 3 74 72
i 900 119.048 .01 5 74 89
i 900 119.349 .01 4 74 55
i 900 119.364 .01 2 74 97
i 900 119.485 .01 3 74 74
i 900 119.53  .01 3 74 79
i 900 119.552 .01 3 74 82
i 900 119.578 .01 4 77 102
i 900 119.683 .01 2 74 100
i 900 119.711 .01 3 74 85
i 900 119.985 .01 2 74 103
i 900 120.078 .01 4 74 56
i 900 120.133 .01 3 74 87
i 900 120.173 .01 3 74 93
i 900 120.193 .01 3 74 98
i 900 120.207 .01 2 74 106
i 900 120.234 .01 3 74 102
i 900 120.339 .01 4 77 99
i 900 120.505 .01 5 74 90
i 900 120.59  .01 2 74 109
i 900 120.62  .01 4 77 96
i 900 120.636 .01 3 74 99
i 900 120.676 .01 3 74 95
i 900 120.716 .01 3 74 92
i 900 120.756 .01 4 74 57
i 900 120.843 .01 4 77 93
i 900 120.953 .01 2 74 112
i 900 120.956 .01 4 74 60
i 900 121.113 .01 2 74 115
i 900 121.116 .01 4 74 63
i 900 121.183 .01 4 77 90
i 900 121.198 .01 3 74 91
i 900 121.238 .01 3 74 87
i 900 121.258 .01 3 74 84
i 900 121.278 .01 3 74 80
i 900 121.297 .01 3 74 76
i 900 121.415 .01 2 74 118
i 900 121.439 .01 4 74 66
i 900 121.619 .01 4 74 69
i 900 121.644 .01 4 77 88
i 900 121.752 .01 3 74 78
i 900 121.798 .01 2 74 115
i 900 121.8   .01 4 74 72
i 900 121.839 .01 3 74 81
i 900 121.881 .01 3 74 85
i 900 121.938 .01 2 74 112
i 900 121.961 .01 5 74 91
i 900 122.021 .01 3 74 88
i 900 122.04  .01 2 74 109
i 900 122.181 .01 2 74 106
i 900 122.204 .01 4 74 75
i 900 122.283 .01 2 74 103
i 900 122.362 .01 2 74 100
i 900 122.422 .01 3 74 89
i 900 122.443 .01 2 74 97
i 900 122.462 .01 3 74 94
i 900 122.483 .01 3 74 98
i 900 122.502 .01 3 74 101
i 900 122.523 .01 2 74 94
i 900 122.624 .01 2 74 91
i 900 122.745 .01 2 74 88
i 900 122.763 .01 4 74 78
i 900 122.926 .01 2 74 85
i 900 122.985 .01 3 74 100
i 900 123.005 .01 3 74 97
i 900 123.01  .01 2 74 82
i 900 123.024 .01 3 74 92
i 900 123.047 .01 3 74 88
i 900 123.092 .01 2 74 79
i 900 123.13  .01 2 74 76
i 900 123.19  .01 2 74 73
i 900 123.266 .01 4 74 81
i 900 123.271 .01 2 74 70
i 900 123.417 .01 5 74 92
i 900 123.648 .01 3 74 86
i 900 123.688 .01 3 74 81
i 900 123.709 .01 3 74 77
i 900 123.748 .01 3 74 73
i 900 123.817 .01 4 74 82
i 900 124.035 .01 2 74 55
i 900 124.15  .01 3 74 76
i 900 124.189 .01 3 74 79
i 900 124.212 .01 4 74 79
i 900 124.271 .01 3 74 83
i 900 124.309 .01 3 74 86
i 900 124.337 .01 2 74 58
i 900 124.431 .01 3 74 89
i 900 124.49  .01 4 74 76
i 900 124.791 .01 3 74 94
i 900 124.814 .01 3 74 98
i 900 124.832 .01 3 74 102
i 900 124.832 .01 4 74 73
i 900 124.839 .01 2 74 61
i 900 125.019 .01 5 74 93
i 900 125.062 .01 2 74 64
i 900 125.194 .01 4 74 70
i 900 125.334 .01 3 74 99
i 900 125.364 .01 2 74 67
i 900 125.375 .01 3 74 94
i 900 125.415 .01 3 74 91
i 900 125.476 .01 4 74 67
i 900 125.829 .01 2 74 70
i 900 125.916 .01 3 74 89
i 900 125.919 .01 4 74 64
i 900 125.956 .01 3 74 86
i 900 125.977 .01 3 74 81
i 900 125.996 .01 3 74 75
i 900 126.017 .01 3 74 71
i 900 126.058 .01 3 74 68
i 900 126.269 .01 2 74 73
i 900 126.358 .01 4 74 62
i 900 126.476 .01 5 74 94
i 900 126.5   .01 3 74 70
i 900 126.536 .01 3 74 75
i 900 126.573 .01 3 74 81
i 900 126.602 .01 3 74 85
i 900 126.771 .01 2 74 76
i 900 126.9   .01 4 74 60
i 900 127.031 .01 2 74 79
i 900 127.057 .01 3 74 88
i 900 127.125 .01 3 74 93
i 900 127.142 .01 3 74 98
i 900 127.161 .01 3 74 102
i 900 127.183 .01 3 74 105
i 900 127.273 .01 2 74 82
i 900 127.281 .01 3 74 108
i 900 127.303 .01 4 74 59
i 900 127.495 .01 2 74 85
i 900 127.643 .01 3 74 105
i 900 127.664 .01 3 74 101
i 900 127.683 .01 3 74 97
i 900 127.706 .01 4 74 61
i 900 127.744 .01 3 74 94
i 900 127.796 .01 2 74 88
i 900 127.932 .01 5 74 95
i 900 127.965 .01 4 74 64
i 900 128.058 .01 2 74 91
i 900 128.224 .01 3 74 93
i 900 128.266 .01 3 74 88
i 900 128.267 .01 4 74 67
i 900 128.286 .01 3 74 84
i 900 128.308 .01 3 74 80
i 900 128.325 .01 3 74 75
i 900 128.341 .01 2 74 94
i 900 128.347 .01 3 74 72
i 900 128.365 .01 3 74 69
i 900 128.447 .01 6 16 26
i 900 128.447 .01 6 17 0
i 900 128.447 .01 6 18 68
i 900 128.447 .01 6 19 127
i 900 128.447 .01 6 71 109
i 900 128.447 .01 6 72 30
i 900 128.447 .01 6 72 27
i 900 128.447 .01 6 73 2
i 900 128.447 .01 6 74 79
i 900 128.447 .01 6 74 84
i 900 128.447 .01 6 74 88
i 900 128.447 .01 6 74 83
i 900 128.447 .01 6 74 79
i 900 128.447 .01 6 74 75
i 900 128.447 .01 6 74 72
i 900 128.447 .01 6 74 75
i 900 128.447 .01 6 75 2
i 900 128.447 .01 6 75 5
i 900 128.447 .01 6 75 2
i 900 128.447 .01 6 76 61
i 900 128.447 .01 6 77 101
i 900 128.447 .01 6 78 8
i 900 128.447 .01 6 78 11
i 900 128.447 .01 6 80 62
i 900 128.447 .01 6 81 125
i 900 128.447 .01 6 82 67
i 900 128.447 .01 6 83 29
i 900 128.589 .01 4 74 70
i 900 128.684 .01 2 74 97
i 900 128.808 .01 3 74 70
i 900 128.848 .01 3 74 74
i 900 128.887 .01 3 74 78
i 900 128.909 .01 4 74 73
i 900 128.928 .01 3 74 81
i 900 128.971 .01 3 74 85
i 900 129.004 .01 2 74 100
i 900 129.029 .01 3 74 88
i 900 129.306 .01 2 74 103
i 900 129.311 .01 4 74 76
i 900 129.388 .01 5 74 96
i 900 129.411 .01 3 74 91
i 900 129.451 .01 3 74 95
i 900 129.471 .01 3 74 98
i 900 129.528 .01 2 74 106
i 900 129.637 .01 4 77 87
i 900 129.69  .01 4 74 79
i 900 129.778 .01 4 77 84
i 900 129.91  .01 2 74 109
i 900 129.938 .01 4 77 81
i 900 129.954 .01 3 74 97
i 900 129.954 .01 4 74 82
i 900 129.973 .01 3 74 94
i 900 130.015 .01 3 74 89
i 900 130.033 .01 3 74 86
i 900 130.07  .01 3 74 83
i 900 130.214 .01 4 74 85
i 900 130.273 .01 2 74 112
i 900 130.394 .01 4 74 88
i 900 130.433 .01 2 74 115
i 900 130.515 .01 4 74 91
i 900 130.597 .01 3 74 81
i 900 130.615 .01 3 74 78
i 900 130.636 .01 3 74 75
i 900 130.655 .01 3 74 72
i 900 130.695 .01 4 74 94
i 900 130.717 .01 3 74 69
i 900 130.735 .01 2 74 118
i 900 130.937 .01 4 74 97
i 900 130.99  .01 5 74 97
i 900 131.096 .01 4 74 100
i 900 131.119 .01 2 74 115
i 900 131.239 .01 3 74 68
i 900 131.258 .01 2 74 112
i 900 131.298 .01 3 74 64
i 900 131.34  .01 3 74 60
i 900 131.34  .01 4 74 103
i 900 131.36  .01 2 74 109
i 900 131.501 .01 2 74 106
i 900 131.599 .01 4 74 106
i 900 131.603 .01 2 74 103
i 900 131.682 .01 2 74 100
i 900 131.763 .01 2 74 97
i 900 131.781 .01 4 74 109
i 900 131.843 .01 2 74 94
i 900 131.86  .01 3 74 58
i 900 131.921 .01 3 74 54
i 900 131.944 .01 2 74 91
i 900 132.065 .01 2 74 88
i 900 132.143 .01 4 74 112
i 900 132.246 .01 2 74 85
i 900 132.33  .01 2 74 82
i 900 132.34  .01 5 74 98
i 900 132.413 .01 2 74 79
i 900 132.422 .01 4 74 115
i 900 132.45  .01 2 74 76
i 900 132.511 .01 2 74 73
i 900 132.591 .01 2 74 70
i 900 132.815 .01 5 71 109
i 900 132.815 .01 5 74 103
i 900 132.815 .01 5 77 93
i 900 132.825 .01 4 74 114
i 900 133.107 .01 4 74 111
i 900 133.356 .01 2 74 55
i 900 133.379 .01 3 74 72
i 900 133.419 .01 3 74 76
i 900 133.427 .01 4 74 108
i 900 133.63  .01 4 74 105
i 900 133.658 .01 2 74 58
i 900 133.659 .01 3 74 79
i 900 133.699 .01 3 74 82
i 900 133.739 .01 3 74 85
i 900 133.841 .01 3 74 88
i 900 133.848 .01 4 74 102
i 900 134.07  .01 4 74 99
i 900 134.095 .01 4 77 83
i 900 134.159 .01 2 74 61
i 900 134.181 .01 3 74 91
i 900 134.241 .01 3 74 94
i 900 134.271 .01 4 74 96
i 900 134.284 .01 3 74 97
i 900 134.322 .01 3 74 101
i 900 134.342 .01 3 74 104
i 900 134.382 .01 2 74 64
i 900 134.382 .01 3 74 107
i 900 134.552 .01 4 74 93
i 900 134.663 .01 3 74 102
i 900 134.683 .01 3 74 99
i 900 134.684 .01 2 74 67
i 900 134.726 .01 3 74 95
i 900 134.781 .01 3 74 92
i 900 134.843 .01 3 74 88
i 900 134.853 .01 4 74 90
i 900 134.863 .01 3 74 85
i 900 134.904 .01 3 74 82
i 900 135.14  .01 4 77 84
i 900 135.149 .01 2 74 70
i 900 135.266 .01 3 74 79
i 900 135.275 .01 4 74 88
i 900 135.302 .01 4 77 87
i 900 135.305 .01 3 74 76
i 900 135.346 .01 3 74 72
i 900 135.386 .01 3 74 69
i 900 135.406 .01 3 74 66
i 900 135.438 .01 4 77 90
i 900 135.447 .01 3 74 62
i 900 135.561 .01 4 77 93
i 900 135.59  .01 2 74 73
i 900 135.677 .01 4 74 86
i 900 135.681 .01 4 77 96
i 900 135.826 .01 3 74 67
i 900 135.868 .01 3 74 71
i 900 135.928 .01 3 74 74
i 900 135.991 .01 3 74 79
i 900 135.996 .01 4 74 83
i 900 136.047 .01 3 74 82
i 900 136.091 .01 2 74 76
i 900 136.129 .01 3 74 85
i 900 136.352 .01 2 74 79
i 900 136.389 .01 3 74 88
i 900 136.432 .01 3 74 91
i 900 136.439 .01 4 74 80
i 900 136.489 .01 3 74 94
i 900 136.55  .01 3 74 97
i 900 136.593 .01 2 74 82
i 900 136.612 .01 3 74 100
i 900 136.671 .01 3 74 103
i 900 136.815 .01 2 74 85
i 900 136.841 .01 4 74 78
i 900 136.972 .01 3 74 99
i 900 137.011 .01 3 74 95
i 900 137.052 .01 3 74 92
i 900 137.113 .01 3 74 88
i 900 137.116 .01 2 74 88
i 900 137.15  .01 3 74 84
i 900 137.303 .01 4 74 75
i 900 137.379 .01 2 74 91
i 900 137.516 .01 3 74 81
i 900 137.555 .01 3 74 77
i 900 137.595 .01 3 74 73
i 900 137.618 .01 3 74 70
i 900 137.635 .01 3 74 67
i 900 137.655 .01 3 74 63
i 900 137.661 .01 2 74 94
i 900 137.675 .01 3 74 59
i 900 137.697 .01 3 74 56
i 900 137.735 .01 3 74 53
i 900 137.837 .01 3 74 50
i 900 138.005 .01 2 74 97
i 900 138.078 .01 3 74 53
i 900 138.089 .01 4 74 73
i 900 138.097 .01 3 74 56
i 900 138.116 .01 3 74 60
i 900 138.137 .01 3 74 63
i 900 138.158 .01 3 74 66
i 900 138.195 .01 3 74 69
i 900 138.257 .01 3 74 72
i 900 138.324 .01 2 74 100
i 900 138.389 .01 4 74 70
i 900 138.626 .01 2 74 103
i 900 138.68  .01 3 74 75
i 900 138.721 .01 3 74 80
i 900 138.739 .01 3 74 83
i 900 138.769 .01 4 74 67
i 900 138.779 .01 3 74 87
i 900 138.848 .01 2 74 106
i 900 138.86  .01 3 74 90
i 900 138.96  .01 3 74 93
i 900 139.022 .01 3 74 96
i 900 139.231 .01 2 74 109
i 900 139.302 .01 3 74 93
i 900 139.342 .01 3 74 89
i 900 139.354 .01 4 74 65
i 900 139.363 .01 3 74 86
i 900 139.442 .01 3 74 83
i 900 139.504 .01 3 74 80
i 900 139.563 .01 3 74 76
i 900 139.593 .01 2 74 112
i 900 139.754 .01 2 74 115
i 900 139.834 .01 4 74 63
i 900 139.904 .01 3 74 73
i 900 139.944 .01 3 74 68
i 900 139.965 .01 3 74 65
i 900 140.005 .01 3 74 61
i 900 140.045 .01 3 74 57
i 900 140.056 .01 2 74 118
i 900 140.226 .01 3 74 54
i 900 140.296 .01 4 74 64
i 900 140.439 .01 2 74 115
i 900 140.447 .01 3 74 58
i 900 140.487 .01 3 74 63
i 900 140.506 .01 3 74 66
i 900 140.528 .01 3 74 70
i 900 140.567 .01 3 74 73
i 900 140.579 .01 2 74 112
i 900 140.616 .01 4 74 67
i 900 140.667 .01 3 74 76
i 900 140.681 .01 2 74 109
i 900 140.777 .01 4 74 70
i 900 140.788 .01 3 74 79
i 900 140.822 .01 2 74 106
i 900 140.923 .01 2 74 103
i 900 141.002 .01 2 74 100
i 900 141.068 .01 3 74 83
i 900 141.084 .01 2 74 97
i 900 141.09  .01 3 74 87
i 900 141.113 .01 3 74 90
i 900 141.13  .01 3 74 93
i 900 141.164 .01 2 74 94
i 900 141.198 .01 4 74 73
i 900 141.264 .01 2 74 91
i 900 141.309 .01 3 74 96
i 900 141.386 .01 2 74 88
i 900 141.388 .01 3 74 99
i 900 141.5   .01 4 74 76
i 900 141.567 .01 2 74 85
i 900 141.631 .01 3 74 95
i 900 141.65  .01 2 74 82
i 900 141.671 .01 3 74 90
i 900 141.692 .01 3 74 87
i 900 141.733 .01 2 74 79
i 900 141.771 .01 2 74 76
i 900 141.772 .01 3 74 84
i 900 141.812 .01 3 74 81
i 900 141.831 .01 2 74 73
i 900 141.832 .01 3 74 78
i 900 141.873 .01 3 74 74
i 900 141.911 .01 2 74 70
i 900 141.944 .01 4 74 79
i 900 142.203 .01 4 74 82
i 900 142.295 .01 3 74 73
i 900 142.334 .01 3 74 70
i 900 142.374 .01 3 74 65
i 900 142.394 .01 3 74 62
i 900 142.414 .01 3 74 59
i 900 142.454 .01 3 74 55
i 900 142.55  .01 4 77 99
i 900 142.585 .01 4 74 85
i 900 142.676 .01 2 74 55
i 900 142.795 .01 3 74 59
i 900 142.835 .01 3 74 63
i 900 142.897 .01 3 74 67
i 900 142.937 .01 3 74 72
i 900 142.959 .01 3 74 76
i 900 142.978 .01 2 74 58
i 900 142.996 .01 3 74 80
i 900 143.248 .01 4 74 87
i 900 143.292 .01 4 77 98
i 900 143.398 .01 3 74 82
i 900 143.438 .01 3 74 85
i 900 143.479 .01 2 74 61
i 900 143.479 .01 3 74 90
i 900 143.519 .01 3 74 93
i 900 143.574 .01 4 77 95
i 900 143.639 .01 3 74 96
i 900 143.689 .01 4 74 90
i 900 143.703 .01 2 74 64
i 900 143.703 .01 3 74 99
i 900 143.783 .01 3 74 102
i 900 144.005 .01 2 74 67
i 900 144.041 .01 3 74 99
i 900 144.062 .01 3 74 96
i 900 144.081 .01 3 74 93
i 900 144.121 .01 3 74 90
i 900 144.171 .01 4 74 93
i 900 144.222 .01 3 74 87
i 900 144.279 .01 3 74 84
i 900 144.47  .01 2 74 70
i 900 144.544 .01 3 74 81
i 900 144.573 .01 4 74 96
i 900 144.603 .01 3 74 78
i 900 144.643 .01 3 74 73
i 900 144.664 .01 3 74 70
i 900 144.683 .01 3 74 65
i 900 144.704 .01 3 74 61
i 900 144.745 .01 3 74 56
i 900 144.894 .01 4 74 99
i 900 144.91  .01 2 74 73
i 900 145.188 .01 3 74 58
i 900 145.205 .01 3 74 62
i 900 145.226 .01 3 74 67
i 900 145.246 .01 3 74 71
i 900 145.285 .01 3 74 75
i 900 145.336 .01 4 74 102
i 900 145.411 .01 2 74 76
i 900 145.597 .01 4 74 105
i 900 145.672 .01 2 74 79
i 900 145.767 .01 3 74 76
i 900 145.808 .01 3 74 81
i 900 145.829 .01 3 74 85
i 900 145.848 .01 3 74 88
i 900 145.868 .01 3 74 91
i 900 145.914 .01 2 74 82
i 900 146.019 .01 4 74 108
i 900 146.136 .01 2 74 85
i 900 146.323 .01 3 74 76
i 900 146.351 .01 3 74 89
i 900 146.391 .01 3 74 85
i 900 146.41  .01 3 74 82
i 900 146.437 .01 2 74 88
i 900 146.451 .01 3 74 78
i 900 146.501 .01 4 74 111
i 900 146.55  .01 3 74 75
i 900 146.699 .01 2 74 91
i 900 146.932 .01 3 74 72
i 900 146.973 .01 3 74 67
i 900 146.981 .01 4 74 114
i 900 146.982 .01 2 74 94
i 900 146.993 .01 3 74 64
i 900 147.033 .01 3 74 59
i 900 147.073 .01 3 74 56
i 900 147.214 .01 3 74 53
i 900 147.325 .01 2 74 97
i 900 147.405 .01 4 74 116
i 900 147.535 .01 3 74 56
i 900 147.555 .01 3 74 59
i 900 147.596 .01 3 74 62
i 900 147.644 .01 2 74 100
i 900 147.655 .01 3 74 65
i 900 147.694 .01 3 74 69
i 900 147.737 .01 3 74 72
i 900 147.774 .01 3 74 75
i 900 147.777 .01 3 74 78
i 900 147.826 .01 4 74 119
i 900 147.947 .01 2 74 103
i 900 148.016 .01 3 74 81
i 900 148.118 .01 3 74 84
i 900 148.169 .01 2 74 106
i 900 148.217 .01 3 74 87
i 900 148.258 .01 3 74 80
i 900 148.258 .01 3 74 88
i 900 148.268 .01 4 74 122
i 900 148.318 .01 3 74 91
i 900 148.38  .01 3 74 95
i 900 148.44  .01 3 74 98
i 900 148.479 .01 3 74 81
i 900 148.529 .01 4 74 119
i 900 148.551 .01 2 74 109
i 900 148.641 .01 3 74 98
i 900 148.68  .01 3 74 95
i 900 148.72  .01 3 74 91
i 900 148.749 .01 4 74 116
i 900 148.779 .01 3 74 88
i 900 148.82  .01 3 74 85
i 900 148.86  .01 3 74 81
i 900 148.914 .01 2 74 112
i 900 148.92  .01 3 74 78
i 900 148.931 .01 4 74 113
i 900 149.074 .01 2 74 115
i 900 149.252 .01 4 74 110
i 900 149.323 .01 3 74 76
i 900 149.363 .01 3 74 72
i 900 149.376 .01 2 74 118
i 900 149.382 .01 3 74 69
i 900 149.403 .01 3 74 66
i 900 149.422 .01 3 74 63
i 900 149.442 .01 3 74 60
i 900 149.484 .01 3 74 57
i 900 149.493 .01 4 74 107
i 900 149.712 .01 4 74 104
i 900 149.76  .01 2 74 115
i 900 149.885 .01 3 74 60
i 900 149.899 .01 2 74 112
i 900 149.905 .01 3 74 63
i 900 149.914 .01 4 74 101
i 900 149.965 .01 3 74 66
i 900 150.001 .01 2 74 109
i 900 150.005 .01 3 74 72
i 900 150.012 .01 3 74 83
i 900 150.025 .01 3 74 76
i 900 150.046 .01 3 74 80
i 900 150.086 .01 3 74 83
i 900 150.142 .01 2 74 106
i 900 150.177 .01 4 74 98
i 900 150.244 .01 2 74 103
i 900 150.323 .01 2 74 100
i 900 150.356 .01 4 74 95
i 900 150.404 .01 2 74 97
i 900 150.467 .01 3 74 87
i 900 150.484 .01 2 74 94
i 900 150.488 .01 3 74 90
i 900 150.502 .01 4 77 97
i 900 150.505 .01 3 74 94
i 900 150.547 .01 3 74 98
i 900 150.585 .01 2 74 91
i 900 150.627 .01 3 74 101
i 900 150.636 .01 3 74 86
i 900 150.647 .01 3 74 103
i 900 150.677 .01 4 74 92
i 900 150.688 .01 3 74 106
i 900 150.706 .01 2 74 88
i 900 150.749 .01 3 74 109
i 900 150.887 .01 2 74 85
i 900 150.899 .01 4 74 89
i 900 150.971 .01 2 74 82
i 900 151.01  .01 3 74 106
i 900 151.028 .01 3 74 102
i 900 151.051 .01 3 74 98
i 900 151.053 .01 2 74 79
i 900 151.069 .01 3 74 95
i 900 151.09  .01 3 74 92
i 900 151.091 .01 2 74 76
i 900 151.13  .01 3 74 89
i 900 151.152 .01 2 74 73
i 900 151.17  .01 3 74 86
i 900 151.232 .01 2 74 70
i 900 151.25  .01 3 74 83
i 900 151.26  .01 4 74 86
i 900 151.402 .01 3 74 87
i 900 151.58  .01 4 74 83
i 900 151.653 .01 3 74 82
i 900 151.692 .01 3 74 78
i 900 151.712 .01 3 74 75
i 900 151.732 .01 3 74 72
i 900 151.752 .01 3 74 69
i 900 151.772 .01 3 74 66
i 900 151.812 .01 3 74 62
i 900 151.863 .01 4 74 80
i 900 151.996 .01 2 74 55
i 900 152.044 .01 3 74 88
i 900 152.154 .01 3 74 64
i 900 152.255 .01 3 74 70
i 900 152.274 .01 3 74 74
i 900 152.292 .01 3 74 77
i 900 152.298 .01 2 74 58
i 900 152.314 .01 3 74 80
i 900 152.323 .01 4 74 78
i 900 152.387 .01 3 74 89
i 900 152.716 .01 3 74 83
i 900 152.756 .01 3 74 88
i 900 152.777 .01 3 74 92
i 900 152.796 .01 3 74 95
i 900 152.8   .01 2 74 61
i 900 152.815 .01 3 74 98
i 900 152.857 .01 3 74 101
i 900 152.937 .01 3 74 104
i 900 152.996 .01 3 74 107
i 900 153.023 .01 2 74 64
i 900 153.065 .01 4 74 75
i 900 153.15  .01 3 74 91
i 900 153.256 .01 3 74 105
i 900 153.298 .01 3 74 99
i 900 153.318 .01 3 74 95
i 900 153.325 .01 2 74 67
i 900 153.337 .01 3 74 92
i 900 153.398 .01 3 74 89
i 900 153.689 .01 4 74 72
i 900 153.695 .01 3 74 92
i 900 153.79  .01 2 74 70
i 900 153.863 .01 3 74 88
i 900 153.881 .01 3 74 85
i 900 153.9   .01 3 74 82
i 900 153.92  .01 3 74 77
i 900 153.96  .01 3 74 73
i 900 154.059 .01 3 74 93
i 900 154.062 .01 3 74 70
i 900 154.152 .01 4 74 69
i 900 154.231 .01 2 74 73
i 900 154.3   .01 3 74 94
i 900 154.453 .01 4 74 66
i 900 154.465 .01 3 74 70
i 900 154.482 .01 3 74 73
i 900 154.504 .01 3 74 77
i 900 154.522 .01 3 74 81
i 900 154.563 .01 3 74 84
i 900 154.723 .01 3 74 87
i 900 154.724 .01 3 74 96
i 900 154.732 .01 2 74 76
i 900 154.784 .01 3 74 88
i 900 154.894 .01 4 74 63
i 900 154.906 .01 3 74 97
i 900 154.993 .01 2 74 79
i 900 155.065 .01 3 74 89
i 900 155.106 .01 3 74 94
i 900 155.146 .01 3 74 98
i 900 155.176 .01 4 74 60
i 900 155.234 .01 2 74 82
i 900 155.264 .01 3 74 101
i 900 155.366 .01 3 74 104
i 900 155.456 .01 2 74 85
i 900 155.608 .01 3 74 99
i 900 155.627 .01 3 74 95
i 900 155.669 .01 3 74 91
i 900 155.693 .01 3 74 98
i 900 155.706 .01 3 74 90
i 900 155.714 .01 3 74 99
i 900 155.754 .01 3 74 102
i 900 155.757 .01 2 74 88
i 900 155.779 .01 4 74 57
i 900 156.019 .01 2 74 91
i 900 156.173 .01 3 74 89
i 900 156.209 .01 3 74 86
i 900 156.232 .01 3 74 83
i 900 156.271 .01 3 74 78
i 900 156.29  .01 3 74 75
i 900 156.302 .01 2 74 94
i 900 156.33  .01 3 74 72
i 900 156.42  .01 4 74 56
i 900 156.646 .01 2 74 97
i 900 156.647 .01 4 77 96
i 900 156.741 .01 4 74 59
i 900 156.792 .01 3 74 75
i 900 156.812 .01 3 74 79
i 900 156.834 .01 3 74 82
i 900 156.926 .01 3 74 104
i 900 156.965 .01 2 74 100
i 900 156.972 .01 3 74 84
i 900 156.984 .01 4 74 62
i 900 157.048 .01 4 77 93
i 900 157.184 .01 4 74 65
i 900 157.267 .01 2 74 103
i 900 157.29  .01 4 77 90
i 900 157.415 .01 3 74 87
i 900 157.444 .01 4 74 68
i 900 157.455 .01 3 74 93
i 900 157.474 .01 3 74 98
i 900 157.489 .01 2 74 106
i 900 157.516 .01 3 74 102
i 900 157.664 .01 4 74 71
i 900 157.751 .01 3 74 106
i 900 157.847 .01 4 74 74
i 900 157.871 .01 2 74 109
i 900 157.897 .01 3 74 102
i 900 157.917 .01 3 74 99
i 900 157.957 .01 3 74 95
i 900 157.972 .01 4 77 88
i 900 157.997 .01 3 74 92
i 900 158.129 .01 4 74 77
i 900 158.234 .01 2 74 112
i 900 158.288 .01 4 74 80
i 900 158.394 .01 2 74 115
i 900 158.46  .01 3 74 108
i 900 158.479 .01 3 74 91
i 900 158.519 .01 3 74 87
i 900 158.54  .01 3 74 84
i 900 158.559 .01 3 74 80
i 900 158.579 .01 3 74 76
i 900 158.61  .01 4 74 83
i 900 158.697 .01 2 74 118
i 900 158.831 .01 4 74 86
i 900 159.08  .01 2 74 115
i 900 159.102 .01 3 74 79
i 900 159.112 .01 4 74 89
i 900 159.142 .01 3 74 83
i 900 159.182 .01 3 74 86
i 900 159.22  .01 2 74 112
i 900 159.322 .01 2 74 109
i 900 159.413 .01 4 74 92
i 900 159.462 .01 2 74 106
i 900 159.539 .01 4 77 86
i 900 159.564 .01 2 74 103
i 900 159.643 .01 2 74 100
i 900 159.704 .01 3 74 89
i 900 159.724 .01 2 74 97
i 900 159.734 .01 4 74 95
i 900 159.744 .01 3 74 94
i 900 159.764 .01 3 74 98
i 900 159.784 .01 3 74 101
i 900 159.805 .01 2 74 94
i 900 159.905 .01 2 74 91
i 900 160.027 .01 2 74 88
i 900 160.076 .01 4 74 98
i 900 160.17  .01 3 74 109
i 900 160.267 .01 3 74 100
i 900 160.286 .01 3 74 97
i 900 160.306 .01 3 74 92
i 900 160.329 .01 3 74 88
i 900 160.377 .01 4 74 101
i 900 160.777 .01 3 83 104
i 900 160.777 .01 4 74 81
i 900 160.777 .01 4 83 0
i 900 160.777 .01 5 74 92
i 900 160.922 .01 5 74 96
i 900 161.068 .01 5 74 100
i 900 161.153 .01 2 74 80
i 900 161.211 .01 2 74 77
i 900 161.214 .01 4 83 3
i 900 161.214 .01 5 74 104
i 900 161.359 .01 5 74 108
i 900 161.413 .01 2 74 74
i 900 161.505 .01 5 74 112
i 900 161.65  .01 4 83 6
i 900 161.65  .01 5 74 116
i 900 161.781 .01 5 74 120
i 900 161.818 .01 5 74 116
i 900 161.854 .01 2 74 75
i 900 161.854 .01 5 74 111
i 900 161.891 .01 5 74 107
i 900 161.927 .01 5 74 102
i 900 161.964 .01 5 74 98
i 900 162     .01 5 74 93
i 900 162.036 .01 5 74 88
i 900 162.073 .01 5 74 84
i 900 162.087 .01 4 83 9
i 900 162.095 .01 2 74 78
i 900 162.109 .01 5 74 79
i 900 162.146 .01 5 74 75
i 900 162.182 .01 5 74 70
i 900 162.218 .01 5 74 66
i 900 162.254 .01 2 74 81
i 900 162.255 .01 5 74 61
i 900 162.283 .01 5 74 57
i 900 162.319 .01 5 74 61
i 900 162.356 .01 5 74 65
i 900 162.392 .01 5 74 69
i 900 162.428 .01 5 74 73
i 900 162.465 .01 5 74 78
i 900 162.501 .01 5 74 82
i 900 162.517 .01 2 74 84
i 900 162.524 .01 4 74 82
i 900 162.524 .01 4 83 12
i 900 162.528 .01 4 77 98
i 900 162.533 .01 5 74 86
i 900 162.596 .01 2 74 87
i 900 162.737 .01 2 74 90
i 900 162.817 .01 2 74 94
i 900 162.898 .01 2 74 97
i 900 162.959 .01 2 74 100
i 900 162.961 .01 4 83 15
i 900 163.018 .01 2 74 103
i 900 163.081 .01 2 74 107
i 900 163.139 .01 2 74 111
i 900 163.239 .01 2 74 115
i 900 163.398 .01 4 83 18
i 900 163.46  .01 2 74 111
i 900 163.5   .01 2 74 107
i 900 163.541 .01 2 74 103
i 900 163.552 .01 5 74 87
i 900 163.58  .01 2 74 99
i 900 163.602 .01 2 74 96
i 900 163.62  .01 2 74 93
i 900 163.641 .01 2 74 90
i 900 163.661 .01 2 74 87
i 900 163.681 .01 2 74 84
i 900 163.701 .01 2 74 80
i 900 163.721 .01 2 74 77
i 900 163.761 .01 2 74 74
i 900 163.835 .01 4 83 21
i 900 164.063 .01 2 74 77
i 900 164.113 .01 4 77 100
i 900 164.125 .01 2 74 80
i 900 164.126 .01 4 74 83
i 900 164.244 .01 2 74 83
i 900 164.272 .01 4 83 24
i 900 164.404 .01 2 74 86
i 900 164.426 .01 5 74 88
i 900 164.487 .01 2 74 89
i 900 164.563 .01 4 83 27
i 900 164.644 .01 2 74 92
i 900 164.766 .01 2 74 95
i 900 164.869 .01 2 74 98
i 900 164.947 .01 2 74 101
i 900 165     .01 4 83 30
i 900 165.027 .01 2 74 104
i 900 165.127 .01 2 74 107
i 900 165.227 .01 2 74 110
i 900 165.3   .01 5 74 89
i 900 165.328 .01 2 74 113
i 900 165.428 .01 2 74 116
i 900 165.437 .01 4 83 33
i 900 165.488 .01 2 74 119
i 900 165.497 .01 4 77 99
i 900 165.568 .01 2 74 123
i 900 165.669 .01 2 74 126
i 900 165.728 .01 4 74 84
i 900 165.779 .01 4 77 96
i 900 165.869 .01 2 74 123
i 900 165.874 .01 4 83 36
i 900 165.888 .01 2 74 118
i 900 165.91  .01 2 74 110
i 900 165.93  .01 2 74 103
i 900 165.95  .01 2 74 95
i 900 165.971 .01 2 74 87
i 900 165.99  .01 2 74 78
i 900 166.01  .01 2 74 72
i 900 166.033 .01 2 74 68
i 900 166.173 .01 5 74 90
i 900 166.201 .01 4 77 93
i 900 166.272 .01 2 74 73
i 900 166.311 .01 2 74 76
i 900 166.311 .01 4 83 39
i 900 166.353 .01 2 74 79
i 900 166.392 .01 2 74 82
i 900 166.453 .01 2 74 85
i 900 166.512 .01 2 74 89
i 900 166.593 .01 2 74 92
i 900 166.632 .01 2 74 95
i 900 166.664 .01 4 77 91
i 900 166.712 .01 2 74 98
i 900 166.747 .01 4 83 42
i 900 166.814 .01 2 74 101
i 900 166.914 .01 2 74 104
i 900 167.017 .01 2 74 107
i 900 167.164 .01 4 77 88
i 900 167.184 .01 4 83 45
i 900 167.193 .01 5 74 91
i 900 167.195 .01 2 74 110
i 900 167.33  .01 4 74 85
i 900 167.335 .01 2 74 113
i 900 167.459 .01 2 74 116
i 900 167.578 .01 2 74 119
i 900 167.621 .01 4 83 48
i 900 167.68  .01 2 74 123
i 900 167.687 .01 4 77 86
i 900 167.76  .01 2 74 126
i 900 168.058 .01 4 83 51
i 900 168.067 .01 5 74 92
i 900 168.214 .01 2 74 124
i 900 168.239 .01 2 74 119
i 900 168.26  .01 2 74 116
i 900 168.281 .01 2 74 112
i 900 168.3   .01 2 74 108
i 900 168.311 .01 4 77 84
i 900 168.32  .01 2 74 103
i 900 168.339 .01 2 74 99
i 900 168.349 .01 4 83 54
i 900 168.36  .01 2 74 96
i 900 168.38  .01 2 74 93
i 900 168.4   .01 2 74 90
i 900 168.422 .01 2 74 86
i 900 168.44  .01 2 74 81
i 900 168.461 .01 2 74 76
i 900 168.478 .01 2 74 72
i 900 168.521 .01 2 74 69
i 900 168.761 .01 2 74 72
i 900 168.786 .01 4 83 57
i 900 168.822 .01 2 74 75
i 900 168.882 .01 2 74 79
i 900 168.922 .01 2 74 82
i 900 168.932 .01 4 74 86
i 900 168.94  .01 5 74 93
i 900 169     .01 2 74 85
i 900 169.055 .01 4 77 81
i 900 169.103 .01 2 74 88
i 900 169.203 .01 2 74 91
i 900 169.223 .01 4 83 60
i 900 169.284 .01 2 74 94
i 900 169.386 .01 2 74 97
i 900 169.465 .01 2 74 100
i 900 169.545 .01 2 74 103
i 900 169.607 .01 2 74 106
i 900 169.66  .01 4 83 63
i 900 169.687 .01 2 74 109
i 900 169.773 .01 4 77 79
i 900 169.806 .01 2 74 112
i 900 169.814 .01 5 74 94
i 900 169.866 .01 2 74 116
i 900 170.027 .01 2 74 113
i 900 170.067 .01 2 74 109
i 900 170.097 .01 3 83 109
i 900 170.097 .01 4 83 66
i 900 170.198 .01 4 77 78
i 900 170.21  .01 2 74 106
i 900 170.394 .01 2 74 103
i 900 170.534 .01 4 74 87
i 900 170.534 .01 4 83 69
i 900 170.609 .01 2 74 100
i 900 170.619 .01 4 77 76
i 900 170.629 .01 2 74 94
i 900 170.652 .01 2 74 87
i 900 170.669 .01 2 74 80
i 900 170.689 .01 2 74 75
i 900 170.706 .01 5 74 95
i 900 170.733 .01 2 74 72
i 900 170.779 .01 5 74 98
i 900 170.852 .01 5 74 102
i 900 170.862 .01 4 83 72
i 900 170.925 .01 5 74 105
i 900 170.953 .01 2 74 75
i 900 170.99  .01 2 74 79
i 900 170.997 .01 5 74 109
i 900 171.07  .01 5 74 112
i 900 171.112 .01 2 74 82
i 900 171.119 .01 5 74 115
i 900 171.192 .01 2 74 85
i 900 171.192 .01 5 74 112
i 900 171.231 .01 2 74 88
i 900 171.241 .01 4 77 74
i 900 171.264 .01 5 74 109
i 900 171.291 .01 2 74 91
i 900 171.337 .01 5 74 106
i 900 171.41  .01 5 74 103
i 900 171.451 .01 2 74 94
i 900 171.483 .01 5 74 99
i 900 171.545 .01 5 74 96
i 900 171.573 .01 2 74 98
i 900 171.59  .01 4 83 71
i 900 171.602 .01 2 74 95
i 900 171.618 .01 5 74 100
i 900 171.675 .01 2 74 99
i 900 171.69  .01 5 74 105
i 900 171.734 .01 2 74 102
i 900 171.763 .01 5 74 109
i 900 171.794 .01 2 74 105
i 900 171.823 .01 4 77 71
i 900 171.836 .01 5 74 114
i 900 171.874 .01 2 74 108
i 900 171.909 .01 5 74 118
i 900 171.954 .01 2 74 111
i 900 171.978 .01 5 74 123
i 900 172.014 .01 5 74 118
i 900 172.051 .01 5 74 113
i 900 172.075 .01 2 74 114
i 900 172.087 .01 5 74 108
i 900 172.124 .01 5 74 103
i 900 172.136 .01 4 74 88
i 900 172.16  .01 5 74 98
i 900 172.172 .01 4 83 70
i 900 172.194 .01 2 74 110
i 900 172.197 .01 5 74 93
i 900 172.306 .01 4 77 68
i 900 172.525 .01 4 77 65
i 900 172.627 .01 2 74 107
i 900 172.88  .01 2 74 102
i 900 172.898 .01 2 74 96
i 900 172.9   .01 4 83 69
i 900 172.919 .01 2 74 88
i 900 172.928 .01 4 77 63
i 900 172.937 .01 2 74 80
i 900 172.959 .01 2 74 73
i 900 172.978 .01 2 74 70
i 900 173.021 .01 2 74 67
i 900 173.047 .01 4 77 60
i 900 173.26  .01 2 74 70
i 900 173.271 .01 4 77 57
i 900 173.442 .01 2 74 73
i 900 173.483 .01 4 83 68
i 900 173.501 .01 2 74 76
i 900 173.561 .01 2 74 79
i 900 173.591 .01 4 77 54
i 900 173.622 .01 2 74 82
i 900 173.681 .01 2 74 85
i 900 173.706 .01 4 74 89
i 900 173.761 .01 2 74 88
i 900 173.843 .01 2 74 91
i 900 173.942 .01 2 74 94
i 900 173.973 .01 4 77 51
i 900 174.084 .01 2 74 97
i 900 174.108 .01 4 74 90
i 900 174.183 .01 2 74 100
i 900 174.211 .01 4 83 67
i 900 174.305 .01 2 74 103
i 900 174.372 .01 4 77 48
i 900 174.444 .01 2 74 106
i 900 174.545 .01 2 74 109
i 900 174.548 .01 4 74 91
i 900 174.686 .01 2 74 112
i 900 174.766 .01 2 74 115
i 900 174.794 .01 4 83 66
i 900 175.052 .01 4 74 92
i 900 175.223 .01 2 74 112
i 900 175.288 .01 2 74 104
i 900 175.306 .01 2 74 93
i 900 175.332 .01 2 74 83
i 900 175.348 .01 2 74 76
i 900 175.368 .01 2 74 72
i 900 175.376 .01 4 83 65
i 900 175.453 .01 4 74 93
i 900 175.608 .01 2 74 76
i 900 175.63  .01 2 74 79
i 900 175.649 .01 2 74 82
i 900 175.731 .01 2 74 85
i 900 175.74  .01 4 77 47
i 900 175.829 .01 2 74 88
i 900 175.891 .01 2 74 91
i 900 175.92  .01 4 77 44
i 900 176.104 .01 4 83 64
i 900 176.116 .01 4 74 95
i 900 176.142 .01 5 74 90
i 900 176.192 .01 2 74 95
i 900 176.212 .01 2 74 98
i 900 176.232 .01 2 74 101
i 900 176.252 .01 2 74 104
i 900 176.353 .01 2 74 107
i 900 176.687 .01 4 83 63
i 900 176.704 .01 2 74 110
i 900 176.758 .01 4 74 97
i 900 176.954 .01 2 74 119
i 900 177.295 .01 2 74 116
i 900 177.322 .01 4 74 99
i 900 177.415 .01 4 83 62
i 900 177.44  .01 2 74 113
i 900 177.517 .01 2 74 104
i 900 177.538 .01 2 74 98
i 900 177.559 .01 2 74 92
i 900 177.578 .01 2 74 86
i 900 177.598 .01 2 74 82
i 900 177.618 .01 2 74 79
i 900 177.823 .01 4 74 100
i 900 177.997 .01 4 83 61
i 900 178.18  .01 2 74 81
i 900 178.184 .01 4 74 103
i 900 178.24  .01 2 74 84
i 900 178.647 .01 4 74 106
i 900 178.726 .01 4 83 60
i 900 179.108 .01 4 74 109
i 900 179.308 .01 4 83 59
i 900 179.69  .01 4 74 112
i 900 179.794 .01 2 74 80
i 900 179.852 .01 2 74 77
i 900 179.869 .01 4 83 58
i 900 180.053 .01 2 74 74
i 900 180.062 .01 5 74 89
i 900 180.172 .01 4 74 114
i 900 180.207 .01 5 74 84
i 900 180.28  .01 5 74 81
i 900 180.353 .01 5 74 78
i 900 180.409 .01 5 74 81
i 900 180.445 .01 5 74 86
i 900 180.482 .01 5 74 90
i 900 180.495 .01 2 74 75
i 900 180.518 .01 5 74 95
i 900 180.555 .01 5 74 99
i 900 180.591 .01 5 74 104
i 900 180.596 .01 4 74 116
i 900 180.627 .01 5 74 108
i 900 180.664 .01 5 74 113
i 900 180.735 .01 2 74 78
i 900 180.743 .01 4 83 59
i 900 180.743 .01 5 74 110
i 900 180.815 .01 5 74 106
i 900 180.888 .01 5 74 102
i 900 180.894 .01 2 74 81
i 900 180.961 .01 5 74 98
i 900 181.034 .01 5 74 93
i 900 181.107 .01 5 74 89
i 900 181.158 .01 2 74 84
i 900 181.19  .01 5 74 93
i 900 181.237 .01 2 74 87
i 900 181.263 .01 5 74 99
i 900 181.336 .01 5 74 105
i 900 181.377 .01 2 74 90
i 900 181.409 .01 5 74 111
i 900 181.457 .01 2 74 94
i 900 181.482 .01 5 74 117
i 900 181.534 .01 5 74 122
i 900 181.539 .01 2 74 97
i 900 181.57  .01 5 74 118
i 900 181.599 .01 2 74 100
i 900 181.607 .01 5 74 114
i 900 181.616 .01 4 83 60
i 900 181.643 .01 5 74 109
i 900 181.659 .01 2 74 103
i 900 181.665 .01 5 74 106
i 900 181.722 .01 2 74 107
i 900 181.78  .01 2 74 111
i 900 181.88  .01 2 74 115
i 900 181.956 .01 5 74 102
i 900 182.101 .01 2 74 111
i 900 182.141 .01 2 74 107
i 900 182.181 .01 4 74 118
i 900 182.182 .01 2 74 103
i 900 182.2   .01 5 74 98
i 900 182.221 .01 2 74 99
i 900 182.243 .01 2 74 96
i 900 182.261 .01 2 74 93
i 900 182.273 .01 5 74 103
i 900 182.281 .01 2 74 90
i 900 182.302 .01 2 74 87
i 900 182.322 .01 2 74 84
i 900 182.342 .01 2 74 80
i 900 182.345 .01 4 83 61
i 900 182.346 .01 5 74 108
i 900 182.362 .01 2 74 77
i 900 182.402 .01 2 74 74
i 900 182.419 .01 5 74 114
i 900 182.491 .01 5 74 119
i 900 182.564 .01 5 74 124
i 900 182.595 .01 5 74 127
i 900 182.631 .01 5 74 124
i 900 182.667 .01 5 74 120
i 900 182.704 .01 2 74 77
i 900 182.704 .01 5 74 116
i 900 182.723 .01 4 74 121
i 900 182.74  .01 5 74 112
i 900 182.766 .01 2 74 80
i 900 182.777 .01 5 74 108
i 900 182.813 .01 5 74 104
i 900 182.849 .01 5 74 100
i 900 182.885 .01 2 74 83
i 900 182.886 .01 5 74 97
i 900 182.914 .01 5 74 93
i 900 182.987 .01 5 74 97
i 900 183.045 .01 2 74 86
i 900 183.059 .01 5 74 101
i 900 183.127 .01 2 74 89
i 900 183.132 .01 5 74 105
i 900 183.205 .01 5 74 109
i 900 183.218 .01 4 83 62
i 900 183.278 .01 5 74 113
i 900 183.285 .01 2 74 92
i 900 183.351 .01 5 74 117
i 900 183.406 .01 2 74 95
i 900 183.411 .01 5 74 121
i 900 183.51  .01 2 74 98
i 900 183.587 .01 2 74 101
i 900 183.667 .01 2 74 104
i 900 183.687 .01 5 74 124
i 900 183.723 .01 5 74 120
i 900 183.76  .01 5 74 115
i 900 183.768 .01 2 74 107
i 900 183.796 .01 5 74 110
i 900 183.832 .01 5 74 105
i 900 183.868 .01 2 74 110
i 900 183.869 .01 5 74 101
i 900 183.905 .01 5 74 96
i 900 183.942 .01 5 74 91
i 900 183.968 .01 2 74 113
i 900 183.978 .01 5 74 86
i 900 184.014 .01 5 74 82
i 900 184.059 .01 5 74 88
i 900 184.069 .01 2 74 116
i 900 184.092 .01 4 83 63
i 900 184.096 .01 5 74 96
i 900 184.129 .01 2 74 119
i 900 184.209 .01 2 74 123
i 900 184.214 .01 4 77 45
i 900 184.309 .01 2 74 126
i 900 184.414 .01 4 77 48
i 900 184.51  .01 2 74 123
i 900 184.529 .01 2 74 118
i 900 184.551 .01 2 74 110
i 900 184.558 .01 4 77 51
i 900 184.57  .01 2 74 103
i 900 184.591 .01 2 74 95
i 900 184.612 .01 2 74 87
i 900 184.631 .01 2 74 78
i 900 184.65  .01 2 74 72
i 900 184.673 .01 2 74 68
i 900 184.675 .01 4 77 54
i 900 184.82  .01 4 83 64
i 900 184.83  .01 5 74 99
i 900 184.857 .01 4 77 57
i 900 184.913 .01 2 74 73
i 900 184.951 .01 2 74 76
i 900 184.994 .01 2 74 79
i 900 185.033 .01 2 74 82
i 900 185.038 .01 4 77 60
i 900 185.053 .01 4 74 120
i 900 185.093 .01 2 74 85
i 900 185.153 .01 2 74 89
i 900 185.217 .01 4 77 63
i 900 185.234 .01 2 74 92
i 900 185.273 .01 2 74 95
i 900 185.353 .01 2 74 98
i 900 185.357 .01 4 77 66
i 900 185.455 .01 2 74 101
i 900 185.539 .01 4 77 69
i 900 185.555 .01 2 74 104
i 900 185.558 .01 5 74 100
i 900 185.658 .01 2 74 107
i 900 185.694 .01 4 83 65
i 900 185.798 .01 4 77 72
i 900 185.836 .01 2 74 110
i 900 185.976 .01 2 74 113
i 900 185.98  .01 4 77 75
i 900 186.099 .01 2 74 116
i 900 186.141 .01 5 74 101
i 900 186.218 .01 2 74 119
i 900 186.32  .01 2 74 123
i 900 186.4   .01 2 74 126
i 900 186.568 .01 4 83 66
i 900 186.854 .01 2 74 124
i 900 186.869 .01 5 74 102
i 900 186.88  .01 2 74 119
i 900 186.9   .01 2 74 116
i 900 186.922 .01 2 74 112
i 900 186.94  .01 2 74 108
i 900 186.961 .01 2 74 103
i 900 186.979 .01 2 74 99
i 900 187.001 .01 2 74 96
i 900 187.021 .01 2 74 93
i 900 187.041 .01 2 74 90
i 900 187.063 .01 2 74 86
i 900 187.081 .01 2 74 81
i 900 187.102 .01 2 74 76
i 900 187.119 .01 2 74 72
i 900 187.161 .01 2 74 69
i 900 187.181 .01 4 74 119
i 900 187.296 .01 4 83 67
i 900 187.402 .01 2 74 72
i 900 187.451 .01 5 74 103
i 900 187.462 .01 2 74 75
i 900 187.523 .01 2 74 79
i 900 187.563 .01 2 74 82
i 900 187.641 .01 2 74 85
i 900 187.683 .01 4 74 117
i 900 187.744 .01 2 74 88
i 900 187.843 .01 2 74 91
i 900 187.925 .01 2 74 94
i 900 188.027 .01 2 74 97
i 900 188.105 .01 2 74 100
i 900 188.125 .01 4 74 114
i 900 188.17  .01 4 83 68
i 900 188.18  .01 5 74 104
i 900 188.186 .01 2 74 103
i 900 188.247 .01 2 74 106
i 900 188.328 .01 2 74 109
i 900 188.425 .01 4 74 111
i 900 188.447 .01 2 74 112
i 900 188.507 .01 2 74 116
i 900 188.667 .01 2 74 113
i 900 188.707 .01 2 74 109
i 900 188.851 .01 2 74 106
i 900 188.866 .01 4 74 108
i 900 188.881 .01 4 83 69
i 900 188.908 .01 5 74 105
i 900 189.035 .01 2 74 103
i 900 189.25  .01 2 74 100
i 900 189.269 .01 2 74 94
i 900 189.292 .01 2 74 87
i 900 189.309 .01 2 74 80
i 900 189.318 .01 4 83 68
i 900 189.328 .01 4 74 105
i 900 189.33  .01 2 74 75
i 900 189.374 .01 2 74 72
i 900 189.451 .01 5 74 106
i 900 189.524 .01 5 74 109
i 900 189.593 .01 2 74 75
i 900 189.597 .01 5 74 113
i 900 189.631 .01 2 74 79
i 900 189.67  .01 5 74 117
i 900 189.743 .01 5 74 121
i 900 189.752 .01 2 74 82
i 900 189.755 .01 4 83 67
i 900 189.789 .01 5 74 124
i 900 189.791 .01 4 74 102
i 900 189.825 .01 5 74 119
i 900 189.832 .01 2 74 85
i 900 189.862 .01 5 74 114
i 900 189.871 .01 2 74 88
i 900 189.898 .01 5 74 109
i 900 189.932 .01 2 74 91
i 900 189.934 .01 5 74 104
i 900 189.971 .01 5 74 99
i 900 190.007 .01 5 74 94
i 900 190.044 .01 5 74 89
i 900 190.08  .01 5 74 84
i 900 190.092 .01 2 74 94
i 900 190.116 .01 5 74 79
i 900 190.155 .01 5 74 82
i 900 190.192 .01 4 83 66
i 900 190.192 .01 5 74 86
i 900 190.214 .01 2 74 98
i 900 190.228 .01 5 74 90
i 900 190.243 .01 2 74 95
i 900 190.254 .01 4 74 99
i 900 190.264 .01 5 74 95
i 900 190.301 .01 5 74 99
i 900 190.315 .01 2 74 99
i 900 190.337 .01 5 74 103
i 900 190.374 .01 5 74 107
i 900 190.375 .01 2 74 102
i 900 190.41  .01 5 74 112
i 900 190.434 .01 2 74 105
i 900 190.447 .01 5 74 116
i 900 190.483 .01 5 74 120
i 900 190.502 .01 5 74 123
i 900 190.514 .01 2 74 108
i 900 190.595 .01 2 74 111
i 900 190.615 .01 4 74 96
i 900 190.629 .01 4 83 65
i 900 190.648 .01 5 74 120
i 900 190.716 .01 2 74 114
i 900 190.764 .01 5 74 117
i 900 190.801 .01 5 74 112
i 900 190.835 .01 2 74 110
i 900 190.837 .01 5 74 106
i 900 190.874 .01 5 74 101
i 900 190.91  .01 5 74 95
i 900 190.947 .01 5 74 90
i 900 190.967 .01 5 74 86
i 900 191.017 .01 4 74 93
i 900 191.065 .01 4 83 64
i 900 191.268 .01 2 74 107
i 900 191.457 .01 4 74 90
i 900 191.502 .01 4 83 63
i 900 191.521 .01 2 74 102
i 900 191.539 .01 2 74 96
i 900 191.559 .01 2 74 88
i 900 191.578 .01 2 74 80
i 900 191.599 .01 2 74 73
i 900 191.619 .01 2 74 70
i 900 191.661 .01 2 74 67
i 900 191.9   .01 2 74 70
i 900 191.939 .01 4 83 62
i 900 192.059 .01 4 74 87
i 900 192.082 .01 2 74 73
i 900 192.142 .01 2 74 76
i 900 192.201 .01 2 74 79
i 900 192.263 .01 2 74 82
i 900 192.322 .01 2 74 85
i 900 192.402 .01 2 74 88
i 900 192.467 .01 4 77 77
i 900 192.484 .01 2 74 91
i 900 192.582 .01 2 74 94
i 900 192.582 .01 4 74 84
i 900 192.627 .01 4 77 80
i 900 192.667 .01 4 83 60
i 900 192.724 .01 2 74 97
i 900 192.824 .01 2 74 100
i 900 192.829 .01 4 77 83
i 900 192.945 .01 2 74 103
i 900 192.989 .01 4 77 86
i 900 193.085 .01 2 74 106
i 900 193.104 .01 4 83 59
i 900 193.186 .01 2 74 109
i 900 193.205 .01 4 74 81
i 900 193.271 .01 4 77 89
i 900 193.326 .01 2 74 112
i 900 193.398 .01 5 74 102
i 900 193.406 .01 2 74 115
i 900 193.541 .01 4 83 58
i 900 193.607 .01 4 74 78
i 900 193.732 .01 4 77 92
i 900 193.864 .01 2 74 112
i 900 193.928 .01 2 74 104
i 900 193.947 .01 2 74 93
i 900 193.973 .01 2 74 83
i 900 193.978 .01 4 83 57
i 900 193.989 .01 2 74 76
i 900 194.008 .01 2 74 72
i 900 194.048 .01 4 74 75
i 900 194.249 .01 2 74 76
i 900 194.254 .01 4 77 94
i 900 194.271 .01 2 74 79
i 900 194.29  .01 2 74 82
i 900 194.371 .01 2 74 85
i 900 194.415 .01 4 83 56
i 900 194.448 .01 4 74 72
i 900 194.47  .01 2 74 88
i 900 194.531 .01 2 74 91
i 900 194.656 .01 4 77 95
i 900 194.832 .01 2 74 95
i 900 194.852 .01 4 83 55
i 900 194.853 .01 2 74 98
i 900 194.872 .01 2 74 101
i 900 194.893 .01 2 74 104
i 900 194.951 .01 4 74 69
i 900 194.994 .01 2 74 107
i 900 195.099 .01 4 77 96
i 900 195.34  .01 5 16 38
i 900 195.34  .01 5 18 73
i 900 195.34  .01 5 19 127
i 900 195.34  .01 5 75 16
i 900 195.34  .01 5 75 22
i 900 195.34  .01 5 75 26
i 900 195.34  .01 5 75 23
i 900 195.34  .01 5 75 20
i 900 195.34  .01 5 76 34
i 900 195.34  .01 5 76 38
i 900 195.34  .01 5 76 34
i 900 195.34  .01 5 77 19
i 900 195.34  .01 5 77 22
i 900 195.34  .01 5 77 19
i 900 195.34  .01 5 80 49
i 900 195.34  .01 5 80 52
i 900 195.34  .01 5 80 55
i 900 195.34  .01 5 80 52
i 900 195.34  .01 5 80 48
i 900 195.34  .01 5 81 64
i 900 195.34  .01 5 81 69
i 900 195.34  .01 5 81 72
i 900 195.34  .01 5 81 68
i 900 195.34  .01 5 82 59
i 900 195.34  .01 5 82 62
i 900 195.34  .01 5 82 58
i 900 195.34  .01 5 83 12
i 900 195.34  .01 5 83 15
i 900 195.34  .01 5 83 18
i 900 195.34  .01 5 83 15
i 900 195.345 .01 2 74 110
i 900 195.374 .01 4 74 66
i 900 195.58  .01 4 83 53
i 900 195.595 .01 2 74 119
i 900 195.836 .01 4 74 63
i 900 195.881 .01 4 77 98
i 900 195.936 .01 2 74 116
i 900 196.017 .01 4 83 52
i 900 196.081 .01 2 74 113
i 900 196.158 .01 2 74 104
i 900 196.178 .01 2 74 98
i 900 196.2   .01 2 74 92
i 900 196.218 .01 2 74 86
i 900 196.239 .01 2 74 82
i 900 196.258 .01 2 74 79
i 900 196.298 .01 4 74 60
i 900 196.454 .01 4 83 51
i 900 196.78  .01 4 74 58
i 900 196.82  .01 2 74 81
i 900 196.881 .01 2 74 84
i 900 196.891 .01 4 83 50
i 900 197.328 .01 4 83 49
i 900 197.502 .01 4 74 59
i 900 197.563 .01 4 74 62
i 900 197.567 .01 4 77 97
i 900 197.764 .01 4 83 48
i 900 198.058 .01 3 83 104
i 900 198.058 .01 5 74 111
i 900 198.058 .01 5 83 6
i 900 198.434 .01 2 74 80
i 900 198.493 .01 2 74 77
i 900 198.694 .01 2 74 74
i 900 198.932 .01 5 74 110
i 900 199.136 .01 2 74 75
i 900 199.376 .01 2 74 78
i 900 199.501 .01 4 74 68
i 900 199.535 .01 2 74 81
i 900 199.798 .01 2 74 84
i 900 199.806 .01 5 74 109
i 900 199.809 .01 4 77 98
i 900 199.877 .01 2 74 87
i 900 200.018 .01 2 74 90
i 900 200.098 .01 2 74 94
i 900 200.18  .01 2 74 97
i 900 200.224 .01 4 74 69
i 900 200.24  .01 2 74 100
i 900 200.3   .01 2 74 103
i 900 200.363 .01 2 74 107
i 900 200.421 .01 2 74 111
i 900 200.521 .01 2 74 115
i 900 200.68  .01 5 74 108
i 900 200.741 .01 2 74 111
i 900 200.781 .01 2 74 107
i 900 200.823 .01 2 74 103
i 900 200.862 .01 2 74 99
i 900 200.883 .01 2 74 96
i 900 200.902 .01 2 74 93
i 900 200.922 .01 2 74 90
i 900 200.943 .01 2 74 87
i 900 200.962 .01 2 74 84
i 900 200.983 .01 2 74 80
i 900 201.002 .01 2 74 77
i 900 201.042 .01 2 74 74
i 900 201.087 .01 4 74 71
i 900 201.345 .01 2 74 77
i 900 201.394 .01 4 77 100
i 900 201.406 .01 2 74 80
i 900 201.525 .01 2 74 83
i 900 201.553 .01 5 74 107
i 900 201.65  .01 4 74 72
i 900 201.686 .01 2 74 86
i 900 201.768 .01 2 74 89
i 900 201.926 .01 2 74 92
i 900 202.047 .01 2 74 95
i 900 202.15  .01 2 74 98
i 900 202.228 .01 2 74 101
i 900 202.233 .01 4 74 75
i 900 202.308 .01 2 74 104
i 900 202.409 .01 2 74 107
i 900 202.427 .01 5 74 106
i 900 202.508 .01 2 74 110
i 900 202.609 .01 2 74 113
i 900 202.71  .01 2 74 116
i 900 202.769 .01 2 74 119
i 900 202.779 .01 4 77 99
i 900 202.849 .01 2 74 123
i 900 202.95  .01 2 74 126
i 900 203.035 .01 4 74 77
i 900 203.061 .01 4 77 96
i 900 203.15  .01 2 74 123
i 900 203.155 .01 5 74 105
i 900 203.17  .01 2 74 118
i 900 203.192 .01 2 74 110
i 900 203.211 .01 2 74 103
i 900 203.232 .01 2 74 95
i 900 203.252 .01 2 74 87
i 900 203.272 .01 2 74 78
i 900 203.291 .01 2 74 72
i 900 203.314 .01 2 74 68
i 900 203.483 .01 4 77 93
i 900 203.553 .01 2 74 73
i 900 203.592 .01 2 74 76
i 900 203.635 .01 2 74 79
i 900 203.673 .01 2 74 82
i 900 203.734 .01 2 74 85
i 900 203.794 .01 2 74 89
i 900 203.875 .01 2 74 92
i 900 203.914 .01 2 74 95
i 900 203.945 .01 4 77 91
i 900 203.96  .01 4 74 80
i 900 203.994 .01 2 74 98
i 900 204.029 .01 5 74 104
i 900 204.096 .01 2 74 101
i 900 204.195 .01 2 74 104
i 900 204.298 .01 2 74 107
i 900 204.381 .01 4 74 81
i 900 204.445 .01 4 77 88
i 900 204.477 .01 2 74 110
i 900 204.616 .01 2 74 113
i 900 204.74  .01 2 74 116
i 900 204.859 .01 2 74 119
i 900 204.903 .01 5 74 103
i 900 204.961 .01 2 74 123
i 900 204.968 .01 4 77 86
i 900 205.041 .01 2 74 126
i 900 205.124 .01 4 74 82
i 900 205.495 .01 2 74 124
i 900 205.521 .01 2 74 119
i 900 205.541 .01 2 74 116
i 900 205.563 .01 2 74 112
i 900 205.581 .01 2 74 108
i 900 205.592 .01 4 77 84
i 900 205.602 .01 2 74 103
i 900 205.62  .01 2 74 99
i 900 205.642 .01 2 74 96
i 900 205.661 .01 2 74 93
i 900 205.682 .01 2 74 90
i 900 205.704 .01 2 74 86
i 900 205.722 .01 2 74 81
i 900 205.743 .01 2 74 76
i 900 205.76  .01 2 74 72
i 900 205.777 .01 5 74 102
i 900 205.802 .01 2 74 69
i 900 206.042 .01 2 74 72
i 900 206.087 .01 4 74 83
i 900 206.103 .01 2 74 75
i 900 206.164 .01 2 74 79
i 900 206.204 .01 2 74 82
i 900 206.281 .01 2 74 85
i 900 206.336 .01 4 77 81
i 900 206.385 .01 2 74 88
i 900 206.484 .01 2 74 91
i 900 206.565 .01 2 74 94
i 900 206.65  .01 5 74 101
i 900 206.667 .01 2 74 97
i 900 206.746 .01 2 74 100
i 900 206.826 .01 2 74 103
i 900 206.851 .01 4 74 84
i 900 206.888 .01 2 74 106
i 900 206.968 .01 2 74 109
i 900 207.055 .01 4 77 79
i 900 207.087 .01 2 74 112
i 900 207.148 .01 2 74 116
i 900 207.308 .01 2 74 113
i 900 207.348 .01 2 74 109
i 900 207.379 .01 3 83 109
i 900 207.379 .01 5 74 100
i 900 207.479 .01 4 77 78
i 900 207.491 .01 2 74 106
i 900 207.494 .01 4 74 85
i 900 207.676 .01 2 74 103
i 900 207.891 .01 2 74 100
i 900 207.9   .01 4 77 76
i 900 207.91  .01 2 74 94
i 900 207.933 .01 2 74 87
i 900 207.95  .01 2 74 80
i 900 207.971 .01 2 74 75
i 900 208.014 .01 2 74 72
i 900 208.234 .01 2 74 75
i 900 208.237 .01 4 74 86
i 900 208.252 .01 5 74 99
i 900 208.272 .01 2 74 79
i 900 208.393 .01 2 74 82
i 900 208.473 .01 2 74 85
i 900 208.512 .01 2 74 88
i 900 208.523 .01 4 77 74
i 900 208.573 .01 2 74 91
i 900 208.733 .01 2 74 94
i 900 208.854 .01 2 74 98
i 900 208.883 .01 2 74 95
i 900 208.956 .01 2 74 99
i 900 209.016 .01 2 74 102
i 900 209.075 .01 2 74 105
i 900 209.104 .01 4 77 71
i 900 209.12  .01 4 74 87
i 900 209.126 .01 5 74 98
i 900 209.155 .01 2 74 108
i 900 209.235 .01 2 74 111
i 900 209.357 .01 2 74 114
i 900 209.476 .01 2 74 110
i 900 209.587 .01 4 77 68
i 900 209.807 .01 4 77 65
i 900 209.909 .01 2 74 107
i 900 209.983 .01 4 74 88
i 900 210     .01 5 74 97
i 900 210.161 .01 2 74 102
i 900 210.18  .01 2 74 96
i 900 210.2   .01 2 74 88
i 900 210.21  .01 4 77 63
i 900 210.218 .01 2 74 80
i 900 210.24  .01 2 74 73
i 900 210.26  .01 2 74 70
i 900 210.302 .01 2 74 67
i 900 210.329 .01 4 77 60
i 900 210.541 .01 2 74 70
i 900 210.552 .01 4 77 57
i 900 210.723 .01 2 74 73
i 900 210.783 .01 2 74 76
i 900 210.842 .01 2 74 79
i 900 210.872 .01 4 77 54
i 900 210.874 .01 5 74 96
i 900 210.904 .01 2 74 82
i 900 210.962 .01 2 74 85
i 900 210.988 .01 4 74 89
i 900 211.042 .01 2 74 88
i 900 211.125 .01 2 74 91
i 900 211.223 .01 2 74 94
i 900 211.255 .01 4 77 51
i 900 211.365 .01 2 74 97
i 900 211.389 .01 4 74 90
i 900 211.465 .01 2 74 100
i 900 211.586 .01 2 74 103
i 900 211.602 .01 5 74 95
i 900 211.654 .01 4 77 48
i 900 211.726 .01 2 74 106
i 900 211.826 .01 2 74 109
i 900 211.83  .01 4 74 91
i 900 211.967 .01 2 74 112
i 900 212.047 .01 2 74 115
i 900 212.334 .01 4 74 92
i 900 212.476 .01 5 74 94
i 900 212.505 .01 2 74 112
i 900 212.569 .01 2 74 104
i 900 212.587 .01 2 74 93
i 900 212.614 .01 2 74 83
i 900 212.63  .01 2 74 76
i 900 212.649 .01 2 74 72
i 900 212.734 .01 4 74 93
i 900 212.889 .01 2 74 76
i 900 212.911 .01 2 74 79
i 900 212.931 .01 2 74 82
i 900 213.012 .01 2 74 85
i 900 213.022 .01 4 77 47
i 900 213.11  .01 2 74 88
i 900 213.172 .01 2 74 91
i 900 213.201 .01 4 77 44
i 900 213.349 .01 5 74 93
i 900 213.398 .01 4 74 95
i 900 213.473 .01 2 74 95
i 900 213.494 .01 2 74 98
i 900 213.513 .01 2 74 101
i 900 213.534 .01 2 74 104
i 900 213.635 .01 2 74 107
i 900 213.985 .01 2 74 110
i 900 214.04  .01 4 74 97
i 900 214.223 .01 5 74 92
i 900 214.235 .01 2 74 119
i 900 214.576 .01 2 74 116
i 900 214.603 .01 4 74 99
i 900 214.722 .01 2 74 113
i 900 214.798 .01 2 74 104
i 900 214.819 .01 2 74 98
i 900 214.841 .01 2 74 92
i 900 214.859 .01 2 74 86
i 900 214.88  .01 2 74 82
i 900 214.899 .01 2 74 79
i 900 215.097 .01 5 74 91
i 900 215.104 .01 4 74 100
i 900 215.461 .01 2 74 81
i 900 215.466 .01 4 74 103
i 900 215.522 .01 2 74 84
i 900 215.928 .01 4 74 106
i 900 215.971 .01 5 74 90
i 900 216.389 .01 4 74 109
i 900 216.673 .01 5 74 89
i 900 216.972 .01 4 74 112
i 900 217.075 .01 2 74 80
i 900 217.133 .01 2 74 77
i 900 217.335 .01 2 74 74
i 900 217.454 .01 4 74 114
i 900 217.777 .01 2 74 75
i 900 217.877 .01 4 74 116
i 900 218.017 .01 2 74 78
i 900 218.176 .01 2 74 81
i 900 218.439 .01 2 74 84
i 900 218.518 .01 2 74 87
i 900 218.659 .01 2 74 90
i 900 218.739 .01 2 74 94
i 900 218.82  .01 2 74 97
i 900 218.881 .01 2 74 100
i 900 218.94  .01 2 74 103
i 900 219.004 .01 2 74 107
i 900 219.062 .01 2 74 111
i 900 219.161 .01 2 74 115
i 900 219.382 .01 2 74 111
i 900 219.422 .01 2 74 107
i 900 219.462 .01 4 74 118
i 900 219.463 .01 2 74 103
i 900 219.502 .01 2 74 99
i 900 219.524 .01 2 74 96
i 900 219.542 .01 2 74 93
i 900 219.563 .01 2 74 90
i 900 219.584 .01 2 74 87
i 900 219.603 .01 2 74 84
i 900 219.624 .01 2 74 80
i 900 219.643 .01 2 74 77
i 900 219.683 .01 2 74 74
i 900 219.985 .01 2 74 77
i 900 220.005 .01 4 74 121
i 900 220.047 .01 2 74 80
i 900 220.166 .01 2 74 83
i 900 220.326 .01 2 74 86
i 900 220.409 .01 2 74 89
i 900 220.567 .01 2 74 92
i 900 220.688 .01 2 74 95
i 900 220.791 .01 2 74 98
i 900 220.869 .01 2 74 101
i 900 220.949 .01 2 74 104
i 900 221.05  .01 2 74 107
i 900 221.149 .01 2 74 110
i 900 221.25  .01 2 74 113
i 900 221.351 .01 2 74 116
i 900 221.41  .01 2 74 119
i 900 221.49  .01 2 74 123
i 900 221.495 .01 4 77 45
i 900 221.591 .01 2 74 126
i 900 221.695 .01 4 77 48
i 900 221.791 .01 2 74 123
i 900 221.811 .01 2 74 118
i 900 221.832 .01 2 74 110
i 900 221.84  .01 4 77 51
i 900 221.852 .01 2 74 103
i 900 221.872 .01 2 74 95
i 900 221.893 .01 2 74 87
i 900 221.913 .01 2 74 78
i 900 221.932 .01 2 74 72
i 900 221.955 .01 2 74 68
i 900 221.956 .01 4 77 54
i 900 222.138 .01 4 77 57
i 900 222.194 .01 2 74 73
i 900 222.233 .01 2 74 76
i 900 222.275 .01 2 74 79
i 900 222.314 .01 2 74 82
i 900 222.319 .01 4 77 60
i 900 222.375 .01 2 74 85
i 900 222.434 .01 2 74 89
i 900 222.499 .01 4 77 63
i 900 222.516 .01 2 74 92
i 900 222.555 .01 2 74 95
i 900 222.635 .01 2 74 98
i 900 222.638 .01 4 77 66
i 900 222.737 .01 2 74 101
i 900 222.82  .01 4 77 69
i 900 222.836 .01 2 74 104
i 900 222.939 .01 2 74 107
i 900 223.08  .01 4 77 72
i 900 223.118 .01 2 74 110
i 900 223.257 .01 2 74 113
i 900 223.262 .01 4 77 75
i 900 223.381 .01 2 74 116
i 900 223.5   .01 2 74 119
i 900 223.602 .01 2 74 123
i 900 223.682 .01 2 74 126
i 900 224.136 .01 2 74 124
i 900 224.161 .01 2 74 119
i 900 224.182 .01 2 74 116
i 900 224.204 .01 2 74 112
i 900 224.222 .01 2 74 108
i 900 224.243 .01 2 74 103
i 900 224.261 .01 2 74 99
i 900 224.283 .01 2 74 96
i 900 224.302 .01 2 74 93
i 900 224.323 .01 2 74 90
i 900 224.345 .01 2 74 86
i 900 224.363 .01 2 74 81
i 900 224.383 .01 2 74 76
i 900 224.4   .01 2 74 72
i 900 224.443 .01 2 74 69
i 900 224.462 .01 4 74 119
i 900 224.683 .01 2 74 72
i 900 224.744 .01 2 74 75
i 900 224.805 .01 2 74 79
i 900 224.845 .01 2 74 82
i 900 224.922 .01 2 74 85
i 900 224.965 .01 4 74 117
i 900 225.025 .01 2 74 88
i 900 225.125 .01 2 74 91
i 900 225.206 .01 2 74 94
i 900 225.308 .01 2 74 97
i 900 225.387 .01 2 74 100
i 900 225.406 .01 4 74 114
i 900 225.467 .01 2 74 103
i 900 225.529 .01 2 74 106
i 900 225.609 .01 2 74 109
i 900 225.706 .01 4 74 111
i 900 225.728 .01 2 74 112
i 900 225.789 .01 2 74 116
i 900 225.949 .01 2 74 113
i 900 225.989 .01 2 74 109
i 900 226.132 .01 2 74 106
i 900 226.148 .01 4 74 108
i 900 226.317 .01 2 74 103
i 900 226.531 .01 2 74 100
i 900 226.551 .01 2 74 94
i 900 226.574 .01 2 74 87
i 900 226.591 .01 2 74 80
i 900 226.609 .01 4 74 105
i 900 226.612 .01 2 74 75
i 900 226.655 .01 2 74 72
i 900 226.875 .01 2 74 75
i 900 226.913 .01 2 74 79
i 900 227.034 .01 2 74 82
i 900 227.073 .01 4 74 102
i 900 227.114 .01 2 74 85
i 900 227.153 .01 2 74 88
i 900 227.213 .01 2 74 91
i 900 227.374 .01 2 74 94
i 900 227.495 .01 2 74 98
i 900 227.524 .01 2 74 95
i 900 227.535 .01 4 74 99
i 900 227.597 .01 2 74 99
i 900 227.656 .01 2 74 102
i 900 227.716 .01 2 74 105
i 900 227.796 .01 2 74 108
i 900 227.876 .01 2 74 111
i 900 227.897 .01 4 74 96
i 900 227.997 .01 2 74 114
i 900 228.116 .01 2 74 110
i 900 228.298 .01 4 74 93
i 900 228.55  .01 2 74 107
i 900 228.739 .01 4 74 90
i 900 228.802 .01 2 74 102
i 900 228.82  .01 2 74 96
i 900 228.841 .01 2 74 88
i 900 228.859 .01 2 74 80
i 900 228.881 .01 2 74 73
i 900 228.9   .01 2 74 70
i 900 228.943 .01 2 74 67
i 900 229.182 .01 2 74 70
i 900 229.341 .01 4 74 87
i 900 229.364 .01 2 74 73
i 900 229.423 .01 2 74 76
i 900 229.483 .01 2 74 79
i 900 229.545 .01 2 74 82
i 900 229.603 .01 2 74 85
i 900 229.683 .01 2 74 88
i 900 229.749 .01 4 77 77
i 900 229.766 .01 2 74 91
i 900 229.864 .01 2 74 94
i 900 229.864 .01 4 74 84
i 900 229.909 .01 4 77 80
i 900 230.006 .01 2 74 97
i 900 230.105 .01 2 74 100
i 900 230.11  .01 4 77 83
i 900 230.227 .01 2 74 103
i 900 230.271 .01 4 77 86
i 900 230.366 .01 2 74 106
i 900 230.467 .01 2 74 109
i 900 230.487 .01 4 74 81
i 900 230.552 .01 4 77 89
i 900 230.608 .01 2 74 112
i 900 230.688 .01 2 74 115
i 900 230.888 .01 4 74 78
i 900 231.013 .01 4 77 92
i 900 231.146 .01 2 74 112
i 900 231.21  .01 2 74 104
i 900 231.228 .01 2 74 93
i 900 231.255 .01 2 74 83
i 900 231.271 .01 2 74 76
i 900 231.29  .01 2 74 72
i 900 231.33  .01 4 74 75
i 900 231.53  .01 2 74 76
i 900 231.535 .01 4 77 94
i 900 231.552 .01 2 74 79
i 900 231.571 .01 2 74 82
i 900 231.653 .01 2 74 85
i 900 231.729 .01 4 74 72
i 900 231.751 .01 2 74 88
i 900 231.813 .01 2 74 91
i 900 231.938 .01 4 77 95
i 900 232.114 .01 2 74 95
i 900 232.135 .01 2 74 98
i 900 232.154 .01 2 74 101
i 900 232.175 .01 2 74 104
i 900 232.233 .01 4 74 69
i 900 232.275 .01 2 74 107
i 900 232.381 .01 4 77 96
i 900 232.626 .01 2 74 110
i 900 232.655 .01 4 74 66
i 900 232.876 .01 2 74 119
i 900 233.118 .01 4 74 63
i 900 233.163 .01 4 77 98
i 900 233.217 .01 2 74 116
i 900 233.363 .01 2 74 113
i 900 233.439 .01 2 74 104
i 900 233.46  .01 2 74 98
i 900 233.482 .01 2 74 92
i 900 233.5   .01 2 74 86
i 900 233.521 .01 2 74 82
i 900 233.54  .01 2 74 79
i 900 233.58  .01 4 74 60
i 900 234.062 .01 4 74 58
i 900 234.102 .01 2 74 81
i 900 234.163 .01 2 74 84
i 900 234.784 .01 4 74 59
i 900 234.845 .01 4 74 62
i 900 234.848 .01 4 77 97
i 900 235.34  .01 4 83 17
i 900 235.34  .01 4 75 0
i 900 235.463 .01 4 74 73
i 900 235.777 .01 4 83 19
i 900 236.068 .01 4 75 1
i 900 236.192 .01 4 74 74
i 900 236.213 .01 4 83 22
i 900 236.65  .01 4 83 25
i 900 236.65  .01 4 75 2
i 900 236.92  .01 4 74 75
i 900 237.087 .01 4 83 28
i 900 237.379 .01 4 75 3
i 900 237.524 .01 4 83 31
i 900 237.648 .01 4 74 76
i 900 237.961 .01 4 83 34
i 900 237.961 .01 4 75 4
i 900 238.136 .01 2 74 71
i 900 238.23  .01 4 74 77
i 900 238.398 .01 4 83 37
i 900 238.544 .01 4 75 5
i 900 238.835 .01 4 83 40
i 900 238.959 .01 4 74 78
i 900 239.272 .01 4 83 43
i 900 239.272 .01 4 75 6
i 900 239.687 .01 4 74 79
i 900 239.709 .01 4 83 45
i 900 239.854 .01 4 75 7
i 900 240.146 .01 4 83 48
i 900 240.415 .01 4 74 80
i 900 240.582 .01 4 83 51
i 900 240.582 .01 4 75 8
i 900 240.997 .01 4 74 81
i 900 241.019 .01 4 83 54
i 900 241.165 .01 4 75 9
i 900 241.456 .01 4 83 57
i 900 241.726 .01 4 74 82
i 900 241.747 .01 4 75 10
i 900 241.893 .01 4 83 60
i 900 242.33  .01 4 83 63
i 900 242.349 .01 4 75 11
i 900 242.454 .01 4 74 83
i 900 242.786 .01 4 75 12
i 900 243.182 .01 4 74 84
i 900 243.369 .01 4 75 14
i 900 243.45  .01 4 83 65
i 900 243.764 .01 4 74 85
i 900 243.951 .01 4 75 16
i 900 244.324 .01 4 83 66
i 900 244.493 .01 4 74 86
i 900 244.534 .01 4 75 18
i 900 245.116 .01 4 75 20
i 900 245.198 .01 4 83 67
i 900 245.221 .01 4 74 87
i 900 245.699 .01 4 75 22
i 900 245.803 .01 4 74 88
i 900 246.071 .01 4 83 68
i 900 246.281 .01 4 75 24
i 900 246.483 .01 4 74 89
i 900 246.864 .01 4 75 26
i 900 246.92  .01 4 74 88
i 900 247.091 .01 4 83 69
i 900 247.446 .01 4 75 28
i 900 247.502 .01 4 74 86
i 900 247.965 .01 4 83 70
i 900 248.029 .01 4 75 30
i 900 248.085 .01 4 74 84
i 900 248.612 .01 4 75 32
i 900 248.667 .01 4 74 82
i 900 248.838 .01 4 83 71
i 900 249.109 .01 4 75 36
i 900 249.25  .01 4 74 80
i 900 249.32  .01 2 76 37
i 900 249.32  .01 2 77 64
i 900 249.4   .01 4 75 40
i 900 249.692 .01 4 75 44
i 900 249.712 .01 4 83 72
i 900 249.832 .01 4 74 78
i 900 249.983 .01 4 75 47
i 900 250.048 .01 2 77 65
i 900 250.274 .01 4 75 51
i 900 250.561 .01 4 74 76
i 900 250.565 .01 4 75 55
i 900 250.593 .01 4 83 73
i 900 250.74  .01 2 74 70
i 900 250.777 .01 2 77 66
i 900 250.78  .01 2 74 67
i 900 250.857 .01 4 75 58
i 900 250.9   .01 2 74 70
i 900 251.03  .01 4 83 71
i 900 251.143 .01 4 74 74
i 900 251.148 .01 4 75 62
i 900 251.467 .01 4 83 69
i 900 251.505 .01 2 77 67
i 900 251.689 .01 4 75 60
i 900 251.726 .01 4 74 72
i 900 251.904 .01 4 83 67
i 900 252.126 .01 4 75 56
i 900 252.233 .01 2 77 68
i 900 252.308 .01 4 74 70
i 900 252.341 .01 4 83 65
i 900 252.563 .01 4 75 52
i 900 252.684 .01 2 83 26
i 900 252.744 .01 2 83 23
i 900 252.778 .01 4 83 63
i 900 252.815 .01 2 77 69
i 900 252.863 .01 2 83 27
i 900 252.891 .01 4 74 68
i 900 253     .01 4 75 48
i 900 253.36  .01 4 83 60
i 900 253.437 .01 4 75 44
i 900 253.473 .01 4 74 66
i 900 253.544 .01 2 77 70
i 900 253.797 .01 4 83 58
i 900 253.874 .01 4 75 40
i 900 254.046 .01 2 80 54
i 900 254.086 .01 2 80 50
i 900 254.165 .01 4 75 37
i 900 254.201 .01 4 74 64
i 900 254.206 .01 2 80 53
i 900 254.234 .01 4 83 56
i 900 254.272 .01 2 77 71
i 900 254.388 .01 2 82 61
i 900 254.47  .01 2 82 66
i 900 254.602 .01 4 75 33
i 900 254.631 .01 2 82 63
i 900 254.7   .01 4 77 77
i 900 254.779 .01 4 77 80
i 900 254.784 .01 4 74 62
i 900 254.817 .01 4 83 53
i 900 255     .01 2 77 72
i 900 255.039 .01 4 75 29
i 900 255.254 .01 4 83 51
i 900 255.346 .01 2 71 28
i 900 255.365 .01 2 71 32
i 900 255.366 .01 4 74 60
i 900 255.387 .01 2 71 36
i 900 255.406 .01 2 71 39
i 900 255.476 .01 4 75 25
i 900 255.49  .01 2 71 34
i 900 255.527 .01 2 71 31
i 900 255.582 .01 2 77 73
i 900 255.836 .01 4 83 48
i 900 255.913 .01 4 75 21
i 900 255.949 .01 4 74 58
i 900 256.121 .01 2 16 54
i 900 256.159 .01 2 16 60
i 900 256.24  .01 2 16 54
i 900 256.28  .01 2 16 50
i 900 256.311 .01 2 77 74
i 900 256.349 .01 4 75 17
i 900 256.531 .01 4 74 56
i 900 256.641 .01 4 75 14
i 900 256.997 .01 2 72 115
i 900 257.036 .01 2 72 111
i 900 257.039 .01 2 77 75
i 900 257.078 .01 4 75 10
i 900 257.114 .01 4 74 54
i 900 257.257 .01 2 72 114
i 900 257.514 .01 4 75 6
i 900 257.717 .01 2 75 8
i 900 257.767 .01 2 77 76
i 900 257.842 .01 4 74 52
i 900 257.951 .01 4 75 2
i 900 258.337 .01 4 83 45
i 900 258.349 .01 2 77 77
i 900 258.359 .01 2 71 28
i 900 258.425 .01 4 74 50
i 900 258.831 .01 2 74 72
i 900 259.007 .01 4 74 48
i 900 259.078 .01 2 77 78
i 900 259.273 .01 2 74 74
i 900 259.519 .01 4 74 46
i 900 259.797 .01 2 74 77
i 900 259.806 .01 2 77 79
i 900 259.956 .01 4 74 48
i 900 260.099 .01 2 74 80
i 900 260.376 .01 4 83 44
i 900 260.393 .01 4 74 51
i 900 260.534 .01 2 77 80
i 900 260.559 .01 2 74 83
i 900 260.83  .01 4 74 53
i 900 261.041 .01 2 74 86
i 900 261.116 .01 2 77 81
i 900 261.267 .01 4 74 56
i 900 261.443 .01 2 74 89
i 900 261.683 .01 2 74 92
i 900 261.704 .01 4 74 58
i 900 261.845 .01 2 77 82
i 900 261.905 .01 2 74 95
i 900 262.141 .01 4 74 61
i 900 262.415 .01 4 83 43
i 900 262.573 .01 2 77 83
i 900 262.578 .01 4 74 63
i 900 263.014 .01 4 74 66
i 900 263.301 .01 2 77 84
i 900 263.451 .01 2 74 98
i 900 263.451 .01 4 74 68
i 900 263.872 .01 2 74 100
i 900 263.883 .01 2 77 85
i 900 263.888 .01 4 74 71
i 900 264.325 .01 4 74 73
i 900 264.346 .01 4 83 42
i 900 264.417 .01 2 74 102
i 900 264.612 .01 2 77 86
i 900 264.762 .01 4 74 76
i 900 264.897 .01 2 74 104
i 900 265.199 .01 4 74 78
i 900 265.34  .01 2 77 87
i 900 265.5   .01 2 74 107
i 900 265.636 .01 4 74 81
i 900 266.021 .01 2 74 108
i 900 266.068 .01 2 77 88
i 900 266.377 .01 4 74 80
i 900 266.65  .01 2 77 89
i 900 266.764 .01 2 74 110
i 900 266.96  .01 4 74 78
i 900 267.186 .01 2 74 113
i 900 267.379 .01 2 77 90
i 900 267.542 .01 4 74 76
i 900 267.99  .01 2 74 114
i 900 268.107 .01 2 77 91
i 900 268.125 .01 4 74 74
i 900 268.672 .01 2 74 116
i 900 268.707 .01 4 74 72
i 900 268.835 .01 2 77 92
i 900 269.074 .01 2 74 118
i 900 269.29  .01 4 74 70
i 900 269.402 .01 2 77 93
i 900 269.536 .01 2 74 120
i 900 269.838 .01 2 77 92
i 900 269.872 .01 4 74 68
i 900 270.261 .01 2 74 121
i 900 270.275 .01 2 77 91
i 900 270.309 .01 4 74 66
i 900 270.712 .01 2 77 90
i 900 270.783 .01 2 74 123
i 900 270.892 .01 4 74 64
i 900 270.946 .01 5 16 85
i 900 270.946 .01 5 18 71
i 900 270.946 .01 5 72 31
i 900 270.946 .01 5 72 34
i 900 270.946 .01 5 72 37
i 900 270.946 .01 5 72 32
i 900 270.946 .01 5 72 29
i 900 270.946 .01 5 74 124
i 900 270.946 .01 5 74 121
i 900 270.946 .01 5 74 118
i 900 270.946 .01 5 74 121
i 900 270.946 .01 5 74 124
i 900 270.946 .01 5 75 54
i 900 270.946 .01 5 75 49
i 900 270.946 .01 5 75 45
i 900 270.946 .01 5 76 41
i 900 270.946 .01 5 76 45
i 900 270.946 .01 5 76 49
i 900 270.946 .01 5 76 45
i 900 270.946 .01 5 76 42
i 900 270.946 .01 5 77 85
i 900 270.946 .01 5 77 88
i 900 270.946 .01 5 77 91
i 900 270.946 .01 5 77 94
i 900 270.946 .01 5 77 91
i 900 270.946 .01 5 77 88
i 900 270.946 .01 5 80 69
i 900 270.946 .01 5 80 66
i 900 270.946 .01 5 80 63
i 900 270.946 .01 5 80 67
i 900 270.946 .01 5 80 71
i 900 270.946 .01 5 82 87
i 900 270.946 .01 5 82 84
i 900 270.946 .01 5 82 81
i 900 270.946 .01 5 82 77
i 900 270.946 .01 5 82 80
i 900 270.946 .01 5 82 83
i 900 270.946 .01 5 83 4
i 900 270.946 .01 5 83 8
i 900 271.149 .01 2 77 89
i 900 271.324 .01 2 74 125
i 900 271.474 .01 4 74 62
i 900 271.586 .01 2 77 88
i 900 271.746 .01 2 74 126
i 900 272.023 .01 2 77 87
i 900 272.057 .01 4 74 60
i 900 272.227 .01 2 74 127
i 900 272.332 .01 5 83 2
i 900 272.46  .01 2 77 86
i 900 272.621 .01 2 83 49
i 900 272.621 .01 3 74 56
i 900 272.621 .01 4 83 17
i 900 272.621 .01 5 74 106
i 900 273.058 .01 2 83 51
i 900 273.058 .01 4 83 21
i 900 273.161 .01 2 74 55
i 900 273.188 .01 2 77 84
i 900 273.349 .01 3 74 57
i 900 273.463 .01 2 74 58
i 900 273.495 .01 2 83 53
i 900 273.495 .01 4 83 25
i 900 273.625 .01 2 77 83
i 900 273.786 .01 4 83 28
i 900 273.932 .01 2 83 55
i 900 273.965 .01 2 74 61
i 900 274.064 .01 4 74 68
i 900 274.078 .01 3 74 58
i 900 274.188 .01 2 74 64
i 900 274.223 .01 4 83 32
i 900 274.369 .01 2 83 57
i 900 274.372 .01 4 77 98
i 900 274.49  .01 2 74 67
i 900 274.514 .01 4 83 35
i 900 274.66  .01 5 74 107
i 900 274.787 .01 4 74 69
i 900 274.806 .01 2 83 59
i 900 274.806 .01 3 74 59
i 900 274.951 .01 4 83 39
i 900 274.955 .01 2 74 70
i 900 275.103 .01 5 74 106
i 900 275.24  .01 4 83 42
i 900 275.388 .01 2 83 62
i 900 275.396 .01 2 74 73
i 900 275.534 .01 3 74 60
i 900 275.65  .01 4 74 71
i 900 275.684 .01 5 74 104
i 900 275.825 .01 2 83 64
i 900 275.897 .01 2 74 76
i 900 275.957 .01 4 77 100
i 900 275.968 .01 4 83 43
i 900 276.158 .01 2 74 79
i 900 276.213 .01 4 74 72
i 900 276.262 .01 3 74 61
i 900 276.37  .01 5 74 102
i 900 276.399 .01 2 74 82
i 900 276.408 .01 2 83 67
i 900 276.551 .01 4 83 44
i 900 276.621 .01 2 74 85
i 900 276.796 .01 4 74 75
i 900 276.845 .01 2 83 69
i 900 276.922 .01 2 74 88
i 900 276.99  .01 3 74 62
i 900 276.99  .01 5 74 100
i 900 277.133 .01 4 83 45
i 900 277.184 .01 2 74 91
i 900 277.342 .01 4 77 99
i 900 277.427 .01 2 83 72
i 900 277.467 .01 2 74 94
i 900 277.512 .01 5 74 98
i 900 277.598 .01 4 74 77
i 900 277.624 .01 4 77 96
i 900 277.716 .01 4 83 46
i 900 277.718 .01 3 74 63
i 900 277.811 .01 2 74 97
i 900 277.864 .01 2 83 74
i 900 278.046 .01 4 77 93
i 900 278.13  .01 2 74 100
i 900 278.136 .01 5 74 96
i 900 278.298 .01 4 83 47
i 900 278.432 .01 2 74 103
i 900 278.446 .01 3 74 64
i 900 278.508 .01 4 77 91
i 900 278.523 .01 4 74 80
i 900 278.598 .01 5 74 95
i 900 278.654 .01 2 74 106
i 900 278.881 .01 4 83 48
i 900 278.944 .01 4 74 81
i 900 279.008 .01 4 77 88
i 900 279.036 .01 2 74 109
i 900 279.138 .01 5 74 94
i 900 279.175 .01 3 74 65
i 900 279.399 .01 2 74 112
i 900 279.463 .01 4 83 49
i 900 279.531 .01 4 77 86
i 900 279.559 .01 2 74 115
i 900 279.681 .01 5 74 93
i 900 279.687 .01 4 74 82
i 900 279.757 .01 3 74 66
i 900 279.862 .01 2 74 118
i 900 280.046 .01 4 83 50
i 900 280.155 .01 4 77 84
i 900 280.245 .01 2 74 115
i 900 280.263 .01 5 74 91
i 900 280.385 .01 2 74 112
i 900 280.485 .01 3 74 67
i 900 280.487 .01 2 74 109
i 900 280.627 .01 2 74 106
i 900 280.629 .01 4 83 51
i 900 280.65  .01 4 74 83
i 900 280.729 .01 2 74 103
i 900 280.747 .01 5 74 90
i 900 280.808 .01 2 74 100
i 900 280.889 .01 2 74 97
i 900 280.899 .01 4 77 81
i 900 280.97  .01 2 74 94
i 900 281.07  .01 2 74 91
i 900 281.192 .01 2 74 88
i 900 281.211 .01 4 83 52
i 900 281.213 .01 3 74 68
i 900 281.372 .01 2 74 85
i 900 281.414 .01 4 74 84
i 900 281.456 .01 2 74 82
i 900 281.539 .01 2 74 79
i 900 281.576 .01 2 74 76
i 900 281.618 .01 4 77 79
i 900 281.637 .01 2 74 73
i 900 281.717 .01 2 74 70
i 900 281.794 .01 4 83 53
i 900 281.891 .01 3 74 69
i 900 282.042 .01 4 77 78
i 900 282.057 .01 4 74 85
i 900 282.463 .01 4 77 76
i 900 282.482 .01 2 74 55
i 900 282.522 .01 4 83 54
i 900 282.784 .01 2 74 58
i 900 282.8   .01 4 74 86
i 900 283.086 .01 4 77 74
i 900 283.104 .01 4 83 55
i 900 283.285 .01 2 74 61
i 900 283.3   .01 5 77 77
i 900 283.381 .01 5 77 74
i 900 283.508 .01 2 74 64
i 900 283.603 .01 5 77 71
i 900 283.667 .01 4 77 71
i 900 283.683 .01 4 74 87
i 900 283.687 .01 4 83 56
i 900 283.741 .01 5 77 68
i 900 283.811 .01 2 74 67
i 900 284.15  .01 4 77 68
i 900 284.269 .01 4 83 57
i 900 284.275 .01 2 74 70
i 900 284.37  .01 4 77 65
i 900 284.546 .01 4 74 88
i 900 284.716 .01 2 74 73
i 900 284.773 .01 4 77 63
i 900 284.852 .01 4 83 58
i 900 284.892 .01 4 77 60
i 900 285.115 .01 4 77 57
i 900 285.217 .01 2 74 76
i 900 285.434 .01 4 83 59
i 900 285.436 .01 4 77 54
i 900 285.478 .01 2 74 79
i 900 285.551 .01 4 74 89
i 900 285.72  .01 2 74 82
i 900 285.818 .01 4 77 51
i 900 285.905 .01 5 74 91
i 900 285.942 .01 2 74 85
i 900 285.953 .01 4 74 90
i 900 286.017 .01 4 83 60
i 900 286.217 .01 4 77 48
i 900 286.243 .01 2 74 88
i 900 286.347 .01 5 74 93
i 900 286.393 .01 4 74 91
i 900 286.505 .01 2 74 91
i 900 286.599 .01 4 83 61
i 900 286.787 .01 2 74 94
i 900 286.808 .01 5 74 95
i 900 286.897 .01 4 74 92
i 900 287.131 .01 2 74 97
i 900 287.149 .01 4 83 62
i 900 287.23  .01 5 74 97
i 900 287.297 .01 4 74 93
i 900 287.45  .01 2 74 100
i 900 287.585 .01 4 77 47
i 900 287.752 .01 2 74 103
i 900 287.764 .01 4 77 44
i 900 287.796 .01 5 74 99
i 900 287.961 .01 4 74 95
i 900 287.974 .01 2 74 106
i 900 288.169 .01 4 83 61
i 900 288.255 .01 5 74 101
i 900 288.357 .01 2 74 109
i 900 288.603 .01 4 74 97
i 900 288.72  .01 2 74 112
i 900 288.797 .01 5 74 104
i 900 288.88  .01 2 74 115
i 900 289.042 .01 4 83 60
i 900 289.166 .01 4 74 99
i 900 289.182 .01 2 74 118
i 900 289.24  .01 5 74 106
i 900 289.565 .01 2 74 115
i 900 289.667 .01 4 74 100
i 900 289.705 .01 2 74 112
i 900 289.74  .01 5 74 109
i 900 289.807 .01 2 74 109
i 900 289.916 .01 4 83 59
i 900 289.948 .01 2 74 106
i 900 290.029 .01 4 74 103
i 900 290.05  .01 2 74 103
i 900 290.129 .01 2 74 100
i 900 290.21  .01 2 74 97
i 900 290.284 .01 5 74 111
i 900 290.29  .01 2 74 94
i 900 290.391 .01 2 74 91
i 900 290.491 .01 4 74 106
i 900 290.512 .01 2 74 88
i 900 290.693 .01 2 74 85
i 900 290.777 .01 2 74 82
i 900 290.79  .01 4 83 58
i 900 290.859 .01 2 74 79
i 900 290.897 .01 2 74 76
i 900 290.953 .01 4 74 109
i 900 290.957 .01 2 74 73
i 900 291.037 .01 2 74 70
i 900 291.211 .01 5 74 113
i 900 291.262 .01 2 83 49
i 900 291.535 .01 4 74 112
i 900 291.588 .01 5 74 116
i 900 291.664 .01 4 83 57
i 900 291.699 .01 2 83 51
i 900 291.802 .01 2 74 55
i 900 292.017 .01 4 74 114
i 900 292.104 .01 2 74 58
i 900 292.136 .01 2 83 53
i 900 292.44  .01 4 74 116
i 900 292.537 .01 4 83 56
i 900 292.573 .01 2 83 55
i 900 292.605 .01 2 74 61
i 900 292.829 .01 2 74 64
i 900 293.01  .01 2 83 57
i 900 293.131 .01 2 74 67
i 900 293.411 .01 4 83 55
i 900 293.446 .01 2 83 59
i 900 293.596 .01 2 74 70
i 900 294.025 .01 4 74 118
i 900 294.029 .01 2 83 62
i 900 294.036 .01 2 74 73
i 900 294.285 .01 4 83 54
i 900 294.466 .01 2 83 64
i 900 294.501 .01 5 74 115
i 900 294.537 .01 2 74 76
i 900 294.568 .01 4 74 121
i 900 294.798 .01 2 74 79
i 900 294.821 .01 5 74 112
i 900 295.04  .01 2 74 82
i 900 295.048 .01 2 83 67
i 900 295.103 .01 5 74 109
i 900 295.159 .01 4 83 53
i 900 295.262 .01 2 74 85
i 900 295.485 .01 2 83 69
i 900 295.524 .01 5 74 107
i 900 295.563 .01 2 74 88
i 900 295.825 .01 2 74 91
i 900 295.967 .01 5 74 104
i 900 296.033 .01 4 83 52
i 900 296.058 .01 4 77 45
i 900 296.068 .01 2 83 72
i 900 296.108 .01 2 74 94
i 900 296.25  .01 5 74 101
i 900 296.258 .01 4 77 48
i 900 296.403 .01 4 77 51
i 900 296.451 .01 2 74 97
i 900 296.505 .01 2 83 74
i 900 296.519 .01 4 77 54
i 900 296.669 .01 5 74 98
i 900 296.701 .01 4 77 57
i 900 296.77  .01 2 74 100
i 900 296.882 .01 4 77 60
i 900 296.906 .01 4 83 51
i 900 297.062 .01 4 77 63
i 900 297.073 .01 2 74 103
i 900 297.13  .01 5 74 96
i 900 297.201 .01 4 77 66
i 900 297.295 .01 2 74 106
i 900 297.383 .01 4 77 69
i 900 297.643 .01 4 77 72
i 900 297.653 .01 5 74 94
i 900 297.677 .01 2 74 109
i 900 297.78  .01 4 83 50
i 900 297.825 .01 4 77 75
i 900 298.04  .01 2 74 112
i 900 298.2   .01 2 74 115
i 900 298.496 .01 5 74 91
i 900 298.502 .01 2 74 118
i 900 298.654 .01 4 83 49
i 900 298.886 .01 2 74 115
i 900 299.025 .01 2 74 112
i 900 299.025 .01 4 74 119
i 900 299.127 .01 2 74 109
i 900 299.268 .01 2 74 106
i 900 299.278 .01 5 74 89
i 900 299.37  .01 2 74 103
i 900 299.449 .01 2 74 100
i 900 299.528 .01 4 83 48
i 900 299.528 .01 4 74 117
i 900 299.53  .01 2 74 97
i 900 299.61  .01 2 74 94
i 900 299.711 .01 2 74 91
i 900 299.832 .01 2 74 88
i 900 299.97  .01 4 74 114
i 900 300.013 .01 2 74 85
i 900 300.097 .01 2 74 82
i 900 300.179 .01 2 74 79
i 900 300.217 .01 2 74 76
i 900 300.269 .01 4 74 111
i 900 300.278 .01 2 74 73
i 900 300.358 .01 2 74 70
i 900 300.402 .01 4 83 47
i 900 300.711 .01 4 74 108
i 900 300.734 .01 5 74 90
i 900 301.122 .01 2 74 55
i 900 301.172 .01 4 74 105
i 900 301.275 .01 4 83 46
i 900 301.425 .01 2 74 58
i 900 301.636 .01 4 74 102
i 900 301.926 .01 2 74 61
i 900 302.098 .01 4 74 99
i 900 302.149 .01 2 74 64
i 900 302.152 .01 5 74 91
i 900 302.295 .01 4 83 45
i 900 302.451 .01 2 74 67
i 900 302.46  .01 4 74 96
i 900 302.755 .01 5 74 93
i 900 302.862 .01 4 74 93
i 900 302.916 .01 2 74 70
i 900 303.034 .01 4 83 44
i 900 303.302 .01 4 74 90
i 900 303.355 .01 5 74 95
i 900 303.357 .01 2 74 73
i 900 303.858 .01 2 74 76
i 900 303.902 .01 5 74 96
i 900 303.904 .01 4 74 87
i 900 304.119 .01 2 74 79
i 900 304.312 .01 4 77 77
i 900 304.36  .01 2 74 82
i 900 304.427 .01 4 74 84
i 900 304.472 .01 4 77 80
i 900 304.582 .01 2 74 85
i 900 304.642 .01 5 74 98
i 900 304.673 .01 4 77 83
i 900 304.834 .01 4 77 86
i 900 304.883 .01 2 74 88
i 900 305.05  .01 4 74 81
i 900 305.115 .01 4 77 89
i 900 305.143 .01 5 74 100
i 900 305.145 .01 2 74 91
i 900 305.428 .01 2 74 94
i 900 305.451 .01 4 74 78
i 900 305.576 .01 4 77 92
i 900 305.664 .01 5 74 102
i 900 305.772 .01 2 74 97
i 900 305.893 .01 4 74 75
i 900 306.091 .01 2 74 100
i 900 306.098 .01 4 77 94
i 900 306.228 .01 5 74 104
i 900 306.292 .01 4 74 72
i 900 306.393 .01 2 74 103
i 900 306.501 .01 4 77 95
i 900 306.615 .01 2 74 106
i 900 306.728 .01 5 74 107
i 900 306.796 .01 4 74 69
i 900 306.944 .01 4 77 96
i 900 306.997 .01 2 74 109
i 900 307.218 .01 4 74 66
i 900 307.36  .01 2 74 112
i 900 307.393 .01 5 74 109
i 900 307.52  .01 2 74 115
i 900 307.681 .01 4 74 63
i 900 307.726 .01 4 77 98
i 900 307.774 .01 5 74 112
i 900 307.823 .01 2 74 118
i 900 308.115 .01 5 74 115
i 900 308.143 .01 4 74 60
i 900 308.206 .01 2 74 115
i 900 308.346 .01 2 74 112
i 900 308.448 .01 2 74 109
i 900 308.588 .01 2 74 106
i 900 308.625 .01 4 74 58
i 900 308.69  .01 2 74 103
i 900 308.769 .01 2 74 100
i 900 308.784 .01 5 77 69
i 900 308.825 .01 5 77 72
i 900 308.851 .01 2 74 97
i 900 308.863 .01 5 77 75
i 900 308.931 .01 2 74 94
i 900 309.031 .01 2 74 91
i 900 309.153 .01 2 74 88
i 900 309.334 .01 2 74 85
i 900 309.347 .01 4 74 59
i 900 309.408 .01 4 74 62
i 900 309.411 .01 4 77 97
i 900 309.417 .01 2 74 82
i 900 309.5   .01 2 74 79
i 900 309.537 .01 2 74 76
i 900 309.598 .01 2 74 73
i 900 309.678 .01 2 74 70
i 900 309.872 .01 4 74 82
i 900 309.891 .01 3 74 55
i 900 309.903 .01 2 83 47
i 900 309.903 .01 3 83 75
i 900 309.903 .01 4 83 51
i 900 309.903 .01 5 83 0
i 900 309.912 .01 4 74 79
i 900 309.931 .01 3 74 59
i 900 309.932 .01 4 74 76
i 900 310.031 .01 3 74 62
i 900 310.092 .01 3 74 66
i 900 310.192 .01 3 74 69
i 900 310.246 .01 2 74 52
i 900 310.287 .01 2 74 56
i 900 310.306 .01 2 74 59
i 900 310.34  .01 2 83 48
i 900 310.347 .01 2 74 62
i 900 310.434 .01 4 74 78
i 900 310.473 .01 3 74 72
i 900 310.528 .01 2 74 65
i 900 310.694 .01 4 74 81
i 900 310.735 .01 3 74 75
i 900 310.811 .01 2 74 68
i 900 310.834 .01 3 74 79
i 900 310.876 .01 3 74 82
i 900 310.915 .01 3 74 86
i 900 310.922 .01 2 83 50
i 900 310.932 .01 3 74 89
i 900 310.936 .01 4 74 84
i 900 310.955 .01 3 74 92
i 900 310.976 .01 3 74 95
i 900 311.013 .01 3 74 99
i 900 311.075 .01 3 74 103
i 900 311.135 .01 2 74 71
i 900 311.135 .01 3 74 107
i 900 311.138 .01 4 74 87
i 900 311.195 .01 3 74 110
i 900 311.277 .01 3 74 113
i 900 311.334 .01 2 74 74
i 900 311.376 .01 3 74 116
i 900 311.457 .01 3 74 119
i 900 311.505 .01 2 83 52
i 900 311.517 .01 3 74 123
i 900 311.539 .01 4 74 90
i 900 311.558 .01 3 74 126
i 900 311.636 .01 2 74 77
i 900 311.738 .01 3 74 119
i 900 311.756 .01 3 74 104
i 900 311.775 .01 2 74 80
i 900 311.778 .01 3 74 91
i 900 311.798 .01 3 74 84
i 900 311.92  .01 3 74 81
i 900 311.959 .01 3 74 76
i 900 311.98  .01 4 74 93
i 900 312     .01 3 74 71
i 900 312.019 .01 3 74 68
i 900 312.039 .01 2 74 84
i 900 312.039 .01 3 74 64
i 900 312.087 .01 2 83 54
i 900 312.099 .01 2 74 87
i 900 312.099 .01 3 74 61
i 900 312.262 .01 2 74 90
i 900 312.283 .01 4 74 96
i 900 312.32  .01 2 74 93
i 900 312.34  .01 3 74 58
i 900 312.381 .01 3 74 55
i 900 312.399 .01 2 74 96
i 900 312.461 .01 2 74 99
i 900 312.461 .01 3 74 52
i 900 312.541 .01 2 74 102
i 900 312.564 .01 4 74 99
i 900 312.642 .01 2 74 105
i 900 312.721 .01 3 74 55
i 900 312.723 .01 2 74 108
i 900 312.743 .01 3 74 59
i 900 312.763 .01 3 74 63
i 900 312.801 .01 3 74 67
i 900 312.804 .01 4 74 102
i 900 312.815 .01 2 83 56
i 900 312.843 .01 3 74 71
i 900 312.862 .01 3 74 74
i 900 312.883 .01 3 74 79
i 900 312.903 .01 3 74 82
i 900 312.942 .01 3 74 85
i 900 312.963 .01 4 74 105
i 900 312.983 .01 3 74 88
i 900 313.022 .01 3 74 92
i 900 313.084 .01 3 74 95
i 900 313.124 .01 3 74 99
i 900 313.127 .01 2 74 107
i 900 313.164 .01 3 74 102
i 900 313.167 .01 2 74 103
i 900 313.186 .01 4 74 108
i 900 313.19  .01 2 74 100
i 900 313.224 .01 3 74 105
i 900 313.229 .01 2 74 97
i 900 313.304 .01 3 74 108
i 900 313.364 .01 3 74 111
i 900 313.389 .01 2 74 94
i 900 313.398 .01 2 83 58
i 900 313.434 .01 2 74 91
i 900 313.445 .01 3 74 114
i 900 313.472 .01 2 74 88
i 900 313.516 .01 2 74 85
i 900 313.565 .01 3 74 117
i 900 313.645 .01 3 74 120
i 900 313.672 .01 2 74 82
i 900 313.686 .01 3 74 123
i 900 313.727 .01 3 74 127
i 900 313.757 .01 2 74 78
i 900 313.796 .01 2 74 75
i 900 313.899 .01 2 74 72
i 900 313.928 .01 4 74 107
i 900 313.957 .01 2 74 69
i 900 313.967 .01 3 74 120
i 900 313.98  .01 2 83 60
i 900 313.987 .01 3 74 116
i 900 313.999 .01 2 74 66
i 900 314.007 .01 3 74 111
i 900 314.039 .01 2 74 63
i 900 314.048 .01 3 74 107
i 900 314.059 .01 2 74 60
i 900 314.088 .01 3 74 104
i 900 314.098 .01 2 74 57
i 900 314.125 .01 3 74 100
i 900 314.152 .01 3 74 97
i 900 314.159 .01 2 74 54
i 900 314.17  .01 4 74 104
i 900 314.188 .01 3 74 92
i 900 314.207 .01 3 74 89
i 900 314.228 .01 3 74 86
i 900 314.249 .01 3 74 82
i 900 314.261 .01 2 74 51
i 900 314.268 .01 3 74 77
i 900 314.287 .01 3 74 73
i 900 314.309 .01 3 74 69
i 900 314.32  .01 2 74 48
i 900 314.328 .01 3 74 66
i 900 314.349 .01 3 74 63
i 900 314.381 .01 2 74 45
i 900 314.388 .01 3 74 60
i 900 314.563 .01 2 74 51
i 900 314.563 .01 2 83 62
i 900 314.582 .01 2 74 56
i 900 314.602 .01 2 74 60
i 900 314.622 .01 2 74 64
i 900 314.639 .01 2 74 67
i 900 314.666 .01 2 74 70
i 900 314.683 .01 2 74 73
i 900 314.689 .01 4 74 101
i 900 314.722 .01 2 74 77
i 900 314.743 .01 2 74 80
i 900 314.783 .01 2 74 85
i 900 314.803 .01 2 74 88
i 900 314.843 .01 2 74 93
i 900 314.851 .01 3 74 59
i 900 314.883 .01 2 74 97
i 900 314.944 .01 2 74 101
i 900 314.99  .01 4 74 98
i 900 315.132 .01 3 74 56
i 900 315.145 .01 2 83 64
i 900 315.192 .01 3 74 59
i 900 315.212 .01 3 74 62
i 900 315.227 .01 2 74 98
i 900 315.253 .01 3 74 68
i 900 315.272 .01 3 74 71
i 900 315.313 .01 3 74 75
i 900 315.348 .01 2 74 95
i 900 315.392 .01 3 74 80
i 900 315.45  .01 2 74 92
i 900 315.454 .01 3 74 83
i 900 315.511 .01 2 74 89
i 900 315.556 .01 3 74 86
i 900 315.573 .01 2 74 86
i 900 315.582 .01 2 83 65
i 900 315.595 .01 3 74 89
i 900 315.675 .01 3 74 92
i 900 315.676 .01 2 74 83
i 900 315.696 .01 4 74 95
i 900 315.732 .01 2 74 80
i 900 315.734 .01 3 74 95
i 900 315.774 .01 2 74 77
i 900 315.813 .01 2 74 73
i 900 315.841 .01 4 77 96
i 900 315.854 .01 2 74 70
i 900 315.897 .01 2 74 66
i 900 315.914 .01 3 74 98
i 900 315.934 .01 2 74 63
i 900 315.978 .01 2 74 60
i 900 315.997 .01 3 74 101
i 900 316.036 .01 2 74 56
i 900 316.054 .01 3 74 104
i 900 316.096 .01 3 74 108
i 900 316.097 .01 2 74 52
i 900 316.118 .01 2 74 49
i 900 316.122 .01 4 77 93
i 900 316.156 .01 3 74 112
i 900 316.165 .01 2 83 67
i 900 316.195 .01 2 74 46
i 900 316.238 .01 4 74 92
i 900 316.297 .01 3 74 109
i 900 316.317 .01 3 74 105
i 900 316.323 .01 4 77 90
i 900 316.337 .01 3 74 100
i 900 316.338 .01 2 74 51
i 900 316.355 .01 3 74 96
i 900 316.359 .01 2 74 54
i 900 316.399 .01 2 74 59
i 900 316.417 .01 3 74 93
i 900 316.439 .01 2 74 62
i 900 316.457 .01 3 74 90
i 900 316.478 .01 3 74 87
i 900 316.484 .01 4 77 87
i 900 316.497 .01 3 74 84
i 900 316.517 .01 3 74 81
i 900 316.52  .01 2 74 65
i 900 316.537 .01 3 74 76
i 900 316.557 .01 3 74 72
i 900 316.576 .01 3 74 69
i 900 316.601 .01 3 74 65
i 900 316.618 .01 3 74 61
i 900 316.622 .01 2 74 69
i 900 316.638 .01 3 74 58
i 900 316.664 .01 2 74 72
i 900 316.678 .01 3 74 52
i 900 316.679 .01 4 74 89
i 900 316.698 .01 3 74 49
i 900 316.703 .01 2 74 76
i 900 316.741 .01 2 74 80
i 900 316.747 .01 2 83 69
i 900 316.784 .01 2 74 83
i 900 316.824 .01 2 74 86
i 900 316.864 .01 2 74 89
i 900 316.904 .01 2 74 92
i 900 316.944 .01 2 74 95
i 900 316.967 .01 4 77 88
i 900 317.005 .01 2 74 99
i 900 317.027 .01 4 77 91
i 900 317.064 .01 2 74 102
i 900 317.104 .01 2 74 105
i 900 317.104 .01 4 77 94
i 900 317.12  .01 3 74 46
i 900 317.166 .01 2 74 109
i 900 317.167 .01 4 77 97
i 900 317.2   .01 3 74 43
i 900 317.227 .01 4 77 100
i 900 317.302 .01 4 74 88
i 900 317.307 .01 4 77 103
i 900 317.33  .01 2 83 71
i 900 317.362 .01 3 74 46
i 900 317.402 .01 3 74 50
i 900 317.427 .01 2 74 105
i 900 317.442 .01 3 74 53
i 900 317.448 .01 2 74 102
i 900 317.467 .01 2 74 99
i 900 317.482 .01 3 74 56
i 900 317.488 .01 2 74 96
i 900 317.502 .01 3 74 59
i 900 317.528 .01 2 74 92
i 900 317.539 .01 3 74 63
i 900 317.581 .01 3 74 66
i 900 317.602 .01 3 74 69
i 900 317.624 .01 3 74 72
i 900 317.624 .01 4 74 85
i 900 317.662 .01 3 74 75
i 900 317.669 .01 2 74 89
i 900 317.703 .01 3 74 78
i 900 317.743 .01 3 74 82
i 900 317.768 .01 2 74 86
i 900 317.812 .01 2 74 83
i 900 317.823 .01 3 74 85
i 900 317.848 .01 2 74 80
i 900 317.863 .01 3 74 88
i 900 317.889 .01 2 74 76
i 900 317.912 .01 2 83 73
i 900 317.929 .01 2 74 73
i 900 317.963 .01 3 74 91
i 900 317.985 .01 4 74 82
i 900 317.989 .01 2 74 69
i 900 318.03  .01 2 74 66
i 900 318.103 .01 3 74 94
i 900 318.224 .01 3 74 97
i 900 318.272 .01 2 74 69
i 900 318.313 .01 2 74 73
i 900 318.349 .01 2 83 74
i 900 318.353 .01 2 74 76
i 900 318.372 .01 2 74 79
i 900 318.425 .01 3 74 100
i 900 318.433 .01 2 74 82
i 900 318.493 .01 2 74 86
i 900 318.533 .01 2 74 89
i 900 318.547 .01 4 74 83
i 900 318.567 .01 3 74 97
i 900 318.592 .01 2 74 92
i 900 318.605 .01 3 74 94
i 900 318.635 .01 2 74 95
i 900 318.645 .01 3 74 91
i 900 318.686 .01 3 74 88
i 900 318.688 .01 4 74 86
i 900 318.695 .01 2 74 98
i 900 318.726 .01 3 74 83
i 900 318.746 .01 3 74 80
i 900 318.767 .01 3 74 76
i 900 318.807 .01 3 74 70
i 900 318.828 .01 3 74 67
i 900 318.847 .01 3 74 63
i 900 318.848 .01 4 74 89
i 900 318.868 .01 3 74 60
i 900 318.876 .01 2 74 95
i 900 318.889 .01 3 74 56
i 900 318.908 .01 3 74 53
i 900 318.917 .01 2 74 92
i 900 318.927 .01 3 74 49
i 900 318.938 .01 2 74 89
i 900 318.967 .01 3 74 44
i 900 318.979 .01 2 74 86
i 900 318.987 .01 3 74 41
i 900 318.999 .01 2 74 83
i 900 319.028 .01 3 74 36
i 900 319.039 .01 2 74 79
i 900 319.051 .01 3 74 33
i 900 319.059 .01 2 74 76
i 900 319.102 .01 2 74 73
i 900 319.107 .01 3 74 30
i 900 319.16  .01 2 74 70
i 900 319.26  .01 2 74 74
i 900 319.279 .01 2 74 79
i 900 319.3   .01 2 74 83
i 900 319.321 .01 2 74 87
i 900 319.34  .01 2 74 90
i 900 319.368 .01 3 74 33
i 900 319.381 .01 2 74 94
i 900 319.409 .01 3 74 36
i 900 319.421 .01 2 74 99
i 900 319.46  .01 2 74 102
i 900 319.48  .01 2 74 105
i 900 319.493 .01 3 74 39
i 900 319.52  .01 2 74 109
i 900 319.548 .01 3 74 42
i 900 319.582 .01 2 74 112
i 900 319.61  .01 3 74 45
i 900 319.66  .01 4 83 52
i 900 319.683 .01 2 74 109
i 900 319.69  .01 3 74 48
i 900 319.703 .01 2 74 104
i 900 319.723 .01 2 74 98
i 900 319.744 .01 2 74 92
i 900 319.763 .01 2 74 88
i 900 319.786 .01 2 74 83
i 900 319.803 .01 2 74 79
i 900 319.823 .01 2 74 75
i 900 319.845 .01 2 74 72
i 900 319.851 .01 3 74 51
i 900 319.911 .01 3 74 54
i 900 319.938 .01 4 74 79
i 900 319.993 .01 3 74 58
i 900 320.031 .01 3 74 61
i 900 320.071 .01 3 74 64
i 900 320.132 .01 3 74 67
i 900 320.165 .01 2 74 79
i 900 320.172 .01 3 74 70
i 900 320.186 .01 2 74 84
i 900 320.205 .01 2 74 88
i 900 320.224 .01 2 74 91
i 900 320.253 .01 3 74 73
i 900 320.264 .01 2 74 95
i 900 320.313 .01 3 74 76
i 900 320.34  .01 4 74 77
i 900 320.353 .01 3 74 80
i 900 320.393 .01 3 74 83
i 900 320.434 .01 3 74 86
i 900 320.446 .01 2 74 98
i 900 320.489 .01 2 74 101
i 900 320.529 .01 2 74 104
i 900 320.534 .01 3 74 89
i 900 320.614 .01 3 74 92
i 900 320.654 .01 3 74 95
i 900 320.695 .01 3 74 99
i 900 320.71  .01 2 74 101
i 900 320.73  .01 2 74 98
i 900 320.733 .01 3 74 105
i 900 320.747 .01 2 74 95
i 900 320.774 .01 3 74 109
i 900 320.79  .01 2 74 90
i 900 320.813 .01 3 74 115
i 900 320.83  .01 2 74 86
i 900 320.835 .01 3 74 119
i 900 320.87  .01 2 74 83
i 900 320.875 .01 3 74 123
i 900 320.911 .01 2 74 80
i 900 320.956 .01 3 74 126
i 900 320.972 .01 2 74 76
i 900 320.983 .01 4 74 75
i 900 320.995 .01 3 74 121
i 900 321.012 .01 2 74 71
i 900 321.016 .01 3 74 115
i 900 321.034 .01 3 74 108
i 900 321.052 .01 2 74 67
i 900 321.056 .01 3 74 102
i 900 321.076 .01 3 74 98
i 900 321.095 .01 3 74 95
i 900 321.113 .01 2 74 64
i 900 321.115 .01 3 74 92
i 900 321.198 .01 3 74 89
i 900 321.233 .01 2 74 60
i 900 321.237 .01 3 74 86
i 900 321.255 .01 3 74 83
i 900 321.277 .01 3 74 80
i 900 321.296 .01 2 74 56
i 900 321.296 .01 3 74 76
i 900 321.308 .01 4 77 102
i 900 321.314 .01 2 74 53
i 900 321.317 .01 3 74 73
i 900 321.336 .01 2 74 50
i 900 321.348 .01 4 77 105
i 900 321.357 .01 3 74 69
i 900 321.375 .01 2 74 46
i 900 321.377 .01 3 74 65
i 900 321.42  .01 3 74 60
i 900 321.457 .01 3 74 55
i 900 321.497 .01 3 74 50
i 900 321.517 .01 2 74 52
i 900 321.537 .01 2 74 59
i 900 321.558 .01 2 74 66
i 900 321.579 .01 2 74 72
i 900 321.596 .01 2 74 77
i 900 321.621 .01 2 74 82
i 900 321.638 .01 2 74 85
i 900 321.645 .01 4 74 74
i 900 321.659 .01 2 74 88
i 900 321.671 .01 4 77 108
i 900 321.678 .01 2 74 91
i 900 321.718 .01 2 74 95
i 900 321.761 .01 2 74 99
i 900 321.798 .01 2 74 104
i 900 321.84  .01 2 74 108
i 900 321.878 .01 3 74 53
i 900 321.88  .01 2 74 112
i 900 321.917 .01 3 74 56
i 900 321.959 .01 3 74 59
i 900 321.98  .01 2 74 109
i 900 322     .01 2 74 106
i 900 322.02  .01 2 74 102
i 900 322.02  .01 3 74 64
i 900 322.041 .01 2 74 99
i 900 322.051 .01 4 77 111
i 900 322.059 .01 3 74 67
i 900 322.063 .01 2 74 96
i 900 322.08  .01 2 74 93
i 900 322.101 .01 2 74 90
i 900 322.119 .01 2 74 87
i 900 322.12  .01 3 74 70
i 900 322.16  .01 2 74 83
i 900 322.161 .01 3 74 74
i 900 322.221 .01 2 74 80
i 900 322.221 .01 3 74 77
i 900 322.26  .01 3 74 82
i 900 322.281 .01 3 74 85
i 900 322.341 .01 3 74 88
i 900 322.381 .01 2 74 77
i 900 322.388 .01 4 74 72
i 900 322.402 .01 3 74 92
i 900 322.42  .01 2 74 74
i 900 322.473 .01 2 74 70
i 900 322.483 .01 2 74 67
i 900 322.501 .01 3 74 95
i 900 322.502 .01 2 74 63
i 900 322.522 .01 2 74 60
i 900 322.559 .01 2 74 56
i 900 322.581 .01 2 74 53
i 900 322.621 .01 2 74 49
i 900 322.642 .01 3 74 98
i 900 322.724 .01 2 74 52
i 900 322.741 .01 3 74 101
i 900 322.744 .01 2 74 56
i 900 322.762 .01 2 74 63
i 900 322.783 .01 3 74 104
i 900 322.785 .01 2 74 69
i 900 322.803 .01 2 74 74
i 900 322.824 .01 2 74 78
i 900 322.843 .01 3 74 107
i 900 322.864 .01 2 74 81
i 900 322.943 .01 3 74 110
i 900 322.984 .01 3 74 113
i 900 323.006 .01 2 74 84
i 900 323.027 .01 2 74 87
i 900 323.046 .01 3 74 116
i 900 323.047 .01 2 74 91
i 900 323.068 .01 2 74 95
i 900 323.088 .01 2 74 98
i 900 323.104 .01 3 74 120
i 900 323.128 .01 2 74 101
i 900 323.144 .01 3 74 123
i 900 323.188 .01 2 74 105
i 900 323.192 .01 4 74 70
i 900 323.264 .01 3 74 119
i 900 323.284 .01 3 74 115
i 900 323.304 .01 3 74 111
i 900 323.311 .01 2 74 99
i 900 323.325 .01 3 74 108
i 900 323.33  .01 2 74 93
i 900 323.348 .01 3 74 105
i 900 323.349 .01 2 74 88
i 900 323.365 .01 3 74 102
i 900 323.37  .01 2 74 83
i 900 323.391 .01 2 74 80
i 900 323.405 .01 3 74 98
i 900 323.41  .01 2 74 76
i 900 323.45  .01 2 74 73
i 900 323.465 .01 3 74 95
i 900 323.506 .01 3 74 92
i 900 323.546 .01 3 74 88
i 900 323.586 .01 3 74 85
i 900 323.613 .01 2 74 69
i 900 323.626 .01 3 74 82
i 900 323.633 .01 2 74 64
i 900 323.649 .01 3 74 79
i 900 323.654 .01 2 74 59
i 900 323.666 .01 3 74 76
i 900 323.677 .01 2 74 56
i 900 323.705 .01 3 74 71
i 900 323.713 .01 2 74 52
i 900 323.747 .01 3 74 66
i 900 323.755 .01 2 74 48
i 900 323.767 .01 3 74 62
i 900 323.787 .01 3 74 58
i 900 323.794 .01 4 74 69
i 900 323.807 .01 3 74 55
i 900 323.847 .01 3 74 52
i 900 323.854 .01 2 74 54
i 900 323.876 .01 2 74 60
i 900 323.894 .01 2 74 69
i 900 323.916 .01 2 74 79
i 900 323.937 .01 2 74 86
i 900 323.955 .01 2 74 91
i 900 323.967 .01 3 74 49
i 900 323.978 .01 2 74 95
i 900 323.996 .01 2 74 98
i 900 324.016 .01 2 74 102
i 900 324.036 .01 2 74 105
i 900 324.076 .01 2 74 109
i 900 324.097 .01 2 74 112
i 900 324.115 .01 2 74 115
i 900 324.149 .01 3 74 46
i 900 324.156 .01 2 74 120
i 900 324.209 .01 3 74 42
i 900 324.338 .01 2 74 117
i 900 324.36  .01 2 74 111
i 900 324.369 .01 3 74 45
i 900 324.381 .01 2 74 106
i 900 324.391 .01 3 74 48
i 900 324.402 .01 2 74 101
i 900 324.41  .01 3 74 52
i 900 324.421 .01 2 74 95
i 900 324.443 .01 2 74 90
i 900 324.461 .01 2 74 86
i 900 324.47  .01 3 74 55
i 900 324.482 .01 2 74 83
i 900 324.51  .01 3 74 58
i 900 324.522 .01 2 74 80
i 900 324.55  .01 3 74 62
i 900 324.557 .01 4 74 67
i 900 324.59  .01 3 74 65
i 900 324.63  .01 3 74 68
i 900 324.67  .01 3 74 73
i 900 324.73  .01 3 74 76
i 900 324.77  .01 3 74 79
i 900 324.785 .01 2 74 77
i 900 324.804 .01 2 74 74
i 900 324.811 .01 3 74 82
i 900 324.824 .01 2 74 69
i 900 324.846 .01 2 74 63
i 900 324.851 .01 3 74 85
i 900 324.864 .01 2 74 56
i 900 324.885 .01 2 74 52
i 900 324.892 .01 3 74 88
i 900 324.905 .01 2 74 49
i 900 324.944 .01 2 74 46
i 900 324.963 .01 4 77 109
i 900 324.971 .01 3 74 91
i 900 325.033 .01 3 74 94
i 900 325.045 .01 2 74 52
i 900 325.065 .01 2 74 56
i 900 325.086 .01 2 74 62
i 900 325.107 .01 2 74 67
i 900 325.126 .01 2 74 72
i 900 325.147 .01 2 74 76
i 900 325.152 .01 3 74 97
i 900 325.166 .01 2 74 80
i 900 325.186 .01 2 74 83
i 900 325.233 .01 3 74 100
i 900 325.245 .01 4 77 106
i 900 325.268 .01 2 74 86
i 900 325.307 .01 2 74 89
i 900 325.313 .01 3 74 103
i 900 325.326 .01 2 74 92
i 900 325.346 .01 2 74 96
i 900 325.368 .01 2 74 100
i 900 325.387 .01 2 74 103
i 900 325.415 .01 3 74 107
i 900 325.429 .01 2 74 106
i 900 325.513 .01 3 74 110
i 900 325.54  .01 4 74 66
i 900 325.59  .01 2 74 103
i 900 325.595 .01 3 74 105
i 900 325.609 .01 2 74 99
i 900 325.615 .01 3 74 101
i 900 325.631 .01 2 74 94
i 900 325.652 .01 2 74 89
i 900 325.654 .01 3 74 96
i 900 325.673 .01 2 74 84
i 900 325.693 .01 2 74 78
i 900 325.694 .01 3 74 92
i 900 325.712 .01 2 74 73
i 900 325.732 .01 2 74 69
i 900 325.735 .01 3 74 88
i 900 325.752 .01 2 74 66
i 900 325.795 .01 3 74 85
i 900 325.835 .01 3 74 81
i 900 325.855 .01 3 74 78
i 900 325.872 .01 2 74 63
i 900 325.875 .01 3 74 75
i 900 325.895 .01 3 74 72
i 900 325.912 .01 2 74 59
i 900 325.915 .01 3 74 69
i 900 325.934 .01 2 74 56
i 900 325.937 .01 3 74 65
i 900 325.955 .01 2 74 53
i 900 325.955 .01 3 74 62
i 900 325.976 .01 2 74 49
i 900 325.976 .01 3 74 59
i 900 325.996 .01 3 74 56
i 900 325.999 .01 2 74 45
i 900 326.018 .01 3 74 52
i 900 326.035 .01 2 74 41
i 900 326.036 .01 3 74 49
i 900 326.074 .01 3 74 45
i 900 326.116 .01 3 74 42
i 900 326.143 .01 4 74 64
i 900 326.156 .01 2 74 45
i 900 326.177 .01 2 74 53
i 900 326.198 .01 2 74 63
i 900 326.22  .01 2 74 71
i 900 326.239 .01 2 74 78
i 900 326.257 .01 2 74 85
i 900 326.278 .01 2 74 90
i 900 326.298 .01 2 74 94
i 900 326.319 .01 2 74 97
i 900 326.337 .01 2 74 100
i 900 326.355 .01 2 74 103
i 900 326.399 .01 2 74 108
i 900 326.438 .01 2 74 113
i 900 326.478 .01 2 74 117
i 900 326.5   .01 2 74 120
i 900 326.54  .01 2 74 124
i 900 326.579 .01 3 74 44
i 900 326.618 .01 3 74 47
i 900 326.66  .01 2 74 121
i 900 326.679 .01 3 74 51
i 900 326.681 .01 2 74 118
i 900 326.7   .01 2 74 113
i 900 326.718 .01 3 74 56
i 900 326.721 .01 2 74 108
i 900 326.74  .01 2 74 103
i 900 326.76  .01 3 74 59
i 900 326.761 .01 2 74 100
i 900 326.779 .01 2 74 97
i 900 326.819 .01 3 74 63
i 900 326.824 .01 2 74 93
i 900 326.859 .01 3 74 68
i 900 326.86  .01 2 74 90
i 900 326.898 .01 3 74 72
i 900 326.942 .01 2 74 87
i 900 326.96  .01 3 74 76
i 900 327     .01 3 74 81
i 900 327.08  .01 3 74 84
i 900 327.119 .01 3 74 87
i 900 327.122 .01 2 74 84
i 900 327.164 .01 2 74 79
i 900 327.179 .01 3 74 90
i 900 327.183 .01 2 74 73
i 900 327.206 .01 2 74 68
i 900 327.221 .01 3 74 93
i 900 327.223 .01 2 74 64
i 900 327.284 .01 2 74 61
i 900 327.301 .01 3 74 96
i 900 327.34  .01 3 74 99
i 900 327.404 .01 2 74 67
i 900 327.425 .01 2 74 70
i 900 327.442 .01 3 74 102
i 900 327.444 .01 2 74 73
i 900 327.485 .01 2 74 79
i 900 327.502 .01 3 74 105
i 900 327.505 .01 2 74 82
i 900 327.545 .01 2 74 87
i 900 327.564 .01 2 74 90
i 900 327.582 .01 3 74 108
i 900 327.604 .01 2 74 94
i 900 327.648 .01 2 74 97
i 900 327.682 .01 3 74 111
i 900 327.686 .01 2 74 101
i 900 327.73  .01 4 74 65
i 900 327.781 .01 3 74 114
i 900 327.887 .01 2 74 95
i 900 327.906 .01 2 74 90
i 900 327.927 .01 2 74 85
i 900 327.946 .01 3 74 108
i 900 327.948 .01 2 74 81
i 900 327.963 .01 3 74 101
i 900 327.971 .01 2 74 76
i 900 327.984 .01 3 74 95
i 900 328.002 .01 3 74 89
i 900 328.01  .01 2 74 71
i 900 328.027 .01 3 74 84
i 900 328.044 .01 3 74 80
i 900 328.051 .01 4 74 68
i 900 328.052 .01 2 74 68
i 900 328.064 .01 3 74 76
i 900 328.104 .01 3 74 73
i 900 328.145 .01 3 74 67
i 900 328.164 .01 3 74 63
i 900 328.186 .01 3 74 59
i 900 328.204 .01 3 74 56
i 900 328.226 .01 3 74 52
i 900 328.245 .01 3 74 47
i 900 328.253 .01 2 74 64
i 900 328.266 .01 3 74 44
i 900 328.275 .01 2 74 60
i 900 328.285 .01 3 74 41
i 900 328.296 .01 2 74 56
i 900 328.306 .01 3 74 38
i 900 328.315 .01 2 74 53
i 900 328.336 .01 2 74 50
i 900 328.345 .01 3 74 35
i 900 328.376 .01 2 74 47
i 900 328.517 .01 2 74 53
i 900 328.537 .01 2 74 61
i 900 328.558 .01 2 74 68
i 900 328.578 .01 2 74 73
i 900 328.599 .01 2 74 76
i 900 328.638 .01 2 74 80
i 900 328.679 .01 2 74 84
i 900 328.717 .01 2 74 89
i 900 328.758 .01 2 74 93
i 900 328.798 .01 2 74 98
i 900 328.838 .01 2 74 102
i 900 328.88  .01 2 74 105
i 900 328.948 .01 3 74 36
i 900 329.019 .01 2 74 102
i 900 329.04  .01 2 74 98
i 900 329.059 .01 2 74 93
i 900 329.068 .01 3 74 39
i 900 329.08  .01 2 74 90
i 900 329.099 .01 2 74 87
i 900 329.108 .01 3 74 42
i 900 329.148 .01 3 74 45
i 900 329.16  .01 2 74 83
i 900 329.189 .01 3 74 48
i 900 329.2   .01 2 74 80
i 900 329.221 .01 2 74 77
i 900 329.229 .01 3 74 51
i 900 329.258 .01 4 74 79
i 900 329.26  .01 2 74 74
i 900 329.267 .01 3 74 54
i 900 329.272 .01 4 83 53
i 900 329.289 .01 3 74 57
i 900 329.301 .01 2 74 69
i 900 329.309 .01 3 74 63
i 900 329.32  .01 2 74 66
i 900 329.33  .01 3 74 68
i 900 329.342 .01 2 74 62
i 900 329.349 .01 3 74 72
i 900 329.36  .01 2 74 59
i 900 329.381 .01 2 74 56
i 900 329.391 .01 3 74 76
i 900 329.402 .01 2 74 52
i 900 329.425 .01 2 74 48
i 900 329.431 .01 3 74 80
i 900 329.443 .01 2 74 45
i 900 329.45  .01 3 74 83
i 900 329.483 .01 2 74 41
i 900 329.49  .01 3 74 87
i 900 329.53  .01 3 74 90
i 900 329.569 .01 3 74 94
i 900 329.59  .01 3 74 97
i 900 329.603 .01 2 74 44
i 900 329.631 .01 3 74 100
i 900 329.66  .01 4 74 77
i 900 329.662 .01 2 74 47
i 900 329.67  .01 3 74 103
i 900 329.751 .01 3 74 106
i 900 329.766 .01 2 74 50
i 900 329.786 .01 2 74 56
i 900 329.808 .01 2 74 63
i 900 329.811 .01 3 74 109
i 900 329.826 .01 2 74 69
i 900 329.847 .01 2 74 75
i 900 329.866 .01 2 74 79
i 900 329.888 .01 2 74 82
i 900 329.892 .01 3 74 112
i 900 329.927 .01 2 74 86
i 900 329.932 .01 3 74 115
i 900 329.948 .01 2 74 89
i 900 329.986 .01 2 74 94
i 900 329.991 .01 3 74 119
i 900 330.008 .01 2 74 97
i 900 330.052 .01 2 74 100
i 900 330.052 .01 3 74 124
i 900 330.092 .01 3 74 127
i 900 330.128 .01 2 74 95
i 900 330.149 .01 2 74 91
i 900 330.153 .01 3 74 122
i 900 330.169 .01 2 74 88
i 900 330.175 .01 3 74 116
i 900 330.192 .01 3 74 109
i 900 330.209 .01 2 74 84
i 900 330.213 .01 3 74 101
i 900 330.232 .01 3 74 93
i 900 330.25  .01 2 74 80
i 900 330.253 .01 3 74 87
i 900 330.273 .01 2 74 77
i 900 330.273 .01 3 74 82
i 900 330.294 .01 3 74 74
i 900 330.303 .01 4 74 75
i 900 330.311 .01 2 74 73
i 900 330.312 .01 3 74 65
i 900 330.334 .01 3 74 58
i 900 330.353 .01 2 74 69
i 900 330.354 .01 3 74 51
i 900 330.374 .01 3 74 45
i 900 330.391 .01 2 74 66
i 900 330.393 .01 3 74 40
i 900 330.414 .01 3 74 34
i 900 330.433 .01 3 74 28
i 900 330.454 .01 3 74 22
i 900 330.476 .01 3 74 18
i 900 330.494 .01 3 74 14
i 900 330.512 .01 2 74 63
i 900 330.531 .01 2 74 60
i 900 330.534 .01 3 74 11
i 900 330.574 .01 2 74 54
i 900 330.592 .01 2 74 50
i 900 330.613 .01 2 74 47
i 900 330.628 .01 4 77 102
i 900 330.655 .01 2 74 43
i 900 330.669 .01 4 77 105
i 900 330.675 .01 3 74 15
i 900 330.695 .01 3 74 20
i 900 330.715 .01 3 74 25
i 900 330.735 .01 3 74 31
i 900 330.755 .01 3 74 35
i 900 330.775 .01 3 74 38
i 900 330.792 .01 2 74 50
i 900 330.795 .01 3 74 42
i 900 330.813 .01 2 74 58
i 900 330.832 .01 2 74 68
i 900 330.838 .01 3 74 47
i 900 330.853 .01 2 74 77
i 900 330.875 .01 3 74 52
i 900 330.876 .01 2 74 82
i 900 330.916 .01 2 74 85
i 900 330.919 .01 3 74 55
i 900 330.966 .01 4 74 74
i 900 330.974 .01 3 74 58
i 900 330.977 .01 2 74 89
i 900 330.991 .01 4 77 108
i 900 330.995 .01 2 74 92
i 900 331.016 .01 3 74 61
i 900 331.036 .01 2 74 95
i 900 331.076 .01 2 74 99
i 900 331.076 .01 3 74 64
i 900 331.12  .01 2 74 102
i 900 331.156 .01 3 74 67
i 900 331.178 .01 2 74 105
i 900 331.217 .01 3 74 71
i 900 331.277 .01 3 74 75
i 900 331.298 .01 2 74 99
i 900 331.319 .01 2 74 93
i 900 331.337 .01 3 74 79
i 900 331.341 .01 2 74 88
i 900 331.359 .01 2 74 83
i 900 331.371 .01 4 77 111
i 900 331.378 .01 2 74 80
i 900 331.399 .01 2 74 76
i 900 331.42  .01 2 74 72
i 900 331.439 .01 3 74 82
i 900 331.461 .01 2 74 69
i 900 331.497 .01 3 74 86
i 900 331.558 .01 3 74 90
i 900 331.598 .01 3 74 93
i 900 331.636 .01 3 74 96
i 900 331.679 .01 3 74 99
i 900 331.701 .01 2 74 65
i 900 331.709 .01 4 74 72
i 900 331.718 .01 3 74 102
i 900 331.722 .01 2 74 60
i 900 331.743 .01 2 74 56
i 900 331.76  .01 3 74 105
i 900 331.763 .01 2 74 52
i 900 331.779 .01 3 74 108
i 900 331.784 .01 2 74 48
i 900 331.824 .01 2 74 44
i 900 331.838 .01 3 74 112
i 900 331.899 .01 3 74 115
i 900 331.98  .01 3 74 118
i 900 331.984 .01 2 74 50
i 900 332.003 .01 2 74 56
i 900 332.02  .01 3 74 121
i 900 332.023 .01 2 74 61
i 900 332.045 .01 2 74 65
i 900 332.064 .01 2 74 69
i 900 332.085 .01 2 74 72
i 900 332.103 .01 3 74 124
i 900 332.16  .01 3 74 127
i 900 332.285 .01 2 74 75
i 900 332.304 .01 2 74 79
i 900 332.328 .01 2 74 84
i 900 332.346 .01 2 74 90
i 900 332.365 .01 2 74 94
i 900 332.386 .01 2 74 97
i 900 332.403 .01 3 74 122
i 900 332.421 .01 3 74 118
i 900 332.427 .01 2 74 100
i 900 332.442 .01 3 74 115
i 900 332.46  .01 3 74 111
i 900 332.482 .01 3 74 107
i 900 332.502 .01 3 74 102
i 900 332.512 .01 4 74 70
i 900 332.523 .01 3 74 98
i 900 332.528 .01 2 74 96
i 900 332.544 .01 3 74 93
i 900 332.547 .01 2 74 92
i 900 332.562 .01 3 74 88
i 900 332.568 .01 2 74 89
i 900 332.584 .01 3 74 83
i 900 332.587 .01 2 74 86
i 900 332.601 .01 3 74 79
i 900 332.608 .01 2 74 83
i 900 332.626 .01 3 74 74
i 900 332.643 .01 3 74 69
i 900 332.649 .01 2 74 79
i 900 332.662 .01 3 74 64
i 900 332.669 .01 2 74 76
i 900 332.681 .01 3 74 60
i 900 332.723 .01 3 74 56
i 900 332.728 .01 2 74 73
i 900 332.766 .01 3 74 50
i 900 332.803 .01 3 74 45
i 900 332.823 .01 3 74 42
i 900 332.83  .01 2 74 68
i 900 332.845 .01 3 74 39
i 900 332.848 .01 2 74 64
i 900 332.871 .01 2 74 59
i 900 332.885 .01 3 74 35
i 900 332.889 .01 2 74 55
i 900 332.911 .01 2 74 52
i 900 332.932 .01 2 74 49
i 900 332.944 .01 3 74 32
i 900 332.972 .01 2 74 45
i 900 333.013 .01 2 74 41
i 900 333.053 .01 2 74 36
i 900 333.074 .01 2 74 33
i 900 333.105 .01 3 74 35
i 900 333.114 .01 4 74 69
i 900 333.124 .01 3 74 38
i 900 333.165 .01 3 74 42
i 900 333.172 .01 2 74 39
i 900 333.194 .01 2 74 48
i 900 333.206 .01 3 74 45
i 900 333.213 .01 2 74 57
i 900 333.234 .01 2 74 65
i 900 333.245 .01 3 74 48
i 900 333.253 .01 2 74 72
i 900 333.274 .01 2 74 77
i 900 333.287 .01 3 74 52
i 900 333.294 .01 2 74 81
i 900 333.336 .01 2 74 85
i 900 333.366 .01 3 74 55
i 900 333.406 .01 3 74 58
i 900 333.415 .01 2 74 88
i 900 333.455 .01 2 74 91
i 900 333.466 .01 3 74 61
i 900 333.495 .01 2 74 95
i 900 333.516 .01 2 74 99
i 900 333.556 .01 2 74 102
i 900 333.567 .01 3 74 64
i 900 333.626 .01 3 74 68
i 900 333.638 .01 2 74 97
i 900 333.656 .01 2 74 93
i 900 333.667 .01 3 74 71
i 900 333.677 .01 2 74 89
i 900 333.695 .01 2 74 85
i 900 333.717 .01 2 74 82
i 900 333.729 .01 3 74 74
i 900 333.749 .01 2 74 79
i 900 333.758 .01 2 74 76
i 900 333.819 .01 2 74 73
i 900 333.877 .01 4 74 67
i 900 333.88  .01 2 74 70
i 900 333.887 .01 3 74 77
i 900 333.928 .01 3 74 80
i 900 333.979 .01 2 74 67
i 900 333.988 .01 3 74 83
i 900 334.023 .01 2 74 64
i 900 334.04  .01 2 74 61
i 900 334.05  .01 3 74 86
i 900 334.059 .01 2 74 58
i 900 334.08  .01 2 74 54
i 900 334.102 .01 2 74 50
i 900 334.121 .01 2 74 47
i 900 334.142 .01 2 74 44
i 900 334.167 .01 3 74 89
i 900 334.229 .01 3 74 92
i 900 334.284 .01 4 77 109
i 900 334.302 .01 2 74 48
i 900 334.325 .01 2 74 54
i 900 334.342 .01 2 74 59
i 900 334.349 .01 3 74 95
i 900 334.363 .01 2 74 64
i 900 334.381 .01 2 74 68
i 900 334.404 .01 2 74 73
i 900 334.422 .01 2 74 77
i 900 334.444 .01 2 74 81
i 900 334.483 .01 2 74 84
i 900 334.49  .01 3 74 98
i 900 334.542 .01 2 74 87
i 900 334.563 .01 2 74 90
i 900 334.565 .01 4 77 106
i 900 334.59  .01 3 74 101
i 900 334.602 .01 2 74 95
i 900 334.625 .01 2 74 98
i 900 334.643 .01 2 74 102
i 900 334.664 .01 2 74 105
i 900 334.671 .01 3 74 105
i 900 334.686 .01 2 74 108
i 900 334.711 .01 3 74 109
i 900 334.73  .01 3 74 112
i 900 334.751 .01 3 74 116
i 900 334.772 .01 3 74 121
i 900 334.792 .01 3 74 124
i 900 334.845 .01 2 74 103
i 900 334.86  .01 4 74 66
i 900 334.868 .01 2 74 100
i 900 334.872 .01 3 74 116
i 900 334.887 .01 2 74 96
i 900 334.892 .01 3 74 107
i 900 334.906 .01 2 74 92
i 900 334.912 .01 3 74 99
i 900 334.926 .01 2 74 88
i 900 334.932 .01 3 74 93
i 900 334.968 .01 2 74 85
i 900 335.051 .01 2 74 82
i 900 335.111 .01 3 74 90
i 900 335.13  .01 2 74 79
i 900 335.135 .01 3 74 87
i 900 335.153 .01 3 74 84
i 900 335.171 .01 2 74 76
i 900 335.173 .01 3 74 79
i 900 335.193 .01 3 74 75
i 900 335.211 .01 2 74 73
i 900 335.213 .01 3 74 71
i 900 335.233 .01 3 74 68
i 900 335.253 .01 2 74 69
i 900 335.253 .01 3 74 65
i 900 335.272 .01 2 74 66
i 900 335.274 .01 3 74 62
i 900 335.291 .01 2 74 63
i 900 335.295 .01 3 74 59
i 900 335.309 .01 2 74 59
i 900 335.331 .01 2 74 55
i 900 335.352 .01 2 74 52
i 900 335.37  .01 2 74 48
i 900 335.393 .01 2 74 45
i 900 335.432 .01 2 74 41
i 900 335.463 .01 4 74 64
i 900 335.533 .01 2 74 46
i 900 335.553 .01 2 74 53
i 900 335.574 .01 2 74 60
i 900 335.593 .01 2 74 67
i 900 335.61  .01 2 74 72
i 900 335.635 .01 2 74 76
i 900 335.654 .01 2 74 81
i 900 335.673 .01 2 74 84
i 900 335.693 .01 2 74 87
i 900 335.715 .01 2 74 90
i 900 335.753 .01 2 74 93
i 900 335.795 .01 2 74 96
i 900 335.813 .01 2 74 99
i 900 335.855 .01 2 74 105
i 900 335.894 .01 2 74 108
i 900 335.936 .01 3 74 60
i 900 335.996 .01 2 74 104
i 900 336.019 .01 2 74 99
i 900 336.037 .01 2 74 95
i 900 336.058 .01 2 74 91
i 900 336.079 .01 2 74 88
i 900 336.099 .01 2 74 85
i 900 336.118 .01 2 74 82
i 900 336.177 .01 3 74 63
i 900 336.178 .01 2 74 79
i 900 336.236 .01 3 74 66
i 900 336.279 .01 2 74 76
i 900 336.298 .01 3 74 70
i 900 336.337 .01 3 74 74
i 900 336.358 .01 3 74 77
i 900 336.377 .01 3 74 81
i 900 336.419 .01 2 74 72
i 900 336.461 .01 2 74 66
i 900 336.484 .01 2 74 63
i 900 336.502 .01 2 74 59
i 900 336.522 .01 2 74 56
i 900 336.564 .01 2 74 52
i 900 336.643 .01 2 74 58
i 900 336.662 .01 2 74 65
i 900 336.683 .01 2 74 76
i 900 336.705 .01 2 74 86
i 900 336.723 .01 2 74 93
i 900 336.745 .01 2 74 96
i 900 336.819 .01 3 74 84
i 900 336.878 .01 3 74 88
i 900 336.904 .01 2 74 90
i 900 336.922 .01 2 74 84
i 900 336.945 .01 2 74 76
i 900 336.965 .01 2 74 69
i 900 336.988 .01 2 74 63
i 900 337.005 .01 2 74 59
i 900 337.04  .01 3 74 92
i 900 337.047 .01 2 74 56
i 900 337.051 .01 4 74 65
i 900 337.059 .01 3 74 98
i 900 337.08  .01 3 74 106
i 900 337.101 .01 3 74 111
i 900 337.201 .01 3 74 108
i 900 337.207 .01 2 74 60
i 900 337.228 .01 2 74 67
i 900 337.241 .01 3 74 105
i 900 337.251 .01 2 74 75
i 900 337.268 .01 2 74 83
i 900 337.289 .01 2 74 88
i 900 337.303 .01 3 74 102
i 900 337.307 .01 2 74 91
i 900 337.341 .01 3 74 99
i 900 337.371 .01 4 74 68
i 900 337.382 .01 3 74 95
i 900 337.402 .01 3 74 91
i 900 337.422 .01 3 74 86
i 900 337.444 .01 3 74 81
i 900 337.462 .01 3 74 77
i 900 337.468 .01 2 74 87
i 900 337.489 .01 2 74 81
i 900 337.5   .01 3 74 73
i 900 337.508 .01 2 74 74
i 900 337.524 .01 3 74 70
i 900 337.53  .01 2 74 65
i 900 337.542 .01 3 74 65
i 900 337.551 .01 2 74 57
i 900 337.563 .01 3 74 60
i 900 337.571 .01 2 74 52
i 900 337.582 .01 3 74 56
i 900 337.592 .01 2 74 47
i 900 337.602 .01 3 74 53
i 900 337.624 .01 3 74 50
i 900 337.632 .01 2 74 44
i 900 337.643 .01 3 74 47
i 900 337.683 .01 3 74 43
i 900 337.794 .01 2 74 50
i 900 337.813 .01 2 74 58
i 900 337.832 .01 2 74 66
i 900 337.834 .01 4 74 82
i 900 337.853 .01 2 74 75
i 900 337.874 .01 2 74 83
i 900 337.874 .01 4 74 79
i 900 337.893 .01 2 74 88
i 900 337.893 .01 4 74 76
i 900 337.915 .01 2 74 91
i 900 338.054 .01 2 74 94
i 900 338.095 .01 2 74 97
i 900 338.136 .01 2 74 100
i 900 338.216 .01 2 74 96
i 900 338.238 .01 2 74 92
i 900 338.255 .01 2 74 87
i 900 338.275 .01 2 74 82
i 900 338.296 .01 2 74 77
i 900 338.318 .01 2 74 73
i 900 338.336 .01 2 74 69
i 900 338.357 .01 2 74 66
i 900 338.395 .01 4 74 78
i 900 338.399 .01 2 74 63
i 900 338.49  .01 3 74 45
i 900 338.567 .01 3 74 48
i 900 338.628 .01 3 74 52
i 900 338.655 .01 4 74 81
i 900 338.667 .01 3 74 56
i 900 338.709 .01 3 74 59
i 900 338.747 .01 3 74 64
i 900 338.761 .01 2 74 59
i 900 338.784 .01 2 74 55
i 900 338.787 .01 3 74 69
i 900 338.801 .01 2 74 50
i 900 338.821 .01 2 74 45
i 900 338.84  .01 2 74 42
i 900 338.864 .01 2 74 38
i 900 338.881 .01 2 74 35
i 900 338.897 .01 4 74 84
i 900 338.945 .01 2 74 32
i 900 339.002 .01 2 74 35
i 900 339.008 .01 3 74 73
i 900 339.023 .01 2 74 39
i 900 339.029 .01 4 83 54
i 900 339.042 .01 2 74 46
i 900 339.063 .01 2 74 53
i 900 339.07  .01 3 74 76
i 900 339.084 .01 2 74 57
i 900 339.099 .01 4 74 87
i 900 339.103 .01 2 74 60
i 900 339.125 .01 2 74 63
i 900 339.144 .01 2 74 66
i 900 339.165 .01 2 74 69
i 900 339.223 .01 2 74 72
i 900 339.232 .01 3 74 79
i 900 339.269 .01 3 74 83
i 900 339.291 .01 3 74 86
i 900 339.325 .01 2 74 68
i 900 339.346 .01 2 74 63
i 900 339.364 .01 2 74 56
i 900 339.385 .01 2 74 48
i 900 339.391 .01 3 74 89
i 900 339.405 .01 2 74 43
i 900 339.427 .01 2 74 40
i 900 339.451 .01 3 74 93
i 900 339.491 .01 3 74 98
i 900 339.5   .01 4 74 90
i 900 339.53  .01 3 74 102
i 900 339.587 .01 2 74 48
i 900 339.593 .01 3 74 99
i 900 339.609 .01 2 74 57
i 900 339.611 .01 3 74 94
i 900 339.628 .01 2 74 65
i 900 339.63  .01 3 74 89
i 900 339.649 .01 2 74 70
i 900 339.652 .01 3 74 83
i 900 339.669 .01 2 74 73
i 900 339.671 .01 3 74 80
i 900 339.77  .01 3 74 76
i 900 339.791 .01 3 74 73
i 900 339.812 .01 2 74 69
i 900 339.813 .01 3 74 70
i 900 339.83  .01 2 74 63
i 900 339.831 .01 3 74 65
i 900 339.849 .01 2 74 55
i 900 339.852 .01 3 74 59
i 900 339.87  .01 2 74 46
i 900 339.872 .01 3 74 54
i 900 339.891 .01 2 74 41
i 900 339.892 .01 3 74 49
i 900 339.911 .01 2 74 36
i 900 339.912 .01 3 74 46
i 900 339.942 .01 4 74 93
i 900 340.052 .01 2 74 39
i 900 340.07  .01 2 74 42
i 900 340.092 .01 2 74 49
i 900 340.111 .01 2 74 59
i 900 340.132 .01 2 74 70
i 900 340.154 .01 2 74 81
i 900 340.172 .01 2 74 87
i 900 340.212 .01 2 74 90
i 900 340.244 .01 4 74 96
i 900 340.393 .01 2 74 85
i 900 340.412 .01 2 74 82
i 900 340.433 .01 2 74 78
i 900 340.455 .01 2 74 74
i 900 340.472 .01 2 74 70
i 900 340.494 .01 2 74 66
i 900 340.514 .01 2 74 63
i 900 340.525 .01 4 74 99
i 900 340.535 .01 2 74 59
i 900 340.556 .01 2 74 56
i 900 340.595 .01 2 74 52
i 900 340.614 .01 2 74 49
i 900 340.654 .01 2 74 45
i 900 340.675 .01 3 74 48
i 900 340.695 .01 2 74 40
i 900 340.766 .01 4 74 102
i 900 340.775 .01 2 74 37
i 900 340.895 .01 3 74 52
i 900 340.916 .01 3 74 56
i 900 340.925 .01 4 74 105
i 900 340.936 .01 3 74 61
i 900 340.957 .01 3 74 66
i 900 340.976 .01 3 74 72
i 900 340.999 .01 3 74 77
i 900 341.017 .01 3 74 82
i 900 341.036 .01 3 74 86
i 900 341.097 .01 3 74 90
i 900 341.118 .01 2 74 42
i 900 341.137 .01 2 74 46
i 900 341.147 .01 4 74 108
i 900 341.158 .01 2 74 52
i 900 341.177 .01 2 74 58
i 900 341.196 .01 2 74 63
i 900 341.217 .01 2 74 67
i 900 341.257 .01 2 74 70
i 900 341.278 .01 3 74 93
i 900 341.317 .01 3 74 98
i 900 341.338 .01 2 74 73
i 900 341.338 .01 3 74 101
i 900 341.46  .01 2 74 69
i 900 341.48  .01 2 74 62
i 900 341.499 .01 2 74 55
i 900 341.52  .01 2 74 49
i 900 341.54  .01 2 74 44
i 900 341.559 .01 2 74 40
i 900 341.58  .01 2 74 36
i 900 341.599 .01 2 74 32
i 900 341.619 .01 3 74 104
i 900 341.62  .01 2 74 28
i 900 341.641 .01 2 74 24
i 900 341.66  .01 3 74 107
i 900 341.699 .01 3 74 110
i 900 341.739 .01 3 74 113
i 900 341.743 .01 2 74 28
i 900 341.76  .01 3 74 116
i 900 341.762 .01 2 74 35
i 900 341.781 .01 2 74 42
i 900 341.802 .01 2 74 49
i 900 341.819 .01 3 74 113
i 900 341.823 .01 2 74 56
i 900 341.84  .01 3 74 109
i 900 341.842 .01 2 74 63
i 900 341.86  .01 3 74 102
i 900 341.863 .01 2 74 69
i 900 341.88  .01 3 74 97
i 900 341.882 .01 2 74 72
i 900 341.889 .01 4 74 107
i 900 341.9   .01 3 74 94
i 900 341.98  .01 3 74 90
i 900 341.984 .01 2 74 69
i 900 342.005 .01 2 74 61
i 900 342.02  .01 3 74 86
i 900 342.025 .01 2 74 52
i 900 342.04  .01 3 74 83
i 900 342.044 .01 2 74 42
i 900 342.061 .01 3 74 80
i 900 342.065 .01 2 74 35
i 900 342.081 .01 3 74 76
i 900 342.086 .01 2 74 30
i 900 342.101 .01 3 74 73
i 900 342.107 .01 2 74 26
i 900 342.121 .01 3 74 70
i 900 342.127 .01 2 74 22
i 900 342.131 .01 4 74 104
i 900 342.141 .01 3 74 67
i 900 342.147 .01 2 74 19
i 900 342.181 .01 3 74 64
i 900 342.187 .01 2 74 16
i 900 342.221 .01 3 74 61
i 900 342.243 .01 3 74 58
i 900 342.247 .01 2 74 13
i 900 342.264 .01 3 74 54
i 900 342.281 .01 3 74 50
i 900 342.289 .01 2 74 10
i 900 342.302 .01 3 74 47
i 900 342.326 .01 2 74 6
i 900 342.345 .01 3 74 44
i 900 342.368 .01 2 74 3
i 900 342.428 .01 2 74 0
i 900 342.488 .01 2 74 3
i 900 342.51  .01 2 74 9
i 900 342.53  .01 2 74 18
i 900 342.551 .01 2 74 26
i 900 342.57  .01 2 74 34
i 900 342.592 .01 2 74 42
i 900 342.61  .01 2 74 49
i 900 342.631 .01 2 74 57
i 900 342.65  .01 2 74 64
i 900 342.65  .01 4 74 101
i 900 342.672 .01 2 74 72
i 900 342.69  .01 2 74 76
i 900 342.711 .01 2 74 81
i 900 342.751 .01 2 74 86
i 900 342.772 .01 2 74 89
i 900 342.791 .01 2 74 92
i 900 342.813 .01 2 74 96
i 900 342.831 .01 2 74 100
i 900 342.853 .01 2 74 103
i 900 342.951 .01 4 74 98
i 900 342.993 .01 2 74 100
i 900 343.006 .01 3 74 46
i 900 343.013 .01 2 74 93
i 900 343.035 .01 2 74 86
i 900 343.045 .01 3 74 50
i 900 343.057 .01 2 74 79
i 900 343.075 .01 2 74 74
i 900 343.088 .01 3 74 54
i 900 343.093 .01 2 74 70
i 900 343.113 .01 2 74 67
i 900 343.133 .01 2 74 63
i 900 343.154 .01 2 74 59
i 900 343.175 .01 2 74 55
i 900 343.194 .01 2 74 52
i 900 343.205 .01 3 74 58
i 900 343.245 .01 3 74 62
i 900 343.295 .01 2 74 49
i 900 343.306 .01 3 74 66
i 900 343.346 .01 3 74 70
i 900 343.355 .01 2 74 46
i 900 343.386 .01 3 74 73
i 900 343.395 .01 2 74 41
i 900 343.415 .01 2 74 37
i 900 343.436 .01 2 74 34
i 900 343.448 .01 3 74 76
i 900 343.466 .01 3 74 79
i 900 343.478 .01 2 74 30
i 900 343.507 .01 3 74 82
i 900 343.627 .01 3 74 85
i 900 343.658 .01 4 74 95
i 900 343.677 .01 2 74 33
i 900 343.687 .01 3 74 89
i 900 343.698 .01 2 74 37
i 900 343.709 .01 3 74 92
i 900 343.719 .01 2 74 41
i 900 343.727 .01 3 74 95
i 900 343.741 .01 2 74 45
i 900 343.76  .01 2 74 49
i 900 343.779 .01 2 74 53
i 900 343.787 .01 3 74 98
i 900 343.8   .01 2 74 56
i 900 343.802 .01 4 77 96
i 900 343.819 .01 2 74 59
i 900 343.859 .01 2 74 62
i 900 343.961 .01 2 74 65
i 900 343.98  .01 2 74 68
i 900 344.001 .01 2 74 71
i 900 344.008 .01 3 74 101
i 900 344.044 .01 2 74 74
i 900 344.05  .01 3 74 105
i 900 344.084 .01 4 77 93
i 900 344.088 .01 3 74 108
i 900 344.128 .01 3 74 113
i 900 344.149 .01 3 74 118
i 900 344.164 .01 2 74 70
i 900 344.169 .01 3 74 123
i 900 344.183 .01 2 74 67
i 900 344.199 .01 4 74 92
i 900 344.205 .01 2 74 63
i 900 344.222 .01 2 74 59
i 900 344.244 .01 2 74 54
i 900 344.262 .01 2 74 48
i 900 344.27  .01 3 74 116
i 900 344.284 .01 2 74 43
i 900 344.284 .01 4 77 90
i 900 344.29  .01 3 74 108
i 900 344.306 .01 2 74 37
i 900 344.311 .01 3 74 100
i 900 344.325 .01 2 74 33
i 900 344.329 .01 3 74 94
i 900 344.346 .01 2 74 30
i 900 344.351 .01 3 74 91
i 900 344.391 .01 3 74 87
i 900 344.409 .01 3 74 83
i 900 344.429 .01 3 74 78
i 900 344.445 .01 4 77 87
i 900 344.45  .01 3 74 71
i 900 344.471 .01 3 74 64
i 900 344.493 .01 3 74 58
i 900 344.51  .01 3 74 52
i 900 344.531 .01 3 74 46
i 900 344.55  .01 3 74 42
i 900 344.569 .01 2 74 35
i 900 344.59  .01 2 74 41
i 900 344.609 .01 2 74 48
i 900 344.631 .01 2 74 55
i 900 344.641 .01 4 74 89
i 900 344.649 .01 2 74 61
i 900 344.669 .01 2 74 67
i 900 344.689 .01 2 74 73
i 900 344.692 .01 3 74 45
i 900 344.71  .01 2 74 79
i 900 344.73  .01 2 74 82
i 900 344.732 .01 3 74 50
i 900 344.751 .01 3 74 53
i 900 344.772 .01 3 74 56
i 900 344.811 .01 2 74 86
i 900 344.811 .01 3 74 59
i 900 344.834 .01 2 74 89
i 900 344.851 .01 3 74 62
i 900 344.872 .01 2 74 93
i 900 344.928 .01 4 77 88
i 900 344.988 .01 4 77 91
i 900 344.993 .01 2 74 86
i 900 345.012 .01 2 74 81
i 900 345.034 .01 2 74 75
i 900 345.052 .01 2 74 69
i 900 345.065 .01 4 77 94
i 900 345.073 .01 2 74 63
i 900 345.093 .01 2 74 57
i 900 345.114 .01 2 74 51
i 900 345.128 .01 4 77 97
i 900 345.132 .01 2 74 46
i 900 345.154 .01 2 74 43
i 900 345.173 .01 2 74 39
i 900 345.188 .01 4 77 100
i 900 345.193 .01 3 74 65
i 900 345.194 .01 2 74 36
i 900 345.215 .01 2 74 33
i 900 345.234 .01 2 74 30
i 900 345.253 .01 3 74 69
i 900 345.263 .01 4 74 88
i 900 345.268 .01 4 77 103
i 900 345.274 .01 2 74 27
i 900 345.291 .01 3 74 73
i 900 345.334 .01 3 74 76
i 900 345.394 .01 3 74 79
i 900 345.395 .01 2 74 31
i 900 345.436 .01 2 74 36
i 900 345.455 .01 2 74 40
i 900 345.495 .01 2 74 43
i 900 345.536 .01 3 74 82
i 900 345.585 .01 4 74 85
i 900 345.598 .01 2 74 46
i 900 345.615 .01 3 74 85
i 900 345.655 .01 2 74 50
i 900 345.676 .01 3 74 88
i 900 345.677 .01 2 74 54
i 900 345.698 .01 2 74 60
i 900 345.715 .01 3 74 91
i 900 345.717 .01 2 74 67
i 900 345.739 .01 2 74 76
i 900 345.757 .01 2 74 81
i 900 345.797 .01 2 74 84
i 900 345.897 .01 3 74 94
i 900 345.946 .01 4 74 82
i 900 345.956 .01 2 74 81
i 900 345.978 .01 2 74 75
i 900 345.999 .01 2 74 68
i 900 346.017 .01 3 74 97
i 900 346.018 .01 2 74 61
i 900 346.039 .01 2 74 56
i 900 346.08  .01 2 74 53
i 900 346.2   .01 2 74 56
i 900 346.221 .01 2 74 62
i 900 346.24  .01 2 74 67
i 900 346.262 .01 2 74 73
i 900 346.277 .01 3 74 100
i 900 346.28  .01 2 74 79
i 900 346.302 .01 2 74 83
i 900 346.32  .01 2 74 87
i 900 346.338 .01 3 74 104
i 900 346.358 .01 3 74 107
i 900 346.361 .01 2 74 90
i 900 346.378 .01 3 74 110
i 900 346.398 .01 3 74 113
i 900 346.459 .01 3 74 116
i 900 346.508 .01 4 74 83
i 900 346.519 .01 3 74 113
i 900 346.625 .01 2 74 93
i 900 346.639 .01 3 74 110
i 900 346.649 .01 4 74 86
i 900 346.659 .01 3 74 107
i 900 346.679 .01 3 74 101
i 900 346.699 .01 3 74 95
i 900 346.705 .01 2 74 96
i 900 346.722 .01 3 74 85
i 900 346.739 .01 3 74 67
i 900 346.76  .01 3 74 52
i 900 346.778 .01 3 74 44
i 900 346.8   .01 3 74 40
i 900 346.809 .01 4 74 89
i 900 346.825 .01 2 74 90
i 900 346.847 .01 2 74 86
i 900 346.866 .01 2 74 80
i 900 346.887 .01 2 74 72
i 900 346.908 .01 2 74 65
i 900 346.928 .01 2 74 59
i 900 346.949 .01 2 74 56
i 900 347.184 .01 2 83 47
i 900 347.528 .01 2 74 52
i 900 347.569 .01 2 74 56
i 900 347.587 .01 2 74 59
i 900 347.621 .01 2 83 48
i 900 347.628 .01 2 74 62
i 900 347.809 .01 2 74 65
i 900 347.899 .01 4 74 79
i 900 347.957 .01 3 74 41
i 900 347.978 .01 3 74 45
i 900 347.997 .01 3 74 51
i 900 348.018 .01 3 74 56
i 900 348.041 .01 3 74 60
i 900 348.092 .01 2 74 68
i 900 348.118 .01 3 74 63
i 900 348.158 .01 3 74 66
i 900 348.204 .01 2 83 50
i 900 348.239 .01 3 74 69
i 900 348.279 .01 3 74 72
i 900 348.301 .01 4 74 77
i 900 348.338 .01 3 74 75
i 900 348.399 .01 3 74 78
i 900 348.416 .01 2 74 71
i 900 348.54  .01 3 74 81
i 900 348.599 .01 3 74 84
i 900 348.615 .01 2 74 74
i 900 348.641 .01 3 74 87
i 900 348.641 .01 4 83 55
i 900 348.679 .01 3 74 90
i 900 348.719 .01 3 74 95
i 900 348.761 .01 3 74 100
i 900 348.781 .01 3 74 104
i 900 348.786 .01 2 83 52
i 900 348.801 .01 3 74 108
i 900 348.82  .01 3 74 112
i 900 348.84  .01 3 74 116
i 900 348.881 .01 3 74 119
i 900 348.917 .01 2 74 77
i 900 348.944 .01 4 74 75
i 900 348.962 .01 3 74 113
i 900 348.979 .01 3 74 103
i 900 349.005 .01 3 74 94
i 900 349.022 .01 3 74 88
i 900 349.041 .01 3 74 85
i 900 349.057 .01 2 74 80
i 900 349.102 .01 3 74 81
i 900 349.141 .01 3 74 77
i 900 349.182 .01 3 74 72
i 900 349.203 .01 3 74 69
i 900 349.224 .01 3 74 66
i 900 349.243 .01 3 74 63
i 900 349.263 .01 3 74 60
i 900 349.269 .01 4 77 102
i 900 349.304 .01 3 74 57
i 900 349.309 .01 4 77 105
i 900 349.32  .01 2 74 84
i 900 349.364 .01 3 74 54
i 900 349.369 .01 2 83 54
i 900 349.381 .01 2 74 87
i 900 349.404 .01 3 74 50
i 900 349.544 .01 2 74 90
i 900 349.602 .01 2 74 93
i 900 349.607 .01 4 74 74
i 900 349.632 .01 4 77 108
i 900 349.681 .01 2 74 96
i 900 349.743 .01 2 74 99
i 900 349.823 .01 2 74 102
i 900 349.923 .01 2 74 105
i 900 349.926 .01 3 74 51
i 900 349.945 .01 3 74 54
i 900 349.966 .01 3 74 57
i 900 349.985 .01 3 74 61
i 900 350.005 .01 2 74 108
i 900 350.012 .01 4 77 111
i 900 350.024 .01 3 74 64
i 900 350.086 .01 3 74 69
i 900 350.097 .01 2 83 56
i 900 350.126 .01 3 74 73
i 900 350.166 .01 3 74 76
i 900 350.206 .01 3 74 79
i 900 350.245 .01 3 74 82
i 900 350.308 .01 3 74 85
i 900 350.347 .01 3 74 88
i 900 350.349 .01 4 74 72
i 900 350.387 .01 3 74 91
i 900 350.409 .01 2 74 107
i 900 350.446 .01 3 74 94
i 900 350.449 .01 2 74 103
i 900 350.472 .01 2 74 100
i 900 350.488 .01 3 74 97
i 900 350.511 .01 2 74 97
i 900 350.548 .01 3 74 100
i 900 350.63  .01 3 74 103
i 900 350.671 .01 2 74 94
i 900 350.679 .01 2 83 58
i 900 350.709 .01 3 74 106
i 900 350.716 .01 2 74 91
i 900 350.753 .01 2 74 88
i 900 350.769 .01 3 74 109
i 900 350.797 .01 2 74 85
i 900 350.869 .01 3 74 112
i 900 350.909 .01 3 74 115
i 900 350.95  .01 3 74 118
i 900 350.954 .01 2 74 82
i 900 350.99  .01 3 74 121
i 900 351.039 .01 2 74 78
i 900 351.069 .01 3 74 124
i 900 351.078 .01 2 74 75
i 900 351.11  .01 3 74 127
i 900 351.153 .01 4 74 70
i 900 351.181 .01 2 74 72
i 900 351.239 .01 2 74 69
i 900 351.262 .01 2 83 60
i 900 351.28  .01 2 74 66
i 900 351.32  .01 2 74 63
i 900 351.331 .01 3 74 121
i 900 351.341 .01 2 74 60
i 900 351.351 .01 3 74 115
i 900 351.371 .01 3 74 110
i 900 351.38  .01 2 74 57
i 900 351.392 .01 3 74 107
i 900 351.411 .01 3 74 104
i 900 351.432 .01 3 74 101
i 900 351.44  .01 2 74 54
i 900 351.453 .01 3 74 98
i 900 351.471 .01 3 74 95
i 900 351.513 .01 3 74 91
i 900 351.542 .01 2 74 51
i 900 351.553 .01 3 74 88
i 900 351.592 .01 3 74 84
i 900 351.602 .01 2 74 48
i 900 351.662 .01 2 74 45
i 900 351.755 .01 4 74 69
i 900 351.844 .01 2 74 51
i 900 351.844 .01 2 83 62
i 900 351.864 .01 2 74 56
i 900 351.883 .01 2 74 60
i 900 351.904 .01 2 74 64
i 900 351.921 .01 2 74 67
i 900 351.948 .01 2 74 70
i 900 351.965 .01 2 74 73
i 900 352.003 .01 2 74 77
i 900 352.024 .01 2 74 80
i 900 352.064 .01 2 74 85
i 900 352.085 .01 2 74 88
i 900 352.125 .01 2 74 93
i 900 352.165 .01 2 74 97
i 900 352.226 .01 2 74 101
i 900 352.256 .01 3 74 85
i 900 352.427 .01 2 83 64
i 900 352.434 .01 3 74 88
i 900 352.474 .01 3 74 92
i 900 352.508 .01 2 74 98
i 900 352.516 .01 3 74 96
i 900 352.518 .01 4 74 67
i 900 352.616 .01 3 74 99
i 900 352.63  .01 2 74 95
i 900 352.677 .01 3 74 102
i 900 352.732 .01 2 74 92
i 900 352.736 .01 3 74 105
i 900 352.775 .01 3 74 108
i 900 352.792 .01 2 74 89
i 900 352.854 .01 2 74 86
i 900 352.864 .01 2 83 65
i 900 352.877 .01 3 74 111
i 900 352.925 .01 4 77 109
i 900 352.939 .01 3 74 114
i 900 352.957 .01 2 74 83
i 900 352.997 .01 3 74 117
i 900 353.013 .01 2 74 80
i 900 353.056 .01 2 74 77
i 900 353.078 .01 3 74 120
i 900 353.094 .01 2 74 73
i 900 353.136 .01 2 74 70
i 900 353.178 .01 2 74 66
i 900 353.206 .01 4 77 106
i 900 353.216 .01 2 74 63
i 900 353.239 .01 3 74 123
i 900 353.26  .01 2 74 60
i 900 353.28  .01 3 74 126
i 900 353.318 .01 2 74 56
i 900 353.378 .01 2 74 52
i 900 353.399 .01 2 74 49
i 900 353.446 .01 2 83 67
i 900 353.477 .01 2 74 46
i 900 353.501 .01 4 74 66
i 900 353.58  .01 3 74 121
i 900 353.62  .01 2 74 51
i 900 353.641 .01 2 74 54
i 900 353.681 .01 2 74 59
i 900 353.7   .01 3 74 118
i 900 353.721 .01 2 74 62
i 900 353.721 .01 3 74 115
i 900 353.743 .01 3 74 110
i 900 353.78  .01 3 74 105
i 900 353.802 .01 2 74 65
i 900 353.904 .01 2 74 69
i 900 353.945 .01 2 74 72
i 900 353.984 .01 2 74 76
i 900 354.022 .01 3 74 108
i 900 354.023 .01 2 74 80
i 900 354.029 .01 2 83 69
i 900 354.041 .01 3 74 113
i 900 354.062 .01 3 74 118
i 900 354.065 .01 2 74 83
i 900 354.102 .01 3 74 121
i 900 354.104 .01 4 74 64
i 900 354.105 .01 2 74 86
i 900 354.145 .01 2 74 89
i 900 354.186 .01 2 74 92
i 900 354.226 .01 2 74 95
i 900 354.286 .01 2 74 99
i 900 354.346 .01 2 74 102
i 900 354.346 .01 3 74 117
i 900 354.383 .01 3 74 112
i 900 354.386 .01 2 74 105
i 900 354.402 .01 3 74 109
i 900 354.422 .01 3 74 106
i 900 354.448 .01 2 74 109
i 900 354.463 .01 3 74 101
i 900 354.503 .01 3 74 98
i 900 354.544 .01 3 74 95
i 900 354.585 .01 3 74 92
i 900 354.611 .01 2 83 71
i 900 354.709 .01 2 74 105
i 900 354.729 .01 2 74 102
i 900 354.749 .01 2 74 99
i 900 354.769 .01 2 74 96
i 900 354.809 .01 2 74 92
i 900 354.945 .01 3 74 97
i 900 354.95  .01 2 74 89
i 900 354.966 .01 3 74 102
i 900 354.985 .01 3 74 106
i 900 355.007 .01 3 74 110
i 900 355.025 .01 3 74 114
i 900 355.046 .01 3 74 118
i 900 355.05  .01 2 74 86
i 900 355.065 .01 3 74 121
i 900 355.093 .01 2 74 83
i 900 355.107 .01 3 74 125
i 900 355.13  .01 2 74 80
i 900 355.171 .01 2 74 76
i 900 355.194 .01 2 83 73
i 900 355.211 .01 2 74 73
i 900 355.27  .01 2 74 69
i 900 355.312 .01 2 74 66
i 900 355.449 .01 3 74 115
i 900 355.467 .01 3 74 105
i 900 355.488 .01 3 74 95
i 900 355.507 .01 3 74 88
i 900 355.53  .01 3 74 80
i 900 355.547 .01 3 74 71
i 900 355.553 .01 2 74 69
i 900 355.568 .01 3 74 66
i 900 355.587 .01 3 74 63
i 900 355.594 .01 2 74 73
i 900 355.631 .01 2 83 74
i 900 355.635 .01 2 74 76
i 900 355.654 .01 2 74 79
i 900 355.692 .01 4 74 65
i 900 355.715 .01 2 74 82
i 900 355.749 .01 3 74 66
i 900 355.769 .01 3 74 71
i 900 355.774 .01 2 74 86
i 900 355.789 .01 3 74 76
i 900 355.809 .01 3 74 81
i 900 355.814 .01 2 74 89
i 900 355.829 .01 3 74 88
i 900 355.848 .01 3 74 95
i 900 355.87  .01 3 74 101
i 900 355.874 .01 2 74 92
i 900 355.889 .01 3 74 107
i 900 355.916 .01 2 74 95
i 900 355.929 .01 3 74 111
i 900 355.972 .01 3 74 117
i 900 355.977 .01 2 74 98
i 900 355.99  .01 3 74 121
i 900 356.01  .01 3 74 124
i 900 356.012 .01 4 74 68
i 900 356.03  .01 3 74 127
i 900 356.158 .01 2 74 95
i 900 356.199 .01 2 74 92
i 900 356.219 .01 2 74 89
i 900 356.252 .01 3 74 119
i 900 356.261 .01 2 74 86
i 900 356.274 .01 3 74 109
i 900 356.28  .01 2 74 83
i 900 356.291 .01 3 74 101
i 900 356.312 .01 3 74 95
i 900 356.32  .01 2 74 79
i 900 356.329 .01 3 74 92
i 900 356.341 .01 2 74 76
i 900 356.383 .01 2 74 73
i 900 356.442 .01 2 74 70
i 900 356.541 .01 2 74 74
i 900 356.561 .01 2 74 79
i 900 356.581 .01 2 74 83
i 900 356.603 .01 2 74 87
i 900 356.621 .01 2 74 90
i 900 356.662 .01 2 74 94
i 900 356.703 .01 2 74 99
i 900 356.741 .01 2 74 102
i 900 356.762 .01 2 74 105
i 900 356.802 .01 2 74 109
i 900 356.864 .01 2 74 112
i 900 356.965 .01 2 74 109
i 900 356.984 .01 2 74 104
i 900 357.005 .01 2 74 98
i 900 357.025 .01 2 74 92
i 900 357.045 .01 2 74 88
i 900 357.068 .01 2 74 83
i 900 357.085 .01 2 74 79
i 900 357.104 .01 2 74 75
i 900 357.126 .01 2 74 72
i 900 357.219 .01 4 74 79
i 900 357.296 .01 3 74 95
i 900 357.317 .01 3 74 99
i 900 357.336 .01 3 74 105
i 900 357.354 .01 3 74 114
i 900 357.377 .01 3 74 122
i 900 357.395 .01 3 74 125
i 900 357.446 .01 2 74 79
i 900 357.467 .01 2 74 84
i 900 357.486 .01 2 74 88
i 900 357.506 .01 2 74 91
i 900 357.546 .01 2 74 95
i 900 357.575 .01 3 74 121
i 900 357.594 .01 3 74 116
i 900 357.615 .01 3 74 109
i 900 357.621 .01 4 74 77
i 900 357.637 .01 3 74 105
i 900 357.696 .01 3 74 113
i 900 357.717 .01 3 74 125
i 900 357.728 .01 2 74 98
i 900 357.77  .01 2 74 101
i 900 357.811 .01 2 74 104
i 900 357.938 .01 3 74 120
i 900 357.957 .01 3 74 113
i 900 357.978 .01 3 74 104
i 900 357.991 .01 2 74 101
i 900 357.997 .01 3 74 98
i 900 358.012 .01 2 74 98
i 900 358.018 .01 3 74 95
i 900 358.029 .01 2 74 95
i 900 358.071 .01 2 74 90
i 900 358.079 .01 3 74 92
i 900 358.111 .01 2 74 86
i 900 358.118 .01 3 74 89
i 900 358.152 .01 2 74 83
i 900 358.193 .01 2 74 80
i 900 358.218 .01 3 74 103
i 900 358.239 .01 3 74 115
i 900 358.253 .01 2 74 76
i 900 358.258 .01 3 74 119
i 900 358.264 .01 4 74 75
i 900 358.294 .01 2 74 71
i 900 358.3   .01 3 74 111
i 900 358.306 .01 4 83 56
i 900 358.319 .01 3 74 101
i 900 358.334 .01 2 74 67
i 900 358.338 .01 3 74 91
i 900 358.36  .01 3 74 86
i 900 358.394 .01 2 74 64
i 900 358.399 .01 3 74 90
i 900 358.42  .01 3 74 103
i 900 358.439 .01 3 74 112
i 900 358.46  .01 3 74 118
i 900 358.502 .01 3 74 121
i 900 358.514 .01 2 74 60
i 900 358.541 .01 3 74 126
i 900 358.578 .01 2 74 56
i 900 358.59  .01 4 77 102
i 900 358.596 .01 2 74 53
i 900 358.618 .01 2 74 50
i 900 358.621 .01 3 74 111
i 900 358.63  .01 4 77 105
i 900 358.639 .01 3 74 95
i 900 358.656 .01 2 74 46
i 900 358.661 .01 3 74 83
i 900 358.723 .01 3 74 88
i 900 358.741 .01 3 74 95
i 900 358.743 .01 4 83 54
i 900 358.761 .01 3 74 98
i 900 358.798 .01 2 74 52
i 900 358.819 .01 2 74 59
i 900 358.84  .01 2 74 66
i 900 358.86  .01 2 74 72
i 900 358.877 .01 2 74 77
i 900 358.903 .01 2 74 82
i 900 358.92  .01 2 74 85
i 900 358.927 .01 4 74 74
i 900 358.94  .01 2 74 88
i 900 358.953 .01 4 77 108
i 900 358.96  .01 2 74 91
i 900 359     .01 2 74 95
i 900 359.042 .01 2 74 99
i 900 359.08  .01 2 74 104
i 900 359.121 .01 2 74 108
i 900 359.161 .01 2 74 112
i 900 359.262 .01 2 74 109
i 900 359.281 .01 2 74 106
i 900 359.302 .01 2 74 102
i 900 359.323 .01 2 74 99
i 900 359.325 .01 4 83 51
i 900 359.332 .01 4 77 111
i 900 359.344 .01 2 74 96
i 900 359.361 .01 2 74 93
i 900 359.382 .01 2 74 90
i 900 359.4   .01 2 74 87
i 900 359.442 .01 2 74 83
i 900 359.502 .01 2 74 80
i 900 359.662 .01 2 74 77
i 900 359.67  .01 4 74 72
i 900 359.701 .01 2 74 74
i 900 359.755 .01 2 74 70
i 900 359.762 .01 4 83 48
i 900 359.764 .01 2 74 67
i 900 359.784 .01 2 74 63
i 900 359.803 .01 2 74 60
i 900 359.841 .01 2 74 56
i 900 359.863 .01 2 74 53
i 900 359.903 .01 2 74 49
i 900 359.963 .01 3 74 101
i 900 359.988 .01 3 74 110
i 900 360.006 .01 2 74 52
i 900 360.006 .01 3 74 124
i 900 360.025 .01 2 74 56
i 900 360.027 .01 3 74 127
i 900 360.044 .01 2 74 63
i 900 360.067 .01 2 74 69
i 900 360.085 .01 2 74 74
i 900 360.105 .01 2 74 78
i 900 360.126 .01 3 74 121
i 900 360.145 .01 2 74 81
i 900 360.147 .01 3 74 118
i 900 360.187 .01 3 74 121
i 900 360.199 .01 4 83 46
i 900 360.207 .01 3 74 127
i 900 360.287 .01 2 74 84
i 900 360.308 .01 2 74 87
i 900 360.328 .01 3 74 119
i 900 360.329 .01 2 74 91
i 900 360.348 .01 3 74 108
i 900 360.349 .01 2 74 95
i 900 360.366 .01 3 74 98
i 900 360.37  .01 2 74 98
i 900 360.388 .01 3 74 95
i 900 360.41  .01 2 74 101
i 900 360.469 .01 2 74 105
i 900 360.473 .01 4 74 70
i 900 360.529 .01 3 74 100
i 900 360.547 .01 3 74 108
i 900 360.567 .01 3 74 113
i 900 360.592 .01 2 74 99
i 900 360.609 .01 3 74 109
i 900 360.611 .01 2 74 93
i 900 360.628 .01 3 74 99
i 900 360.631 .01 2 74 88
i 900 360.649 .01 3 74 86
i 900 360.652 .01 2 74 83
i 900 360.669 .01 3 74 77
i 900 360.672 .01 2 74 80
i 900 360.692 .01 2 74 76
i 900 360.707 .01 3 74 81
i 900 360.73  .01 3 74 94
i 900 360.732 .01 2 74 73
i 900 360.749 .01 3 74 105
i 900 360.769 .01 3 74 112
i 900 360.781 .01 4 83 43
i 900 360.787 .01 3 74 116
i 900 360.829 .01 3 74 120
i 900 360.849 .01 3 74 124
i 900 360.871 .01 3 74 127
i 900 360.894 .01 2 74 69
i 900 360.915 .01 2 74 64
i 900 360.936 .01 2 74 59
i 900 360.951 .01 3 74 122
i 900 360.959 .01 2 74 56
i 900 360.995 .01 2 74 52
i 900 361.036 .01 2 74 48
i 900 361.051 .01 3 74 125
i 900 361.075 .01 4 74 69
i 900 361.136 .01 2 74 54
i 900 361.158 .01 2 74 60
i 900 361.172 .01 3 74 122
i 900 361.176 .01 2 74 69
i 900 361.198 .01 2 74 79
i 900 361.218 .01 2 74 86
i 900 361.218 .01 4 83 40
i 900 361.236 .01 2 74 91
i 900 361.26  .01 2 74 95
i 900 361.278 .01 2 74 98
i 900 361.297 .01 2 74 102
i 900 361.318 .01 2 74 105
i 900 361.358 .01 2 74 109
i 900 361.378 .01 2 74 112
i 900 361.397 .01 2 74 115
i 900 361.438 .01 2 74 120
i 900 361.62  .01 2 74 117
i 900 361.642 .01 2 74 111
i 900 361.655 .01 4 83 38
i 900 361.662 .01 2 74 106
i 900 361.683 .01 2 74 101
i 900 361.703 .01 2 74 95
i 900 361.724 .01 2 74 90
i 900 361.743 .01 2 74 86
i 900 361.763 .01 2 74 83
i 900 361.803 .01 2 74 80
i 900 361.838 .01 4 74 67
i 900 362.067 .01 2 74 77
i 900 362.086 .01 2 74 74
i 900 362.105 .01 2 74 69
i 900 362.127 .01 2 74 63
i 900 362.145 .01 2 74 56
i 900 362.166 .01 2 74 52
i 900 362.187 .01 2 74 49
i 900 362.226 .01 2 74 46
i 900 362.238 .01 4 83 35
i 900 362.245 .01 4 77 109
i 900 362.326 .01 2 74 52
i 900 362.347 .01 2 74 56
i 900 362.355 .01 3 74 127
i 900 362.368 .01 2 74 62
i 900 362.388 .01 2 74 67
i 900 362.408 .01 2 74 72
i 900 362.428 .01 2 74 76
i 900 362.448 .01 2 74 80
i 900 362.467 .01 2 74 83
i 900 362.497 .01 3 74 121
i 900 362.517 .01 3 74 109
i 900 362.527 .01 4 77 106
i 900 362.536 .01 3 74 98
i 900 362.55  .01 2 74 86
i 900 362.556 .01 3 74 93
i 900 362.588 .01 2 74 89
i 900 362.608 .01 2 74 92
i 900 362.616 .01 3 74 98
i 900 362.627 .01 2 74 96
i 900 362.633 .01 3 74 101
i 900 362.649 .01 2 74 100
i 900 362.669 .01 2 74 103
i 900 362.675 .01 4 83 32
i 900 362.677 .01 3 74 108
i 900 362.696 .01 3 74 115
i 900 362.711 .01 2 74 106
i 900 362.717 .01 3 74 123
i 900 362.778 .01 3 74 111
i 900 362.797 .01 3 74 101
i 900 362.818 .01 3 74 93
i 900 362.821 .01 4 74 66
i 900 362.837 .01 3 74 90
i 900 362.871 .01 2 74 103
i 900 362.891 .01 2 74 99
i 900 362.898 .01 3 74 95
i 900 362.912 .01 2 74 94
i 900 362.917 .01 3 74 102
i 900 362.933 .01 2 74 89
i 900 362.936 .01 3 74 111
i 900 362.955 .01 2 74 84
i 900 362.957 .01 3 74 115
i 900 362.974 .01 2 74 78
i 900 362.978 .01 3 74 112
i 900 362.994 .01 2 74 73
i 900 362.997 .01 3 74 98
i 900 363.013 .01 2 74 69
i 900 363.018 .01 3 74 78
i 900 363.034 .01 2 74 66
i 900 363.037 .01 3 74 64
i 900 363.058 .01 3 74 60
i 900 363.099 .01 3 74 69
i 900 363.111 .01 4 83 30
i 900 363.119 .01 3 74 80
i 900 363.138 .01 3 74 88
i 900 363.154 .01 2 74 63
i 900 363.156 .01 3 74 91
i 900 363.194 .01 2 74 59
i 900 363.199 .01 3 74 94
i 900 363.216 .01 2 74 56
i 900 363.219 .01 3 74 100
i 900 363.236 .01 2 74 53
i 900 363.24  .01 3 74 109
i 900 363.257 .01 2 74 49
i 900 363.258 .01 3 74 112
i 900 363.28  .01 2 74 45
i 900 363.317 .01 2 74 41
i 900 363.425 .01 4 74 64
i 900 363.438 .01 2 74 45
i 900 363.459 .01 2 74 53
i 900 363.479 .01 2 74 63
i 900 363.48  .01 3 74 109
i 900 363.501 .01 2 74 71
i 900 363.52  .01 2 74 78
i 900 363.539 .01 2 74 85
i 900 363.548 .01 4 83 27
i 900 363.559 .01 2 74 90
i 900 363.58  .01 2 74 94
i 900 363.601 .01 2 74 97
i 900 363.619 .01 2 74 100
i 900 363.637 .01 2 74 103
i 900 363.681 .01 2 74 108
i 900 363.719 .01 2 74 113
i 900 363.76  .01 2 74 117
i 900 363.781 .01 2 74 120
i 900 363.821 .01 2 74 124
i 900 363.942 .01 2 74 121
i 900 363.962 .01 2 74 118
i 900 363.982 .01 2 74 113
i 900 363.985 .01 4 83 25
i 900 364.002 .01 2 74 108
i 900 364.022 .01 2 74 103
i 900 364.042 .01 2 74 100
i 900 364.061 .01 2 74 97
i 900 364.105 .01 2 74 93
i 900 364.142 .01 2 74 90
i 900 364.223 .01 2 74 87
i 900 364.404 .01 2 74 84
i 900 364.423 .01 3 74 115
i 900 364.444 .01 3 74 121
i 900 364.445 .01 2 74 79
i 900 364.463 .01 3 74 124
i 900 364.465 .01 2 74 73
i 900 364.488 .01 2 74 68
i 900 364.505 .01 2 74 64
i 900 364.564 .01 3 74 119
i 900 364.565 .01 2 74 61
i 900 364.568 .01 4 83 22
i 900 364.585 .01 3 74 115
i 900 364.604 .01 3 74 112
i 900 364.625 .01 3 74 109
i 900 364.686 .01 2 74 67
i 900 364.706 .01 2 74 70
i 900 364.724 .01 3 74 115
i 900 364.726 .01 2 74 73
i 900 364.767 .01 2 74 79
i 900 364.786 .01 2 74 82
i 900 364.807 .01 3 74 107
i 900 364.825 .01 3 74 99
i 900 364.826 .01 2 74 87
i 900 364.846 .01 2 74 90
i 900 364.846 .01 3 74 93
i 900 364.866 .01 3 74 90
i 900 364.886 .01 2 74 94
i 900 364.929 .01 2 74 97
i 900 364.966 .01 3 74 94
i 900 364.967 .01 2 74 101
i 900 364.985 .01 3 74 100
i 900 365.005 .01 4 83 19
i 900 365.007 .01 3 74 105
i 900 365.012 .01 4 74 65
i 900 365.029 .01 3 74 108
i 900 365.107 .01 3 74 100
i 900 365.127 .01 3 74 95
i 900 365.147 .01 3 74 90
i 900 365.169 .01 2 74 95
i 900 365.188 .01 2 74 90
i 900 365.209 .01 2 74 85
i 900 365.229 .01 2 74 81
i 900 365.252 .01 2 74 76
i 900 365.287 .01 3 74 87
i 900 365.291 .01 2 74 71
i 900 365.329 .01 3 74 83
i 900 365.332 .01 4 74 68
i 900 365.334 .01 2 74 68
i 900 365.348 .01 3 74 80
i 900 365.428 .01 3 74 86
i 900 365.442 .01 4 83 17
i 900 365.449 .01 3 74 92
i 900 365.529 .01 3 74 84
i 900 365.535 .01 2 74 64
i 900 365.552 .01 3 74 79
i 900 365.557 .01 2 74 60
i 900 365.569 .01 3 74 75
i 900 365.577 .01 2 74 56
i 900 365.597 .01 2 74 53
i 900 365.608 .01 3 74 72
i 900 365.618 .01 2 74 50
i 900 365.658 .01 2 74 47
i 900 365.798 .01 2 74 53
i 900 365.819 .01 2 74 61
i 900 365.84  .01 2 74 68
i 900 365.859 .01 2 74 73
i 900 365.881 .01 2 74 76
i 900 365.92  .01 2 74 80
i 900 365.961 .01 2 74 84
i 900 365.999 .01 2 74 89
i 900 366.024 .01 4 83 14
i 900 366.04  .01 2 74 93
i 900 366.08  .01 2 74 98
i 900 366.12  .01 2 74 102
i 900 366.161 .01 2 74 105
i 900 366.301 .01 2 74 102
i 900 366.321 .01 2 74 98
i 900 366.341 .01 2 74 93
i 900 366.361 .01 2 74 90
i 900 366.381 .01 2 74 87
i 900 366.442 .01 2 74 83
i 900 366.461 .01 4 83 11
i 900 366.482 .01 2 74 80
i 900 366.502 .01 2 74 77
i 900 366.541 .01 2 74 74
i 900 366.582 .01 2 74 69
i 900 366.602 .01 2 74 66
i 900 366.619 .01 4 83 55
i 900 366.624 .01 2 74 62
i 900 366.632 .01 3 74 73
i 900 366.642 .01 2 74 59
i 900 366.652 .01 3 74 76
i 900 366.662 .01 2 74 56
i 900 366.673 .01 3 74 81
i 900 366.683 .01 2 74 52
i 900 366.693 .01 3 74 86
i 900 366.706 .01 2 74 48
i 900 366.712 .01 3 74 90
i 900 366.724 .01 2 74 45
i 900 366.764 .01 2 74 41
i 900 366.792 .01 3 74 82
i 900 366.813 .01 3 74 77
i 900 366.885 .01 2 74 44
i 900 366.894 .01 3 74 82
i 900 366.914 .01 3 74 87
i 900 366.944 .01 2 74 47
i 900 366.974 .01 3 74 84
i 900 366.995 .01 3 74 79
i 900 367.013 .01 3 74 76
i 900 367.047 .01 2 74 50
i 900 367.068 .01 2 74 56
i 900 367.075 .01 3 74 82
i 900 367.09  .01 2 74 63
i 900 367.093 .01 3 74 85
i 900 367.108 .01 2 74 69
i 900 367.128 .01 2 74 75
i 900 367.148 .01 2 74 79
i 900 367.17  .01 2 74 82
i 900 367.175 .01 3 74 80
i 900 367.209 .01 2 74 86
i 900 367.215 .01 3 74 77
i 900 367.229 .01 2 74 89
i 900 367.256 .01 3 74 85
i 900 367.268 .01 2 74 94
i 900 367.274 .01 3 74 91
i 900 367.29  .01 2 74 97
i 900 367.296 .01 3 74 94
i 900 367.334 .01 2 74 100
i 900 367.41  .01 2 74 95
i 900 367.431 .01 2 74 91
i 900 367.45  .01 2 74 88
i 900 367.456 .01 3 74 98
i 900 367.477 .01 3 74 102
i 900 367.49  .01 2 74 84
i 900 367.496 .01 3 74 107
i 900 367.531 .01 2 74 80
i 900 367.554 .01 2 74 77
i 900 367.576 .01 3 74 101
i 900 367.592 .01 2 74 73
i 900 367.597 .01 3 74 95
i 900 367.619 .01 3 74 91
i 900 367.635 .01 2 74 69
i 900 367.637 .01 3 74 86
i 900 367.656 .01 3 74 83
i 900 367.672 .01 2 74 66
i 900 367.717 .01 3 74 80
i 900 367.755 .01 3 74 76
i 900 367.777 .01 3 74 73
i 900 367.794 .01 2 74 63
i 900 367.813 .01 2 74 60
i 900 367.855 .01 2 74 54
i 900 367.858 .01 3 74 70
i 900 367.874 .01 2 74 50
i 900 367.894 .01 2 74 47
i 900 367.937 .01 2 74 43
i 900 368.074 .01 2 74 50
i 900 368.094 .01 2 74 58
i 900 368.114 .01 2 74 68
i 900 368.135 .01 2 74 77
i 900 368.158 .01 2 74 82
i 900 368.198 .01 2 74 85
i 900 368.258 .01 2 74 89
i 900 368.277 .01 2 74 92
i 900 368.318 .01 2 74 95
i 900 368.358 .01 2 74 99
i 900 368.402 .01 2 74 102
i 900 368.46  .01 2 74 105
i 900 368.58  .01 2 74 99
i 900 368.601 .01 2 74 93
i 900 368.622 .01 2 74 88
i 900 368.641 .01 2 74 83
i 900 368.66  .01 2 74 80
i 900 368.681 .01 2 74 76
i 900 368.701 .01 2 74 72
i 900 368.743 .01 2 74 69
i 900 368.965 .01 3 74 73
i 900 368.982 .01 3 74 76
i 900 368.983 .01 2 74 65
i 900 369.002 .01 3 74 80
i 900 369.003 .01 2 74 60
i 900 369.024 .01 2 74 56
i 900 369.042 .01 3 74 83
i 900 369.045 .01 2 74 52
i 900 369.065 .01 2 74 48
i 900 369.105 .01 2 74 44
i 900 369.223 .01 3 74 89
i 900 369.244 .01 3 74 94
i 900 369.263 .01 3 74 97
i 900 369.266 .01 2 74 50
i 900 369.285 .01 2 74 56
i 900 369.304 .01 2 74 61
i 900 369.326 .01 2 74 65
i 900 369.346 .01 2 74 69
i 900 369.366 .01 2 74 72
i 900 369.404 .01 3 74 94
i 900 369.567 .01 2 74 75
i 900 369.586 .01 2 74 79
i 900 369.586 .01 3 74 100
i 900 369.604 .01 3 74 105
i 900 369.609 .01 2 74 84
i 900 369.627 .01 2 74 90
i 900 369.627 .01 3 74 109
i 900 369.644 .01 3 74 113
i 900 369.647 .01 2 74 94
i 900 369.667 .01 2 74 97
i 900 369.707 .01 3 74 106
i 900 369.709 .01 2 74 100
i 900 369.726 .01 3 74 99
i 900 369.746 .01 3 74 94
i 900 369.764 .01 3 74 90
i 900 369.809 .01 2 74 96
i 900 369.829 .01 2 74 92
i 900 369.849 .01 2 74 89
i 900 369.866 .01 3 74 95
i 900 369.869 .01 2 74 86
i 900 369.886 .01 3 74 101
i 900 369.889 .01 2 74 83
i 900 369.904 .01 3 74 104
i 900 369.931 .01 2 74 79
i 900 369.95  .01 2 74 76
i 900 369.985 .01 3 74 107
i 900 370.01  .01 2 74 73
i 900 370.087 .01 3 74 99
i 900 370.107 .01 3 74 89
i 900 370.111 .01 2 74 68
i 900 370.127 .01 3 74 76
i 900 370.13  .01 2 74 64
i 900 370.149 .01 3 74 68
i 900 370.153 .01 2 74 59
i 900 370.166 .01 3 74 65
i 900 370.171 .01 2 74 55
i 900 370.193 .01 2 74 52
i 900 370.213 .01 2 74 49
i 900 370.253 .01 2 74 45
i 900 370.295 .01 2 74 41
i 900 370.335 .01 2 74 36
i 900 370.355 .01 2 74 33
i 900 370.454 .01 2 74 39
i 900 370.476 .01 2 74 48
i 900 370.495 .01 2 74 57
i 900 370.516 .01 2 74 65
i 900 370.535 .01 2 74 72
i 900 370.548 .01 3 74 70
i 900 370.556 .01 2 74 77
i 900 370.575 .01 2 74 81
i 900 370.591 .01 3 74 75
i 900 370.618 .01 2 74 85
i 900 370.696 .01 2 74 88
i 900 370.736 .01 2 74 91
i 900 370.777 .01 2 74 95
i 900 370.797 .01 2 74 99
i 900 370.837 .01 2 74 102
i 900 370.92  .01 2 74 97
i 900 370.938 .01 2 74 93
i 900 370.959 .01 2 74 89
i 900 370.977 .01 2 74 85
i 900 370.999 .01 2 74 82
i 900 371.03  .01 2 74 79
i 900 371.04  .01 2 74 76
i 900 371.101 .01 2 74 73
i 900 371.161 .01 2 74 70
i 900 371.261 .01 2 74 67
i 900 371.304 .01 2 74 64
i 900 371.321 .01 2 74 61
i 900 371.341 .01 2 74 58
i 900 371.361 .01 2 74 54
i 900 371.372 .01 3 74 77
i 900 371.383 .01 2 74 50
i 900 371.389 .01 3 74 80
i 900 371.403 .01 2 74 47
i 900 371.416 .01 3 74 83
i 900 371.423 .01 2 74 44
i 900 371.552 .01 3 74 78
i 900 371.573 .01 3 74 74
i 900 371.584 .01 2 74 48
i 900 371.607 .01 2 74 54
i 900 371.613 .01 3 74 71
i 900 371.624 .01 2 74 59
i 900 371.644 .01 2 74 64
i 900 371.662 .01 2 74 68
i 900 371.686 .01 2 74 73
i 900 371.692 .01 3 74 74
i 900 371.704 .01 2 74 77
i 900 371.713 .01 3 74 80
i 900 371.726 .01 2 74 81
i 900 371.733 .01 3 74 89
i 900 371.753 .01 3 74 95
i 900 371.764 .01 2 74 84
i 900 371.824 .01 2 74 87
i 900 371.844 .01 2 74 90
i 900 371.874 .01 3 74 92
i 900 371.883 .01 2 74 95
i 900 371.906 .01 2 74 98
i 900 371.925 .01 2 74 102
i 900 371.945 .01 2 74 105
i 900 371.967 .01 2 74 108
i 900 371.994 .01 3 74 88
i 900 372.014 .01 3 74 81
i 900 372.035 .01 3 74 70
i 900 372.054 .01 3 74 63
i 900 372.126 .01 2 74 103
i 900 372.133 .01 3 74 68
i 900 372.149 .01 2 74 100
i 900 372.155 .01 3 74 74
i 900 372.169 .01 2 74 96
i 900 372.176 .01 3 74 80
i 900 372.188 .01 2 74 92
i 900 372.195 .01 3 74 86
i 900 372.207 .01 2 74 88
i 900 372.213 .01 3 74 91
i 900 372.235 .01 3 74 94
i 900 372.25  .01 2 74 85
i 900 372.255 .01 3 74 98
i 900 372.275 .01 3 74 102
i 900 372.297 .01 3 74 107
i 900 372.315 .01 3 74 112
i 900 372.332 .01 2 74 82
i 900 372.336 .01 3 74 116
i 900 372.395 .01 3 74 110
i 900 372.411 .01 2 74 79
i 900 372.416 .01 3 74 100
i 900 372.434 .01 3 74 87
i 900 372.452 .01 2 74 76
i 900 372.456 .01 3 74 75
i 900 372.477 .01 3 74 67
i 900 372.493 .01 2 74 73
i 900 372.535 .01 2 74 69
i 900 372.553 .01 2 74 66
i 900 372.573 .01 2 74 63
i 900 372.576 .01 3 74 64
i 900 372.591 .01 2 74 59
i 900 372.613 .01 2 74 55
i 900 372.633 .01 2 74 52
i 900 372.652 .01 2 74 48
i 900 372.675 .01 2 74 45
i 900 372.713 .01 2 74 41
i 900 372.814 .01 2 74 46
i 900 372.819 .01 3 74 69
i 900 372.835 .01 2 74 53
i 900 372.855 .01 2 74 60
i 900 372.859 .01 3 74 72
i 900 372.875 .01 2 74 67
i 900 372.892 .01 2 74 72
i 900 372.916 .01 2 74 76
i 900 372.936 .01 2 74 81
i 900 372.955 .01 2 74 84
i 900 372.974 .01 2 74 87
i 900 372.996 .01 2 74 90
i 900 373.035 .01 2 74 93
i 900 373.076 .01 2 74 96
i 900 373.094 .01 2 74 99
i 900 373.137 .01 2 74 105
i 900 373.176 .01 2 74 108
i 900 373.278 .01 2 74 104
i 900 373.301 .01 2 74 99
i 900 373.319 .01 2 74 95
i 900 373.34  .01 2 74 91
i 900 373.36  .01 2 74 88
i 900 373.381 .01 2 74 85
i 900 373.399 .01 2 74 82
i 900 373.46  .01 2 74 79
i 900 373.561 .01 2 74 76
i 900 373.7   .01 2 74 72
i 900 373.722 .01 3 74 68
i 900 373.741 .01 3 74 64
i 900 373.743 .01 2 74 66
i 900 373.762 .01 3 74 60
i 900 373.766 .01 2 74 63
i 900 373.781 .01 3 74 56
i 900 373.784 .01 2 74 59
i 900 373.803 .01 2 74 56
i 900 373.821 .01 3 74 53
i 900 373.846 .01 2 74 52
i 900 373.902 .01 3 74 56
i 900 373.923 .01 3 74 59
i 900 373.925 .01 2 74 58
i 900 373.944 .01 2 74 65
i 900 373.965 .01 2 74 76
i 900 373.986 .01 2 74 86
i 900 374.005 .01 2 74 93
i 900 374.023 .01 3 74 54
i 900 374.027 .01 2 74 96
i 900 374.042 .01 3 74 50
i 900 374.162 .01 3 74 53
i 900 374.186 .01 2 74 90
i 900 374.204 .01 2 74 84
i 900 374.204 .01 3 74 56
i 900 374.224 .01 3 74 59
i 900 374.227 .01 2 74 76
i 900 374.244 .01 3 74 62
i 900 374.246 .01 2 74 69
i 900 374.269 .01 2 74 63
i 900 374.286 .01 2 74 59
i 900 374.324 .01 3 74 58
i 900 374.329 .01 2 74 56
i 900 374.344 .01 3 74 55
i 900 374.365 .01 3 74 52
i 900 374.405 .01 3 74 48
i 900 374.423 .01 3 74 45
i 900 374.489 .01 2 74 60
i 900 374.51  .01 2 74 67
i 900 374.525 .01 3 74 53
i 900 374.533 .01 2 74 75
i 900 374.545 .01 3 74 63
i 900 374.55  .01 2 74 83
i 900 374.564 .01 3 74 72
i 900 374.57  .01 2 74 88
i 900 374.586 .01 3 74 77
i 900 374.588 .01 2 74 91
i 900 374.665 .01 3 74 80
i 900 374.706 .01 3 74 87
i 900 374.726 .01 3 74 93
i 900 374.75  .01 2 74 87
i 900 374.77  .01 2 74 81
i 900 374.79  .01 2 74 74
i 900 374.812 .01 2 74 65
i 900 374.832 .01 2 74 57
i 900 374.847 .01 3 74 90
i 900 374.853 .01 2 74 52
i 900 374.874 .01 2 74 47
i 900 374.906 .01 3 74 86
i 900 374.914 .01 2 74 44
i 900 374.926 .01 3 74 78
i 900 374.946 .01 3 74 69
i 900 374.967 .01 3 74 64
i 900 375.075 .01 2 74 50
i 900 375.094 .01 2 74 58
i 900 375.114 .01 2 74 66
i 900 375.135 .01 2 74 75
i 900 375.155 .01 2 74 83
i 900 375.175 .01 2 74 88
i 900 375.196 .01 2 74 91
i 900 375.336 .01 2 74 94
i 900 375.376 .01 2 74 97
i 900 375.417 .01 2 74 100
i 900 375.497 .01 2 74 96
i 900 375.519 .01 2 74 92
i 900 375.536 .01 2 74 87
i 900 375.557 .01 2 74 82
i 900 375.577 .01 2 74 77
i 900 375.599 .01 2 74 73
i 900 375.618 .01 2 74 69
i 900 375.638 .01 2 74 66
i 900 375.681 .01 2 74 63
i 900 376.042 .01 2 74 59
i 900 376.065 .01 2 74 55
i 900 376.082 .01 2 74 50
i 900 376.103 .01 2 74 45
i 900 376.121 .01 2 74 42
i 900 376.145 .01 2 74 38
i 900 376.162 .01 2 74 35
i 900 376.227 .01 2 74 32
i 900 376.235 .01 3 74 66
i 900 376.272 .01 3 74 69
i 900 376.284 .01 2 74 35
i 900 376.291 .01 3 74 72
i 900 376.304 .01 2 74 39
i 900 376.324 .01 2 74 46
i 900 376.331 .01 3 74 75
i 900 376.344 .01 2 74 53
i 900 376.365 .01 2 74 57
i 900 376.385 .01 2 74 60
i 900 376.406 .01 2 74 63
i 900 376.426 .01 2 74 66
i 900 376.446 .01 2 74 69
i 900 376.473 .01 3 74 72
i 900 376.505 .01 2 74 72
i 900 376.511 .01 3 74 68
i 900 376.593 .01 3 74 71
i 900 376.607 .01 2 74 68
i 900 376.613 .01 3 74 77
i 900 376.627 .01 2 74 63
i 900 376.633 .01 3 74 85
i 900 376.645 .01 2 74 56
i 900 376.65  .01 3 74 91
i 900 376.666 .01 2 74 48
i 900 376.676 .01 3 74 94
i 900 376.687 .01 2 74 43
i 900 376.709 .01 2 74 40
i 900 376.734 .01 3 74 91
i 900 376.755 .01 3 74 87
i 900 376.794 .01 3 74 83
i 900 376.869 .01 2 74 48
i 900 376.891 .01 2 74 57
i 900 376.894 .01 3 74 89
i 900 376.91  .01 2 74 65
i 900 376.931 .01 2 74 70
i 900 376.95  .01 2 74 73
i 900 376.955 .01 3 74 85
i 900 376.978 .01 3 74 81
i 900 376.995 .01 3 74 70
i 900 377.014 .01 3 74 60
i 900 377.034 .01 3 74 56
i 900 377.093 .01 2 74 69
i 900 377.111 .01 2 74 63
i 900 377.131 .01 2 74 55
i 900 377.152 .01 2 74 46
i 900 377.172 .01 2 74 41
i 900 377.193 .01 2 74 36
i 900 377.334 .01 2 74 39
i 900 377.352 .01 2 74 42
i 900 377.374 .01 2 74 49
i 900 377.393 .01 2 74 59
i 900 377.414 .01 2 74 70
i 900 377.436 .01 2 74 81
i 900 377.454 .01 2 74 87
i 900 377.494 .01 2 74 90
i 900 377.537 .01 3 74 52
i 900 377.556 .01 3 74 49
i 900 377.675 .01 2 74 85
i 900 377.694 .01 2 74 82
i 900 377.715 .01 2 74 78
i 900 377.736 .01 2 74 74
i 900 377.753 .01 2 74 70
i 900 377.775 .01 2 74 66
i 900 377.796 .01 2 74 63
i 900 377.817 .01 2 74 59
i 900 377.837 .01 2 74 56
i 900 377.876 .01 2 74 52
i 900 377.895 .01 2 74 49
i 900 377.936 .01 2 74 45
i 900 377.977 .01 2 74 40
i 900 378.057 .01 2 74 37
i 900 378.399 .01 2 74 42
i 900 378.4   .01 3 74 46
i 900 378.419 .01 2 74 46
i 900 378.439 .01 2 74 52
i 900 378.459 .01 2 74 58
i 900 378.478 .01 2 74 63
i 900 378.499 .01 2 74 67
i 900 378.501 .01 3 74 43
i 900 378.539 .01 2 74 70
i 900 378.562 .01 3 74 40
i 900 378.604 .01 3 74 37
i 900 378.62  .01 2 74 73
i 900 378.682 .01 3 74 34
i 900 378.741 .01 2 74 69
i 900 378.743 .01 3 74 31
i 900 378.762 .01 2 74 62
i 900 378.78  .01 2 74 55
i 900 378.802 .01 2 74 49
i 900 378.821 .01 2 74 44
i 900 378.841 .01 2 74 40
i 900 378.861 .01 2 74 36
i 900 378.881 .01 2 74 32
i 900 378.902 .01 2 74 28
i 900 378.922 .01 2 74 24
i 900 379.024 .01 2 74 28
i 900 379.044 .01 2 74 35
i 900 379.063 .01 2 74 42
i 900 379.084 .01 2 74 49
i 900 379.103 .01 3 74 28
i 900 379.104 .01 2 74 56
i 900 379.124 .01 2 74 63
i 900 379.144 .01 2 74 69
i 900 379.164 .01 2 74 72
i 900 379.266 .01 2 74 69
i 900 379.286 .01 2 74 61
i 900 379.307 .01 2 74 52
i 900 379.325 .01 2 74 42
i 900 379.347 .01 2 74 35
i 900 379.368 .01 2 74 30
i 900 379.388 .01 2 74 26
i 900 379.409 .01 2 74 22
i 900 379.428 .01 2 74 19
i 900 379.468 .01 2 74 16
i 900 379.529 .01 2 74 13
i 900 379.569 .01 3 74 30
i 900 379.57  .01 2 74 10
i 900 379.608 .01 2 74 6
i 900 379.649 .01 2 74 3
i 900 379.71  .01 2 74 0
i 900 379.769 .01 2 74 3
i 900 379.791 .01 2 74 9
i 900 379.812 .01 2 74 18
i 900 379.832 .01 2 74 26
i 900 379.852 .01 2 74 34
i 900 379.874 .01 2 74 42
i 900 379.892 .01 2 74 49
i 900 379.912 .01 2 74 57
i 900 379.932 .01 2 74 64
i 900 379.954 .01 2 74 72
i 900 379.972 .01 2 74 76
i 900 379.986 .01 3 74 32
i 900 379.993 .01 2 74 81
i 900 380.033 .01 2 74 86
i 900 380.053 .01 2 74 89
i 900 380.073 .01 2 74 92
i 900 380.088 .01 3 74 36
i 900 380.094 .01 2 74 96
i 900 380.113 .01 2 74 100
i 900 380.135 .01 2 74 103
i 900 380.274 .01 2 74 100
i 900 380.295 .01 2 74 93
i 900 380.317 .01 2 74 86
i 900 380.338 .01 2 74 79
i 900 380.357 .01 2 74 74
i 900 380.375 .01 2 74 70
i 900 380.394 .01 2 74 67
i 900 380.415 .01 2 74 63
i 900 380.436 .01 2 74 59
i 900 380.456 .01 2 74 55
i 900 380.476 .01 2 74 52
i 900 380.576 .01 2 74 49
i 900 380.637 .01 2 74 46
i 900 380.677 .01 2 74 41
i 900 380.696 .01 2 74 37
i 900 380.717 .01 2 74 34
i 900 380.76  .01 2 74 30
i 900 380.959 .01 2 74 33
i 900 380.979 .01 2 74 37
i 900 381.001 .01 2 74 41
i 900 381.023 .01 2 74 45
i 900 381.041 .01 2 74 49
i 900 381.061 .01 2 74 53
i 900 381.081 .01 2 74 56
i 900 381.101 .01 2 74 59
i 900 381.141 .01 2 74 62
i 900 381.243 .01 2 74 65
i 900 381.262 .01 2 74 68
i 900 381.283 .01 2 74 71
i 900 381.325 .01 2 74 74
i 900 381.445 .01 2 74 70
i 900 381.465 .01 2 74 67
i 900 381.486 .01 2 74 63
i 900 381.503 .01 2 74 59
i 900 381.525 .01 2 74 54
i 900 381.544 .01 2 74 48
i 900 381.565 .01 2 74 43
i 900 381.587 .01 2 74 37
i 900 381.607 .01 2 74 33
i 900 381.627 .01 2 74 30
i 900 381.851 .01 2 74 35
i 900 381.871 .01 2 74 41
i 900 381.891 .01 2 74 48
i 900 381.912 .01 2 74 55
i 900 381.931 .01 2 74 61
i 900 381.95  .01 2 74 67
i 900 381.971 .01 2 74 73
i 900 381.991 .01 2 74 79
i 900 382.012 .01 2 74 82
i 900 382.092 .01 2 74 86
i 900 382.115 .01 2 74 89
i 900 382.154 .01 2 74 93
i 900 382.274 .01 2 74 86
i 900 382.294 .01 2 74 81
i 900 382.315 .01 2 74 75
i 900 382.334 .01 2 74 69
i 900 382.354 .01 2 74 63
i 900 382.375 .01 2 74 57
i 900 382.395 .01 2 74 51
i 900 382.414 .01 2 74 46
i 900 382.436 .01 2 74 43
i 900 382.455 .01 2 74 39
i 900 382.476 .01 2 74 36
i 900 382.496 .01 2 74 33
i 900 382.516 .01 2 74 30
i 900 382.556 .01 2 74 27
i 900 382.677 .01 2 74 31
i 900 382.717 .01 2 74 36
i 900 382.736 .01 2 74 40
i 900 382.777 .01 2 74 43
i 900 382.88  .01 2 74 46
i 900 382.937 .01 2 74 50
i 900 382.959 .01 2 74 54
i 900 382.979 .01 2 74 60
i 900 382.999 .01 2 74 67
i 900 383.02  .01 2 74 76
i 900 383.039 .01 2 74 81
i 900 383.079 .01 2 74 84
i 900 383.238 .01 2 74 81
i 900 383.26  .01 2 74 75
i 900 383.28  .01 2 74 68
i 900 383.3   .01 2 74 61
i 900 383.32  .01 2 74 56
i 900 383.361 .01 2 74 53
i 900 383.482 .01 2 74 56
i 900 383.502 .01 2 74 62
i 900 383.522 .01 2 74 67
i 900 383.544 .01 2 74 73
i 900 383.562 .01 2 74 79
i 900 383.584 .01 2 74 83
i 900 383.602 .01 2 74 87
i 900 383.643 .01 2 74 90
i 900 383.906 .01 2 74 93
i 900 383.986 .01 2 74 96
i 900 384.107 .01 2 74 90
i 900 384.128 .01 2 74 86
i 900 384.148 .01 2 74 80
i 900 384.169 .01 2 74 72
i 900 384.189 .01 2 74 65
i 900 384.21  .01 2 74 59
i 900 384.23  .01 2 74 56
i 900 384.466 .01 2 83 47
i 900 384.809 .01 2 74 52
i 900 384.851 .01 2 74 56
i 900 384.869 .01 2 74 59
i 900 384.903 .01 2 83 48
i 900 384.91  .01 2 74 62
i 900 385.091 .01 2 74 65
i 900 385.374 .01 2 74 68
i 900 385.485 .01 2 83 50
i 900 385.698 .01 2 74 71
i 900 385.897 .01 2 74 74
i 900 386.068 .01 2 83 52
i 900 386.199 .01 2 74 77
i 900 386.338 .01 2 74 80
i 900 386.602 .01 2 74 84
i 900 386.65  .01 2 83 54
i 900 386.662 .01 2 74 87
i 900 386.825 .01 2 74 90
i 900 386.883 .01 2 74 93
i 900 386.962 .01 2 74 96
i 900 386.988 .01 3 71 56
i 900 387.011 .01 3 71 50
i 900 387.017 .01 3 16 42
i 900 387.024 .01 2 74 99
i 900 387.028 .01 3 71 47
i 900 387.058 .01 3 16 38
i 900 387.099 .01 3 16 35
i 900 387.104 .01 2 74 102
i 900 387.108 .01 3 71 52
i 900 387.128 .01 3 71 56
i 900 387.147 .01 3 71 60
i 900 387.205 .01 2 74 105
i 900 387.218 .01 3 16 41
i 900 387.258 .01 3 16 44
i 900 387.286 .01 2 74 108
i 900 387.378 .01 2 83 56
i 900 387.514 .01 3 72 125
i 900 387.534 .01 3 72 122
i 900 387.574 .01 3 72 117
i 900 387.69  .01 2 74 107
i 900 387.716 .01 3 72 121
i 900 387.73  .01 2 74 103
i 900 387.753 .01 2 74 100
i 900 387.755 .01 3 72 126
i 900 387.792 .01 2 74 97
i 900 387.823 .01 3 74 67
i 900 387.843 .01 3 74 64
i 900 387.903 .01 3 74 61
i 900 387.952 .01 2 74 94
i 900 387.961 .01 2 83 58
i 900 387.997 .01 2 74 91
i 900 388.002 .01 3 74 64
i 900 388.035 .01 2 74 88
i 900 388.079 .01 2 74 85
i 900 388.144 .01 3 74 67
i 900 388.235 .01 2 74 82
i 900 388.256 .01 3 76 57
i 900 388.296 .01 3 76 52
i 900 388.317 .01 3 76 49
i 900 388.32  .01 2 74 78
i 900 388.324 .01 3 18 73
i 900 388.354 .01 3 76 46
i 900 388.359 .01 2 74 75
i 900 388.365 .01 3 18 63
i 900 388.403 .01 3 18 56
i 900 388.438 .01 3 76 50
i 900 388.462 .01 2 74 72
i 900 388.465 .01 3 18 61
i 900 388.477 .01 3 76 53
i 900 388.497 .01 3 76 56
i 900 388.505 .01 3 18 67
i 900 388.52  .01 2 74 69
i 900 388.537 .01 3 76 59
i 900 388.544 .01 2 83 60
i 900 388.545 .01 3 18 70
i 900 388.562 .01 2 74 66
i 900 388.602 .01 2 74 63
i 900 388.622 .01 2 74 60
i 900 388.661 .01 2 74 57
i 900 388.722 .01 2 74 54
i 900 388.824 .01 2 74 51
i 900 388.883 .01 2 74 48
i 900 388.929 .01 3 73 2
i 900 388.944 .01 2 74 45
i 900 389.031 .01 3 17 4
i 900 389.113 .01 3 17 0
i 900 389.126 .01 2 74 51
i 900 389.126 .01 2 83 62
i 900 389.145 .01 2 74 56
i 900 389.165 .01 2 74 60
i 900 389.185 .01 2 74 64
i 900 389.202 .01 2 74 67
i 900 389.213 .01 3 78 29
i 900 389.229 .01 2 74 70
i 900 389.238 .01 3 78 32
i 900 389.246 .01 2 74 73
i 900 389.256 .01 3 78 35
i 900 389.285 .01 2 74 77
i 900 389.306 .01 2 74 80
i 900 389.346 .01 2 74 85
i 900 389.366 .01 2 74 88
i 900 389.397 .01 3 78 31
i 900 389.406 .01 2 74 93
i 900 389.446 .01 2 74 97
i 900 389.497 .01 3 78 28
i 900 389.507 .01 2 74 101
i 900 389.51  .01 3 83 112
i 900 389.529 .01 3 83 109
i 900 389.548 .01 3 83 106
i 900 389.592 .01 3 83 103
i 900 389.67  .01 3 83 108
i 900 389.709 .01 2 83 64
i 900 389.709 .01 3 83 112
i 900 389.79  .01 2 74 98
i 900 389.911 .01 2 74 95
i 900 390.013 .01 2 74 92
i 900 390.074 .01 2 74 89
i 900 390.136 .01 2 74 86
i 900 390.145 .01 2 83 65
i 900 390.239 .01 2 74 83
i 900 390.239 .01 3 77 68
i 900 390.27  .01 3 82 80
i 900 390.279 .01 3 77 72
i 900 390.295 .01 2 74 80
i 900 390.312 .01 3 82 83
i 900 390.337 .01 2 74 77
i 900 390.376 .01 2 74 73
i 900 390.409 .01 3 80 68
i 900 390.417 .01 2 74 70
i 900 390.431 .01 3 82 87
i 900 390.449 .01 3 80 63
i 900 390.46  .01 2 74 66
i 900 390.497 .01 2 74 63
i 900 390.541 .01 2 74 60
i 900 390.569 .01 3 80 66
i 900 390.58  .01 3 77 69
i 900 390.592 .01 3 82 83
i 900 390.599 .01 2 74 56
i 900 390.61  .01 3 80 69
i 900 390.641 .01 3 77 66
i 900 390.66  .01 2 74 52
i 900 390.681 .01 2 74 49
i 900 390.728 .01 2 83 67
i 900 390.758 .01 2 74 46
i 900 390.902 .01 2 74 51
i 900 390.922 .01 2 74 54
i 900 390.962 .01 2 74 59
i 900 391.002 .01 2 74 62
i 900 391.084 .01 2 74 65
i 900 391.135 .01 3 81 19
i 900 391.153 .01 3 81 22
i 900 391.185 .01 2 74 69
i 900 391.227 .01 2 74 72
i 900 391.266 .01 2 74 76
i 900 391.294 .01 3 81 18
i 900 391.304 .01 2 74 80
i 900 391.31  .01 2 83 69
i 900 391.347 .01 2 74 83
i 900 391.387 .01 2 74 86
i 900 391.427 .01 2 74 89
i 900 391.467 .01 2 74 92
i 900 391.507 .01 2 74 95
i 900 391.568 .01 2 74 99
i 900 391.627 .01 2 74 102
i 900 391.667 .01 2 74 105
i 900 391.729 .01 2 74 109
i 900 391.893 .01 2 83 71
i 900 391.99  .01 2 74 105
i 900 392.011 .01 2 74 102
i 900 392.03  .01 2 74 99
i 900 392.051 .01 2 74 96
i 900 392.091 .01 2 74 92
i 900 392.232 .01 2 74 89
i 900 392.331 .01 2 74 86
i 900 392.375 .01 2 74 83
i 900 392.411 .01 2 74 80
i 900 392.452 .01 2 74 76
i 900 392.476 .01 2 83 73
i 900 392.493 .01 2 74 73
i 900 392.552 .01 2 74 69
i 900 392.593 .01 2 74 66
i 900 392.835 .01 2 74 69
i 900 392.876 .01 2 74 73
i 900 392.912 .01 2 83 74
i 900 392.916 .01 2 74 76
i 900 392.935 .01 2 74 79
i 900 392.996 .01 2 74 82
i 900 393.056 .01 2 74 86
i 900 393.096 .01 2 74 89
i 900 393.155 .01 2 74 92
i 900 393.198 .01 2 74 95
i 900 393.258 .01 2 74 98
i 900 393.439 .01 2 74 95
i 900 393.48  .01 2 74 92
i 900 393.501 .01 2 74 89
i 900 393.542 .01 2 74 86
i 900 393.562 .01 2 74 83
i 900 393.602 .01 2 74 79
i 900 393.622 .01 2 74 76
i 900 393.665 .01 2 74 73
i 900 393.723 .01 2 74 70
i 900 393.786 .01 3 74 70
i 900 393.823 .01 2 74 74
i 900 393.842 .01 2 74 79
i 900 393.863 .01 2 74 83
i 900 393.885 .01 2 74 87
i 900 393.903 .01 2 74 90
i 900 393.944 .01 2 74 94
i 900 393.984 .01 2 74 99
i 900 394.023 .01 2 74 102
i 900 394.044 .01 2 74 105
i 900 394.084 .01 2 74 109
i 900 394.145 .01 2 74 112
i 900 394.246 .01 2 74 109
i 900 394.266 .01 2 74 104
i 900 394.286 .01 2 74 98
i 900 394.307 .01 2 74 92
i 900 394.326 .01 2 74 88
i 900 394.349 .01 2 74 83
i 900 394.366 .01 2 74 79
i 900 394.375 .01 4 74 73
i 900 394.386 .01 2 74 75
i 900 394.408 .01 2 74 72
i 900 394.514 .01 3 74 69
i 900 394.728 .01 2 74 79
i 900 394.749 .01 2 74 84
i 900 394.768 .01 2 74 88
i 900 394.787 .01 2 74 91
i 900 394.827 .01 2 74 95
i 900 395.01  .01 2 74 98
i 900 395.052 .01 2 74 101
i 900 395.076 .01 4 74 76
i 900 395.092 .01 2 74 104
i 900 395.243 .01 3 74 68
i 900 395.273 .01 2 74 101
i 900 395.294 .01 2 74 98
i 900 395.31  .01 2 74 95
i 900 395.353 .01 2 74 90
i 900 395.393 .01 2 74 86
i 900 395.433 .01 2 74 83
i 900 395.474 .01 2 74 80
i 900 395.535 .01 2 74 76
i 900 395.575 .01 2 74 71
i 900 395.615 .01 2 74 67
i 900 395.676 .01 2 74 64
i 900 395.758 .01 4 74 77
i 900 395.796 .01 2 74 60
i 900 395.825 .01 3 74 67
i 900 395.859 .01 2 74 56
i 900 395.877 .01 2 74 53
i 900 395.899 .01 2 74 50
i 900 395.938 .01 2 74 46
i 900 396.08  .01 2 74 52
i 900 396.101 .01 2 74 59
i 900 396.121 .01 2 74 66
i 900 396.142 .01 2 74 72
i 900 396.159 .01 2 74 77
i 900 396.184 .01 2 74 82
i 900 396.201 .01 2 74 85
i 900 396.222 .01 2 74 88
i 900 396.241 .01 2 74 91
i 900 396.281 .01 2 74 95
i 900 396.32  .01 4 74 80
i 900 396.324 .01 2 74 99
i 900 396.361 .01 2 74 104
i 900 396.403 .01 2 74 108
i 900 396.443 .01 2 74 112
i 900 396.544 .01 2 74 109
i 900 396.553 .01 3 74 66
i 900 396.563 .01 2 74 106
i 900 396.584 .01 2 74 102
i 900 396.604 .01 2 74 99
i 900 396.626 .01 2 74 96
i 900 396.643 .01 2 74 93
i 900 396.664 .01 2 74 90
i 900 396.682 .01 2 74 87
i 900 396.701 .01 4 74 83
i 900 396.723 .01 2 74 83
i 900 396.784 .01 2 74 80
i 900 396.944 .01 2 74 77
i 900 396.983 .01 2 74 74
i 900 397.003 .01 4 74 86
i 900 397.036 .01 2 74 70
i 900 397.046 .01 2 74 67
i 900 397.065 .01 2 74 63
i 900 397.085 .01 2 74 60
i 900 397.122 .01 2 74 56
i 900 397.136 .01 3 74 65
i 900 397.144 .01 2 74 53
i 900 397.184 .01 2 74 49
i 900 397.287 .01 2 74 52
i 900 397.307 .01 2 74 56
i 900 397.325 .01 2 74 63
i 900 397.348 .01 2 74 69
i 900 397.366 .01 2 74 74
i 900 397.387 .01 2 74 78
i 900 397.427 .01 2 74 81
i 900 397.445 .01 4 74 89
i 900 397.569 .01 2 74 84
i 900 397.59  .01 2 74 87
i 900 397.61  .01 2 74 91
i 900 397.631 .01 2 74 95
i 900 397.652 .01 2 74 98
i 900 397.692 .01 2 74 101
i 900 397.751 .01 2 74 105
i 900 397.864 .01 3 74 64
i 900 397.874 .01 2 74 99
i 900 397.893 .01 2 74 93
i 900 397.912 .01 2 74 88
i 900 397.933 .01 2 74 83
i 900 397.954 .01 2 74 80
i 900 397.967 .01 4 74 92
i 900 397.973 .01 2 74 76
i 900 398.013 .01 2 74 73
i 900 398.176 .01 2 74 69
i 900 398.196 .01 2 74 64
i 900 398.217 .01 2 74 59
i 900 398.24  .01 2 74 56
i 900 398.277 .01 2 74 52
i 900 398.318 .01 2 74 48
i 900 398.349 .01 4 74 95
i 900 398.417 .01 2 74 54
i 900 398.439 .01 2 74 60
i 900 398.446 .01 3 74 63
i 900 398.457 .01 2 74 69
i 900 398.479 .01 2 74 79
i 900 398.5   .01 2 74 86
i 900 398.518 .01 2 74 91
i 900 398.529 .01 4 74 98
i 900 398.541 .01 2 74 95
i 900 398.559 .01 2 74 98
i 900 398.579 .01 2 74 102
i 900 398.599 .01 2 74 105
i 900 398.639 .01 2 74 109
i 900 398.66  .01 2 74 112
i 900 398.678 .01 2 74 115
i 900 398.719 .01 2 74 120
i 900 398.902 .01 2 74 117
i 900 398.923 .01 2 74 111
i 900 398.944 .01 2 74 106
i 900 398.965 .01 2 74 101
i 900 398.984 .01 2 74 95
i 900 399.006 .01 2 74 90
i 900 399.024 .01 2 74 86
i 900 399.045 .01 2 74 83
i 900 399.085 .01 2 74 80
i 900 399.137 .01 4 77 96
i 900 399.175 .01 3 74 62
i 900 399.348 .01 2 74 77
i 900 399.368 .01 2 74 74
i 900 399.387 .01 2 74 69
i 900 399.409 .01 2 74 63
i 900 399.427 .01 2 74 56
i 900 399.448 .01 2 74 52
i 900 399.468 .01 2 74 49
i 900 399.507 .01 2 74 46
i 900 399.608 .01 2 74 52
i 900 399.619 .01 4 77 94
i 900 399.628 .01 2 74 56
i 900 399.649 .01 2 74 62
i 900 399.67  .01 2 74 67
i 900 399.689 .01 2 74 72
i 900 399.71  .01 2 74 76
i 900 399.719 .01 4 77 91
i 900 399.729 .01 2 74 80
i 900 399.749 .01 2 74 83
i 900 399.757 .01 3 74 61
i 900 399.831 .01 2 74 86
i 900 399.87  .01 2 74 89
i 900 399.878 .01 4 77 88
i 900 399.889 .01 2 74 92
i 900 399.909 .01 2 74 96
i 900 399.931 .01 2 74 100
i 900 399.95  .01 2 74 103
i 900 399.993 .01 2 74 106
i 900 400     .01 4 77 85
i 900 400.098 .01 4 77 82
i 900 400.136 .01 4 74 100
i 900 400.153 .01 2 74 103
i 900 400.16  .01 4 77 79
i 900 400.172 .01 2 74 99
i 900 400.194 .01 2 74 94
i 900 400.201 .01 4 77 76
i 900 400.215 .01 2 74 89
i 900 400.236 .01 2 74 84
i 900 400.256 .01 2 74 78
i 900 400.275 .01 2 74 73
i 900 400.295 .01 2 74 69
i 900 400.315 .01 2 74 66
i 900 400.435 .01 2 74 63
i 900 400.476 .01 2 74 59
i 900 400.485 .01 3 74 60
i 900 400.497 .01 2 74 56
i 900 400.518 .01 2 74 53
i 900 400.539 .01 2 74 49
i 900 400.562 .01 2 74 45
i 900 400.577 .01 4 74 103
i 900 400.598 .01 2 74 41
i 900 400.719 .01 2 74 45
i 900 400.74  .01 2 74 53
i 900 400.761 .01 2 74 63
i 900 400.783 .01 2 74 71
i 900 400.802 .01 2 74 78
i 900 400.82  .01 2 74 85
i 900 400.838 .01 4 74 106
i 900 400.841 .01 2 74 90
i 900 400.861 .01 2 74 94
i 900 400.882 .01 2 74 97
i 900 400.9   .01 2 74 100
i 900 400.919 .01 2 74 103
i 900 400.962 .01 2 74 108
i 900 401.001 .01 2 74 113
i 900 401.041 .01 2 74 117
i 900 401.063 .01 2 74 120
i 900 401.103 .01 2 74 124
i 900 401.213 .01 3 74 59
i 900 401.223 .01 2 74 121
i 900 401.244 .01 2 74 118
i 900 401.245 .01 4 77 75
i 900 401.263 .01 2 74 113
i 900 401.284 .01 2 74 108
i 900 401.303 .01 2 74 103
i 900 401.324 .01 2 74 100
i 900 401.342 .01 2 74 97
i 900 401.38  .01 4 74 108
i 900 401.387 .01 2 74 93
i 900 401.406 .01 4 77 72
i 900 401.423 .01 2 74 90
i 900 401.505 .01 2 74 87
i 900 401.645 .01 4 77 69
i 900 401.685 .01 2 74 84
i 900 401.727 .01 2 74 79
i 900 401.746 .01 2 74 73
i 900 401.769 .01 2 74 68
i 900 401.786 .01 2 74 64
i 900 401.796 .01 3 74 58
i 900 401.847 .01 2 74 61
i 900 401.967 .01 2 74 67
i 900 401.988 .01 2 74 70
i 900 402.007 .01 2 74 73
i 900 402.048 .01 2 74 79
i 900 402.068 .01 2 74 82
i 900 402.108 .01 2 74 87
i 900 402.127 .01 2 74 90
i 900 402.167 .01 2 74 94
i 900 402.211 .01 2 74 97
i 900 402.249 .01 2 74 101
i 900 402.45  .01 2 74 95
i 900 402.469 .01 2 74 90
i 900 402.49  .01 2 74 85
i 900 402.511 .01 2 74 81
i 900 402.524 .01 3 74 57
i 900 402.534 .01 2 74 76
i 900 402.562 .01 4 83 22
i 900 402.573 .01 2 74 71
i 900 402.615 .01 2 74 68
i 900 402.817 .01 2 74 64
i 900 402.838 .01 2 74 60
i 900 402.843 .01 4 83 19
i 900 402.859 .01 2 74 56
i 900 402.878 .01 2 74 53
i 900 402.899 .01 2 74 50
i 900 402.939 .01 2 74 47
i 900 403.056 .01 3 74 56
i 900 403.08  .01 2 74 53
i 900 403.101 .01 2 74 61
i 900 403.121 .01 2 74 68
i 900 403.141 .01 2 74 73
i 900 403.162 .01 2 74 76
i 900 403.201 .01 2 74 80
i 900 403.243 .01 2 74 84
i 900 403.28  .01 2 74 89
i 900 403.321 .01 2 74 93
i 900 403.361 .01 2 74 98
i 900 403.402 .01 2 74 102
i 900 403.443 .01 2 74 105
i 900 403.582 .01 2 74 102
i 900 403.603 .01 2 74 98
i 900 403.622 .01 2 74 93
i 900 403.643 .01 2 74 90
i 900 403.662 .01 2 74 87
i 900 403.723 .01 2 74 83
i 900 403.763 .01 2 74 80
i 900 403.784 .01 2 74 77
i 900 403.823 .01 2 74 74
i 900 403.864 .01 2 74 69
i 900 403.883 .01 2 74 66
i 900 403.905 .01 2 74 62
i 900 403.923 .01 2 74 59
i 900 403.944 .01 2 74 56
i 900 403.965 .01 2 74 52
i 900 403.988 .01 2 74 48
i 900 404.006 .01 2 74 45
i 900 404.046 .01 2 74 41
i 900 404.075 .01 3 74 57
i 900 404.108 .01 4 83 18
i 900 404.166 .01 2 74 44
i 900 404.226 .01 2 74 47
i 900 404.329 .01 2 74 50
i 900 404.349 .01 2 74 56
i 900 404.371 .01 2 74 63
i 900 404.389 .01 2 74 69
i 900 404.41  .01 2 74 75
i 900 404.429 .01 2 74 79
i 900 404.451 .01 2 74 82
i 900 404.49  .01 2 74 86
i 900 404.511 .01 2 74 89
i 900 404.55  .01 2 74 94
i 900 404.571 .01 2 74 97
i 900 404.615 .01 2 74 100
i 900 404.692 .01 2 74 95
i 900 404.712 .01 2 74 91
i 900 404.732 .01 2 74 88
i 900 404.772 .01 2 74 84
i 900 404.813 .01 2 74 80
i 900 404.836 .01 2 74 77
i 900 404.874 .01 2 74 73
i 900 404.916 .01 2 74 69
i 900 404.916 .01 4 74 110
i 900 404.949 .01 3 74 58
i 900 404.954 .01 2 74 66
i 900 405.075 .01 2 74 63
i 900 405.094 .01 2 74 60
i 900 405.137 .01 2 74 54
i 900 405.155 .01 2 74 50
i 900 405.176 .01 2 74 47
i 900 405.218 .01 2 74 43
i 900 405.355 .01 2 74 50
i 900 405.376 .01 2 74 58
i 900 405.395 .01 2 74 68
i 900 405.416 .01 2 74 77
i 900 405.439 .01 2 74 82
i 900 405.479 .01 2 74 85
i 900 405.54  .01 2 74 89
i 900 405.558 .01 2 74 92
i 900 405.558 .01 4 74 113
i 900 405.599 .01 2 74 95
i 900 405.639 .01 2 74 99
i 900 405.683 .01 2 74 102
i 900 405.741 .01 2 74 105
i 900 405.861 .01 2 74 99
i 900 405.882 .01 2 74 93
i 900 405.904 .01 2 74 88
i 900 405.922 .01 2 74 83
i 900 405.942 .01 2 74 80
i 900 405.959 .01 4 74 115
i 900 405.962 .01 2 74 76
i 900 405.968 .01 3 74 59
i 900 405.983 .01 2 74 72
i 900 406.024 .01 2 74 69
i 900 406.264 .01 2 74 65
i 900 406.285 .01 2 74 60
i 900 406.306 .01 2 74 56
i 900 406.326 .01 2 74 52
i 900 406.347 .01 2 74 48
i 900 406.387 .01 2 74 44
i 900 406.522 .01 4 74 117
i 900 406.547 .01 2 74 50
i 900 406.567 .01 2 74 56
i 900 406.586 .01 2 74 61
i 900 406.608 .01 2 74 65
i 900 406.627 .01 2 74 69
i 900 406.648 .01 2 74 72
i 900 406.842 .01 3 74 60
i 900 406.848 .01 2 74 75
i 900 406.868 .01 2 74 79
i 900 406.891 .01 2 74 84
i 900 406.909 .01 2 74 90
i 900 406.928 .01 2 74 94
i 900 406.949 .01 2 74 97
i 900 406.963 .01 4 74 118
i 900 406.99  .01 2 74 100
i 900 407.091 .01 2 74 96
i 900 407.11  .01 2 74 92
i 900 407.131 .01 2 74 89
i 900 407.15  .01 2 74 86
i 900 407.171 .01 2 74 83
i 900 407.212 .01 2 74 79
i 900 407.232 .01 2 74 76
i 900 407.291 .01 2 74 73
i 900 407.385 .01 4 74 119
i 900 407.393 .01 2 74 68
i 900 407.411 .01 2 74 64
i 900 407.434 .01 2 74 59
i 900 407.452 .01 2 74 55
i 900 407.474 .01 2 74 52
i 900 407.495 .01 2 74 49
i 900 407.535 .01 2 74 45
i 900 407.576 .01 2 74 41
i 900 407.616 .01 2 74 36
i 900 407.637 .01 2 74 33
i 900 407.716 .01 3 74 61
i 900 407.735 .01 2 74 39
i 900 407.757 .01 2 74 48
i 900 407.777 .01 2 74 57
i 900 407.797 .01 2 74 65
i 900 407.817 .01 2 74 72
i 900 407.837 .01 2 74 77
i 900 407.857 .01 2 74 81
i 900 407.899 .01 2 74 85
i 900 407.927 .01 4 74 121
i 900 407.978 .01 2 74 88
i 900 408.018 .01 2 74 91
i 900 408.058 .01 2 74 95
i 900 408.079 .01 2 74 99
i 900 408.119 .01 2 74 102
i 900 408.201 .01 2 74 97
i 900 408.219 .01 2 74 93
i 900 408.24  .01 2 74 89
i 900 408.258 .01 2 74 85
i 900 408.28  .01 2 74 82
i 900 408.312 .01 2 74 79
i 900 408.321 .01 2 74 76
i 900 408.349 .01 4 74 124
i 900 408.382 .01 2 74 73
i 900 408.443 .01 2 74 70
i 900 408.542 .01 2 74 67
i 900 408.586 .01 2 74 64
i 900 408.603 .01 2 74 61
i 900 408.622 .01 2 74 58
i 900 408.643 .01 2 74 54
i 900 408.665 .01 2 74 50
i 900 408.684 .01 2 74 47
i 900 408.692 .01 4 74 127
i 900 408.705 .01 2 74 44
i 900 408.735 .01 3 74 62
i 900 408.865 .01 2 74 48
i 900 408.888 .01 2 74 54
i 900 408.905 .01 2 74 59
i 900 408.926 .01 2 74 64
i 900 408.944 .01 2 74 68
i 900 408.967 .01 2 74 73
i 900 408.985 .01 2 74 77
i 900 409.007 .01 2 74 81
i 900 409.046 .01 2 74 84
i 900 409.105 .01 2 74 87
i 900 409.126 .01 2 74 90
i 900 409.165 .01 2 74 95
i 900 409.188 .01 2 74 98
i 900 409.206 .01 2 74 102
i 900 409.227 .01 2 74 105
i 900 409.249 .01 2 74 108
i 900 409.408 .01 2 74 103
i 900 409.431 .01 2 74 100
i 900 409.45  .01 2 74 96
i 900 409.467 .01 4 81 99
i 900 409.469 .01 2 74 92
i 900 409.486 .01 4 81 103
i 900 409.489 .01 2 74 88
i 900 409.507 .01 4 81 107
i 900 409.528 .01 4 81 111
i 900 409.531 .01 2 74 85
i 900 409.548 .01 4 81 116
i 900 409.568 .01 4 81 120
i 900 409.588 .01 4 81 124
i 900 409.607 .01 4 81 127
i 900 409.609 .01 3 74 63
i 900 409.614 .01 2 74 82
i 900 409.693 .01 2 74 79
i 900 409.734 .01 2 74 76
i 900 409.774 .01 2 74 73
i 900 409.817 .01 2 74 69
i 900 409.835 .01 2 74 66
i 900 409.854 .01 2 74 63
i 900 409.872 .01 2 74 59
i 900 409.894 .01 2 74 55
i 900 409.915 .01 2 74 52
i 900 409.933 .01 2 74 48
i 900 409.956 .01 2 74 45
i 900 409.995 .01 2 74 41
i 900 410.096 .01 2 74 46
i 900 410.116 .01 2 74 53
i 900 410.137 .01 2 74 60
i 900 410.156 .01 2 74 67
i 900 410.173 .01 2 74 72
i 900 410.198 .01 2 74 76
i 900 410.217 .01 2 74 81
i 900 410.236 .01 2 74 84
i 900 410.256 .01 2 74 87
i 900 410.278 .01 2 74 90
i 900 410.29  .01 4 80 51
i 900 410.309 .01 4 80 48
i 900 410.317 .01 2 74 93
i 900 410.33  .01 4 80 45
i 900 410.358 .01 2 74 96
i 900 410.37  .01 4 80 41
i 900 410.376 .01 2 74 99
i 900 410.418 .01 2 74 105
i 900 410.457 .01 2 74 108
i 900 410.483 .01 3 74 64
i 900 410.559 .01 2 74 104
i 900 410.582 .01 2 74 99
i 900 410.601 .01 2 74 95
i 900 410.621 .01 2 74 91
i 900 410.642 .01 2 74 88
i 900 410.662 .01 2 74 85
i 900 410.681 .01 2 74 82
i 900 410.741 .01 2 74 79
i 900 410.842 .01 2 74 76
i 900 410.982 .01 2 74 72
i 900 411.024 .01 2 74 66
i 900 411.047 .01 2 74 63
i 900 411.065 .01 2 74 59
i 900 411.085 .01 2 74 56
i 900 411.127 .01 2 74 52
i 900 411.206 .01 2 74 58
i 900 411.226 .01 2 74 65
i 900 411.246 .01 2 74 76
i 900 411.268 .01 2 74 86
i 900 411.286 .01 2 74 93
i 900 411.308 .01 2 74 96
i 900 411.467 .01 2 74 90
i 900 411.485 .01 2 74 84
i 900 411.502 .01 3 74 65
i 900 411.508 .01 2 74 76
i 900 411.528 .01 2 74 69
i 900 411.551 .01 2 74 63
i 900 411.568 .01 2 74 59
i 900 411.61  .01 2 74 56
i 900 411.77  .01 2 74 60
i 900 411.791 .01 2 74 67
i 900 411.814 .01 2 74 75
i 900 411.831 .01 2 74 83
i 900 411.852 .01 2 74 88
i 900 411.87  .01 2 74 91
i 900 412.031 .01 2 74 87
i 900 412.052 .01 2 74 81
i 900 412.071 .01 2 74 74
i 900 412.093 .01 2 74 65
i 900 412.114 .01 2 74 57
i 900 412.135 .01 2 74 52
i 900 412.155 .01 2 74 47
i 900 412.195 .01 2 74 44
i 900 412.296 .01 3 74 66
i 900 412.357 .01 2 74 50
i 900 412.376 .01 2 74 58
i 900 412.395 .01 2 74 66
i 900 412.416 .01 2 74 75
i 900 412.437 .01 2 74 83
i 900 412.456 .01 2 74 88
i 900 412.478 .01 2 74 91
i 900 412.518 .01 4 80 43
i 900 412.618 .01 2 74 94
i 900 412.658 .01 2 74 97
i 900 412.699 .01 2 74 100
i 900 412.779 .01 2 74 96
i 900 412.801 .01 2 74 92
i 900 412.818 .01 2 74 87
i 900 412.819 .01 4 80 46
i 900 412.838 .01 2 74 82
i 900 412.859 .01 2 74 77
i 900 412.881 .01 2 74 73
i 900 412.899 .01 2 74 69
i 900 412.92  .01 2 74 66
i 900 412.943 .01 4 80 49
i 900 412.962 .01 2 74 63
i 900 413.02  .01 4 80 52
i 900 413.024 .01 3 74 65
i 900 413.121 .01 4 80 55
i 900 413.219 .01 4 80 58
i 900 413.324 .01 2 74 59
i 900 413.347 .01 2 74 55
i 900 413.364 .01 2 74 50
i 900 413.385 .01 2 74 45
i 900 413.402 .01 4 80 61
i 900 413.403 .01 2 74 42
i 900 413.427 .01 2 74 38
i 900 413.444 .01 2 74 35
i 900 413.508 .01 2 74 32
i 900 413.565 .01 2 74 35
i 900 413.586 .01 2 74 39
i 900 413.605 .01 2 74 46
i 900 413.626 .01 2 74 53
i 900 413.647 .01 2 74 57
i 900 413.666 .01 2 74 60
i 900 413.688 .01 2 74 63
i 900 413.707 .01 2 74 66
i 900 413.728 .01 2 74 69
i 900 413.752 .01 3 74 64
i 900 413.786 .01 2 74 72
i 900 413.888 .01 2 74 68
i 900 413.909 .01 2 74 63
i 900 413.927 .01 2 74 56
i 900 413.948 .01 2 74 48
i 900 413.968 .01 2 74 43
i 900 413.99  .01 2 74 40
i 900 414.15  .01 2 74 48
i 900 414.172 .01 2 74 57
i 900 414.192 .01 2 74 65
i 900 414.212 .01 2 74 70
i 900 414.232 .01 2 74 73
i 900 414.375 .01 2 74 69
i 900 414.393 .01 2 74 63
i 900 414.412 .01 2 74 55
i 900 414.433 .01 2 74 46
i 900 414.454 .01 2 74 41
i 900 414.474 .01 2 74 36
i 900 414.48  .01 3 74 63
i 900 414.615 .01 2 74 39
i 900 414.633 .01 2 74 42
i 900 414.655 .01 2 74 49
i 900 414.675 .01 2 74 59
i 900 414.695 .01 2 74 70
i 900 414.717 .01 2 74 81
i 900 414.735 .01 2 74 87
i 900 414.775 .01 2 74 90
i 900 414.956 .01 2 74 85
i 900 414.976 .01 2 74 82
i 900 414.996 .01 2 74 78
i 900 415.018 .01 2 74 74
i 900 415.035 .01 2 74 70
i 900 415.057 .01 2 74 66
i 900 415.077 .01 2 74 63
i 900 415.098 .01 2 74 59
i 900 415.119 .01 2 74 56
i 900 415.158 .01 2 74 52
i 900 415.177 .01 2 74 49
i 900 415.209 .01 3 74 62
i 900 415.217 .01 2 74 45
i 900 415.258 .01 2 74 40
i 900 415.338 .01 2 74 37
i 900 415.681 .01 2 74 42
i 900 415.687 .01 4 75 3
i 900 415.7   .01 2 74 46
i 900 415.721 .01 2 74 52
i 900 415.74  .01 2 74 58
i 900 415.747 .01 4 75 7
i 900 415.76  .01 2 74 63
i 900 415.78  .01 2 74 67
i 900 415.807 .01 4 75 10
i 900 415.82  .01 2 74 70
i 900 415.888 .01 4 75 13
i 900 415.902 .01 2 74 73
i 900 415.937 .01 3 74 61
i 900 416.006 .01 4 75 16
i 900 416.023 .01 2 74 69
i 900 416.043 .01 2 74 62
i 900 416.062 .01 2 74 55
i 900 416.084 .01 2 74 49
i 900 416.103 .01 2 74 44
i 900 416.122 .01 2 74 40
i 900 416.143 .01 2 74 36
i 900 416.162 .01 2 74 32
i 900 416.183 .01 2 74 28
i 900 416.204 .01 2 74 24
i 900 416.306 .01 2 74 28
i 900 416.325 .01 2 74 35
i 900 416.344 .01 2 74 42
i 900 416.365 .01 2 74 49
i 900 416.386 .01 2 74 56
i 900 416.405 .01 2 74 63
i 900 416.426 .01 2 74 69
i 900 416.445 .01 2 74 72
i 900 416.547 .01 2 74 69
i 900 416.568 .01 2 74 61
i 900 416.588 .01 2 74 52
i 900 416.607 .01 2 74 42
i 900 416.628 .01 2 74 35
i 900 416.649 .01 2 74 30
i 900 416.665 .01 3 74 60
i 900 416.67  .01 2 74 26
i 900 416.69  .01 2 74 22
i 900 416.71  .01 2 74 19
i 900 416.75  .01 2 74 16
i 900 416.773 .01 4 75 19
i 900 416.81  .01 2 74 13
i 900 416.83  .01 4 75 23
i 900 416.852 .01 2 74 10
i 900 416.889 .01 2 74 6
i 900 416.892 .01 4 75 27
i 900 416.931 .01 2 74 3
i 900 416.932 .01 4 75 30
i 900 416.991 .01 2 74 0
i 900 417.051 .01 2 74 3
i 900 417.073 .01 2 74 9
i 900 417.093 .01 2 74 18
i 900 417.114 .01 2 74 26
i 900 417.133 .01 2 74 34
i 900 417.155 .01 2 74 42
i 900 417.173 .01 2 74 49
i 900 417.194 .01 2 74 57
i 900 417.213 .01 2 74 64
i 900 417.235 .01 2 74 72
i 900 417.253 .01 2 74 76
i 900 417.274 .01 2 74 81
i 900 417.314 .01 2 74 86
i 900 417.335 .01 2 74 89
i 900 417.354 .01 2 74 92
i 900 417.376 .01 2 74 96
i 900 417.393 .01 3 74 59
i 900 417.394 .01 2 74 100
i 900 417.416 .01 2 74 103
i 900 417.556 .01 2 74 100
i 900 417.576 .01 2 74 93
i 900 417.598 .01 2 74 86
i 900 417.62  .01 2 74 79
i 900 417.638 .01 2 74 74
i 900 417.656 .01 2 74 70
i 900 417.676 .01 2 74 67
i 900 417.696 .01 2 74 63
i 900 417.717 .01 2 74 59
i 900 417.738 .01 2 74 55
i 900 417.757 .01 2 74 52
i 900 417.858 .01 2 74 49
i 900 417.918 .01 2 74 46
i 900 417.959 .01 2 74 41
i 900 417.978 .01 2 74 37
i 900 417.999 .01 2 74 34
i 900 418.041 .01 2 74 30
i 900 418.121 .01 3 74 58
i 900 418.24  .01 2 74 33
i 900 418.261 .01 2 74 37
i 900 418.283 .01 2 74 41
i 900 418.304 .01 2 74 45
i 900 418.323 .01 2 74 49
i 900 418.342 .01 2 74 53
i 900 418.363 .01 2 74 56
i 900 418.382 .01 2 74 59
i 900 418.422 .01 2 74 62
i 900 418.478 .01 4 75 29
i 900 418.524 .01 2 74 65
i 900 418.543 .01 2 74 68
i 900 418.564 .01 2 74 71
i 900 418.607 .01 2 74 74
i 900 418.659 .01 4 75 26
i 900 418.727 .01 2 74 70
i 900 418.746 .01 2 74 67
i 900 418.761 .01 4 75 23
i 900 418.768 .01 2 74 63
i 900 418.785 .01 2 74 59
i 900 418.807 .01 2 74 54
i 900 418.825 .01 2 74 48
i 900 418.847 .01 2 74 43
i 900 418.849 .01 3 74 57
i 900 418.869 .01 2 74 37
i 900 418.88  .01 4 75 20
i 900 418.888 .01 2 74 33
i 900 418.909 .01 2 74 30
i 900 419.02  .01 4 75 17
i 900 419.132 .01 2 74 35
i 900 419.153 .01 2 74 41
i 900 419.172 .01 2 74 48
i 900 419.194 .01 2 74 55
i 900 419.212 .01 2 74 61
i 900 419.232 .01 2 74 67
i 900 419.252 .01 2 74 73
i 900 419.273 .01 2 74 79
i 900 419.293 .01 2 74 82
i 900 419.374 .01 2 74 86
i 900 419.397 .01 2 74 89
i 900 419.435 .01 2 74 93
i 900 419.556 .01 2 74 86
i 900 419.575 .01 2 74 81
i 900 419.577 .01 3 74 56
i 900 419.597 .01 2 74 75
i 900 419.615 .01 2 74 69
i 900 419.636 .01 2 74 63
i 900 419.656 .01 2 74 57
i 900 419.677 .01 2 74 51
i 900 419.695 .01 2 74 46
i 900 419.717 .01 2 74 43
i 900 419.722 .01 4 75 16
i 900 419.736 .01 2 74 39
i 900 419.757 .01 2 74 36
i 900 419.778 .01 2 74 33
i 900 419.797 .01 2 74 30
i 900 419.837 .01 2 74 27
i 900 419.855 .01 4 74 125
i 900 419.959 .01 2 74 31
i 900 419.999 .01 2 74 36
i 900 420.018 .01 2 74 40
i 900 420.058 .01 2 74 43
i 900 420.096 .01 4 74 122
i 900 420.105 .01 4 75 13
i 900 420.161 .01 2 74 46
i 900 420.216 .01 4 74 119
i 900 420.218 .01 2 74 50
i 900 420.24  .01 2 74 54
i 900 420.261 .01 2 74 60
i 900 420.28  .01 2 74 67
i 900 420.302 .01 2 74 76
i 900 420.306 .01 3 74 55
i 900 420.32  .01 2 74 81
i 900 420.36  .01 2 74 84
i 900 420.377 .01 4 74 116
i 900 420.437 .01 4 74 113
i 900 420.519 .01 2 74 81
i 900 420.537 .01 4 74 109
i 900 420.541 .01 2 74 75
i 900 420.562 .01 2 74 68
i 900 420.581 .01 2 74 61
i 900 420.602 .01 2 74 56
i 900 420.643 .01 2 74 53
i 900 420.719 .01 4 74 106
i 900 420.763 .01 2 74 56
i 900 420.781 .01 4 74 103
i 900 420.784 .01 2 74 62
i 900 420.803 .01 2 74 67
i 900 420.825 .01 2 74 73
i 900 420.843 .01 2 74 79
i 900 420.865 .01 2 74 83
i 900 420.883 .01 2 74 87
i 900 420.925 .01 2 74 90
i 900 421.034 .01 3 74 54
i 900 421.188 .01 2 74 93
i 900 421.268 .01 2 74 96
i 900 421.383 .01 4 74 99
i 900 421.388 .01 2 74 90
i 900 421.41  .01 2 74 86
i 900 421.429 .01 2 74 80
i 900 421.443 .01 4 74 96
i 900 421.45  .01 2 74 72
i 900 421.471 .01 2 74 65
i 900 421.491 .01 2 74 59
i 900 421.512 .01 2 74 56
i 900 421.655 .01 3 74 53
i 900 421.747 .01 2 83 47
i 900 421.944 .01 4 74 94
i 900 422.091 .01 2 74 52
i 900 422.132 .01 2 74 56
i 900 422.15  .01 2 74 59
i 900 422.184 .01 2 83 48
i 900 422.192 .01 2 74 62
i 900 422.372 .01 2 74 65
i 900 422.446 .01 4 74 91
i 900 422.529 .01 3 74 54
i 900 422.655 .01 2 74 68
i 900 422.767 .01 2 83 50
i 900 422.888 .01 4 74 88
i 900 422.979 .01 2 74 71
i 900 423.178 .01 2 74 74
i 900 423.257 .01 3 74 55
i 900 423.33  .01 4 74 85
i 900 423.349 .01 2 83 52
i 900 423.48  .01 2 74 77
i 900 423.62  .01 2 74 80
i 900 423.692 .01 4 74 82
i 900 423.883 .01 2 74 84
i 900 423.932 .01 2 83 54
i 900 423.944 .01 2 74 87
i 900 424.093 .01 4 74 79
i 900 424.107 .01 2 74 90
i 900 424.131 .01 3 74 56
i 900 424.165 .01 2 74 93
i 900 424.244 .01 2 74 96
i 900 424.306 .01 2 74 99
i 900 424.386 .01 2 74 102
i 900 424.433 .01 4 74 76
i 900 424.486 .01 2 74 105
i 900 424.568 .01 2 74 108
i 900 424.66  .01 2 83 56
i 900 424.812 .01 4 83 19
i 900 424.855 .01 4 74 74
i 900 424.859 .01 3 74 57
i 900 424.972 .01 2 74 107
i 900 425.012 .01 2 74 103
i 900 425.035 .01 2 74 100
i 900 425.074 .01 2 74 97
i 900 425.153 .01 4 83 22
i 900 425.234 .01 2 74 94
i 900 425.243 .01 2 83 58
i 900 425.279 .01 2 74 91
i 900 425.317 .01 2 74 88
i 900 425.36  .01 2 74 85
i 900 425.438 .01 4 74 72
i 900 425.474 .01 4 83 25
i 900 425.517 .01 2 74 82
i 900 425.587 .01 3 74 58
i 900 425.602 .01 2 74 78
i 900 425.641 .01 2 74 75
i 900 425.744 .01 2 74 72
i 900 425.802 .01 2 74 69
i 900 425.825 .01 2 83 60
i 900 425.843 .01 2 74 66
i 900 425.883 .01 2 74 63
i 900 425.895 .01 4 83 28
i 900 425.902 .01 4 74 69
i 900 425.904 .01 2 74 60
i 900 425.943 .01 2 74 57
i 900 426.003 .01 2 74 54
i 900 426.105 .01 2 74 51
i 900 426.165 .01 2 74 48
i 900 426.226 .01 2 74 45
i 900 426.376 .01 4 83 30
i 900 426.408 .01 2 74 51
i 900 426.408 .01 2 83 62
i 900 426.427 .01 2 74 56
i 900 426.446 .01 2 74 60
i 900 426.461 .01 3 74 59
i 900 426.467 .01 2 74 64
i 900 426.484 .01 2 74 67
i 900 426.502 .01 4 74 66
i 900 426.511 .01 2 74 70
i 900 426.528 .01 2 74 73
i 900 426.567 .01 2 74 77
i 900 426.587 .01 2 74 80
i 900 426.627 .01 2 74 85
i 900 426.648 .01 2 74 88
i 900 426.688 .01 2 74 93
i 900 426.728 .01 2 74 97
i 900 426.789 .01 2 74 101
i 900 426.944 .01 4 74 64
i 900 426.99  .01 2 83 64
i 900 427.071 .01 2 74 98
i 900 427.189 .01 3 74 60
i 900 427.193 .01 2 74 95
i 900 427.295 .01 2 74 92
i 900 427.355 .01 2 74 89
i 900 427.417 .01 2 74 86
i 900 427.427 .01 2 83 65
i 900 427.505 .01 4 83 29
i 900 427.52  .01 2 74 83
i 900 427.576 .01 2 74 80
i 900 427.619 .01 2 74 77
i 900 427.658 .01 2 74 73
i 900 427.699 .01 2 74 70
i 900 427.741 .01 2 74 66
i 900 427.779 .01 2 74 63
i 900 427.787 .01 4 74 62
i 900 427.823 .01 2 74 60
i 900 427.863 .01 4 83 26
i 900 427.881 .01 2 74 56
i 900 427.942 .01 2 74 52
i 900 427.962 .01 2 74 49
i 900 428.01  .01 2 83 67
i 900 428.04  .01 2 74 46
i 900 428.063 .01 3 74 61
i 900 428.183 .01 2 74 51
i 900 428.204 .01 2 74 54
i 900 428.244 .01 2 74 59
i 900 428.284 .01 2 74 62
i 900 428.365 .01 2 74 65
i 900 428.41  .01 4 74 59
i 900 428.467 .01 2 74 69
i 900 428.508 .01 2 74 72
i 900 428.547 .01 2 74 76
i 900 428.586 .01 2 74 80
i 900 428.592 .01 2 83 69
i 900 428.628 .01 2 74 83
i 900 428.668 .01 2 74 86
i 900 428.709 .01 2 74 89
i 900 428.749 .01 2 74 92
i 900 428.789 .01 2 74 95
i 900 428.791 .01 3 74 62
i 900 428.849 .01 2 74 99
i 900 428.892 .01 4 74 57
i 900 428.909 .01 2 74 102
i 900 428.949 .01 2 74 105
i 900 429.011 .01 2 74 109
i 900 429.058 .01 4 77 70
i 900 429.098 .01 4 77 75
i 900 429.175 .01 2 83 71
i 900 429.178 .01 4 77 78
i 900 429.272 .01 2 74 105
i 900 429.292 .01 2 74 102
i 900 429.312 .01 2 74 99
i 900 429.332 .01 2 74 96
i 900 429.372 .01 2 74 92
i 900 429.513 .01 2 74 89
i 900 429.519 .01 3 74 63
i 900 429.613 .01 2 74 86
i 900 429.656 .01 2 74 83
i 900 429.693 .01 2 74 80
i 900 429.734 .01 2 74 76
i 900 429.757 .01 2 83 73
i 900 429.774 .01 2 74 73
i 900 429.834 .01 2 74 69
i 900 429.875 .01 2 74 66
i 900 429.935 .01 4 74 55
i 900 430.116 .01 2 74 69
i 900 430.158 .01 2 74 73
i 900 430.194 .01 2 83 74
i 900 430.198 .01 2 74 76
i 900 430.217 .01 2 74 79
i 900 430.278 .01 2 74 82
i 900 430.337 .01 2 74 86
i 900 430.377 .01 2 74 89
i 900 430.377 .01 4 74 52
i 900 430.393 .01 3 74 64
i 900 430.437 .01 2 74 92
i 900 430.479 .01 2 74 95
i 900 430.54  .01 2 74 98
i 900 430.559 .01 4 74 49
i 900 430.721 .01 2 74 95
i 900 430.762 .01 2 74 92
i 900 430.783 .01 2 74 89
i 900 430.824 .01 2 74 86
i 900 430.843 .01 2 74 83
i 900 430.883 .01 2 74 79
i 900 430.904 .01 2 74 76
i 900 430.946 .01 2 74 73
i 900 431.005 .01 2 74 70
i 900 431.071 .01 3 74 65
i 900 431.104 .01 2 74 74
i 900 431.124 .01 2 74 79
i 900 431.144 .01 2 74 83
i 900 431.166 .01 2 74 87
i 900 431.184 .01 2 74 90
i 900 431.226 .01 2 74 94
i 900 431.266 .01 2 74 99
i 900 431.304 .01 2 74 102
i 900 431.325 .01 2 74 105
i 900 431.365 .01 2 74 109
i 900 431.427 .01 2 74 112
i 900 431.528 .01 2 74 109
i 900 431.547 .01 2 74 104
i 900 431.568 .01 2 74 98
i 900 431.588 .01 2 74 92
i 900 431.608 .01 2 74 88
i 900 431.631 .01 2 74 83
i 900 431.648 .01 2 74 79
i 900 431.656 .01 4 74 73
i 900 431.667 .01 2 74 75
i 900 431.689 .01 2 74 72
i 900 431.945 .01 3 74 64
i 900 432.01  .01 2 74 79
i 900 432.03  .01 2 74 84
i 900 432.05  .01 2 74 88
i 900 432.069 .01 2 74 91
i 900 432.109 .01 2 74 95
i 900 432.291 .01 2 74 98
i 900 432.334 .01 2 74 101
i 900 432.358 .01 4 74 76
i 900 432.374 .01 2 74 104
i 900 432.554 .01 2 74 101
i 900 432.575 .01 2 74 98
i 900 432.592 .01 2 74 95
i 900 432.635 .01 2 74 90
i 900 432.673 .01 3 74 63
i 900 432.675 .01 2 74 86
i 900 432.715 .01 2 74 83
i 900 432.756 .01 2 74 80
i 900 432.817 .01 2 74 76
i 900 432.857 .01 2 74 71
i 900 432.897 .01 2 74 67
i 900 432.957 .01 2 74 64
i 900 433.04  .01 4 74 77
i 900 433.077 .01 2 74 60
i 900 433.141 .01 2 74 56
i 900 433.159 .01 2 74 53
i 900 433.181 .01 2 74 50
i 900 433.219 .01 2 74 46
i 900 433.361 .01 2 74 52
i 900 433.382 .01 2 74 59
i 900 433.401 .01 3 74 62
i 900 433.403 .01 2 74 66
i 900 433.423 .01 2 74 72
i 900 433.44  .01 2 74 77
i 900 433.466 .01 2 74 82
i 900 433.483 .01 2 74 85
i 900 433.503 .01 2 74 88
i 900 433.523 .01 2 74 91
i 900 433.563 .01 2 74 95
i 900 433.602 .01 4 74 80
i 900 433.605 .01 2 74 99
i 900 433.643 .01 2 74 104
i 900 433.684 .01 2 74 108
i 900 433.724 .01 2 74 112
i 900 433.825 .01 2 74 109
i 900 433.844 .01 2 74 106
i 900 433.865 .01 2 74 102
i 900 433.886 .01 2 74 99
i 900 433.908 .01 2 74 96
i 900 433.925 .01 2 74 93
i 900 433.945 .01 2 74 90
i 900 433.963 .01 2 74 87
i 900 433.983 .01 4 74 83
i 900 434.005 .01 2 74 83
i 900 434.065 .01 2 74 80
i 900 434.226 .01 2 74 77
i 900 434.264 .01 2 74 74
i 900 434.275 .01 3 74 61
i 900 434.285 .01 4 74 86
i 900 434.318 .01 2 74 70
i 900 434.327 .01 2 74 67
i 900 434.347 .01 2 74 63
i 900 434.366 .01 2 74 60
i 900 434.404 .01 2 74 56
i 900 434.426 .01 2 74 53
i 900 434.466 .01 2 74 49
i 900 434.569 .01 2 74 52
i 900 434.588 .01 2 74 56
i 900 434.607 .01 2 74 63
i 900 434.63  .01 2 74 69
i 900 434.648 .01 2 74 74
i 900 434.668 .01 2 74 78
i 900 434.709 .01 2 74 81
i 900 434.727 .01 4 74 89
i 900 434.851 .01 2 74 84
i 900 434.871 .01 2 74 87
i 900 434.892 .01 2 74 91
i 900 434.912 .01 2 74 95
i 900 434.933 .01 2 74 98
i 900 434.973 .01 2 74 101
i 900 435.003 .01 3 74 60
i 900 435.033 .01 2 74 105
i 900 435.155 .01 2 74 99
i 900 435.175 .01 2 74 93
i 900 435.194 .01 2 74 88
i 900 435.215 .01 2 74 83
i 900 435.235 .01 2 74 80
i 900 435.249 .01 4 74 92
i 900 435.255 .01 2 74 76
i 900 435.295 .01 2 74 73
i 900 435.457 .01 2 74 69
i 900 435.478 .01 2 74 64
i 900 435.499 .01 2 74 59
i 900 435.522 .01 2 74 56
i 900 435.558 .01 2 74 52
i 900 435.599 .01 2 74 48
i 900 435.631 .01 4 74 95
i 900 435.699 .01 2 74 54
i 900 435.721 .01 2 74 60
i 900 435.732 .01 3 74 59
i 900 435.739 .01 2 74 69
i 900 435.761 .01 2 74 79
i 900 435.781 .01 2 74 86
i 900 435.8   .01 2 74 91
i 900 435.81  .01 4 74 98
i 900 435.823 .01 2 74 95
i 900 435.841 .01 2 74 98
i 900 435.86  .01 2 74 102
i 900 435.881 .01 2 74 105
i 900 435.921 .01 2 74 109
i 900 435.942 .01 2 74 112
i 900 435.96  .01 2 74 115
i 900 436.001 .01 2 74 120
i 900 436.183 .01 2 74 117
i 900 436.205 .01 2 74 111
i 900 436.226 .01 2 74 106
i 900 436.246 .01 2 74 101
i 900 436.266 .01 2 74 95
i 900 436.287 .01 2 74 90
i 900 436.306 .01 2 74 86
i 900 436.326 .01 2 74 83
i 900 436.366 .01 2 74 80
i 900 436.418 .01 4 77 96
i 900 436.605 .01 3 74 58
i 900 436.63  .01 2 74 77
i 900 436.649 .01 2 74 74
i 900 436.668 .01 2 74 69
i 900 436.69  .01 2 74 63
i 900 436.709 .01 2 74 56
i 900 436.729 .01 2 74 52
i 900 436.75  .01 2 74 49
i 900 436.789 .01 2 74 46
i 900 436.889 .01 2 74 52
i 900 436.9   .01 4 77 94
i 900 436.91  .01 2 74 56
i 900 436.931 .01 2 74 62
i 900 436.951 .01 2 74 67
i 900 436.971 .01 2 74 72
i 900 436.991 .01 2 74 76
i 900 437.001 .01 4 77 91
i 900 437.011 .01 2 74 80
i 900 437.03  .01 2 74 83
i 900 437.113 .01 2 74 86
i 900 437.151 .01 2 74 89
i 900 437.16  .01 4 77 88
i 900 437.171 .01 2 74 92
i 900 437.19  .01 2 74 96
i 900 437.212 .01 2 74 100
i 900 437.232 .01 2 74 103
i 900 437.274 .01 2 74 106
i 900 437.281 .01 4 77 85
i 900 437.334 .01 3 74 57
i 900 437.38  .01 4 77 82
i 900 437.417 .01 4 74 100
i 900 437.434 .01 2 74 103
i 900 437.442 .01 4 77 79
i 900 437.454 .01 2 74 99
i 900 437.476 .01 2 74 94
i 900 437.483 .01 4 77 76
i 900 437.496 .01 2 74 89
i 900 437.518 .01 2 74 84
i 900 437.537 .01 2 74 78
i 900 437.557 .01 2 74 73
i 900 437.576 .01 2 74 69
i 900 437.597 .01 2 74 66
i 900 437.717 .01 2 74 63
i 900 437.757 .01 2 74 59
i 900 437.779 .01 2 74 56
i 900 437.8   .01 2 74 53
i 900 437.82  .01 2 74 49
i 900 437.843 .01 2 74 45
i 900 437.859 .01 4 74 103
i 900 437.88  .01 2 74 41
i 900 438.001 .01 2 74 45
i 900 438.022 .01 2 74 53
i 900 438.042 .01 2 74 63
i 900 438.062 .01 3 74 56
i 900 438.064 .01 2 74 71
i 900 438.084 .01 2 74 78
i 900 438.102 .01 2 74 85
i 900 438.12  .01 4 74 106
i 900 438.122 .01 2 74 90
i 900 438.143 .01 2 74 94
i 900 438.164 .01 2 74 97
i 900 438.182 .01 2 74 100
i 900 438.2   .01 2 74 103
i 900 438.244 .01 2 74 108
i 900 438.283 .01 2 74 113
i 900 438.323 .01 2 74 117
i 900 438.344 .01 2 74 120
i 900 438.385 .01 2 74 124
i 900 438.505 .01 2 74 121
i 900 438.525 .01 2 74 118
i 900 438.526 .01 4 77 75
i 900 438.545 .01 2 74 113
i 900 438.565 .01 2 74 108
i 900 438.585 .01 2 74 103
i 900 438.605 .01 2 74 100
i 900 438.624 .01 2 74 97
i 900 438.661 .01 4 74 108
i 900 438.668 .01 2 74 93
i 900 438.688 .01 4 77 72
i 900 438.705 .01 2 74 90
i 900 438.786 .01 2 74 87
i 900 438.927 .01 4 77 69
i 900 438.935 .01 3 74 55
i 900 438.967 .01 2 74 84
i 900 439.008 .01 2 74 79
i 900 439.028 .01 2 74 73
i 900 439.051 .01 2 74 68
i 900 439.068 .01 2 74 64
i 900 439.128 .01 2 74 61
i 900 439.249 .01 2 74 67
i 900 439.269 .01 2 74 70
i 900 439.289 .01 2 74 73
i 900 439.33  .01 2 74 79
i 900 439.349 .01 2 74 82
i 900 439.389 .01 2 74 87
i 900 439.409 .01 2 74 90
i 900 439.449 .01 2 74 94
i 900 439.493 .01 2 74 97
i 900 439.53  .01 2 74 101
i 900 439.664 .01 3 74 54
i 900 439.732 .01 2 74 95
i 900 439.751 .01 2 74 90
i 900 439.772 .01 2 74 85
i 900 439.792 .01 2 74 81
i 900 439.815 .01 2 74 76
i 900 439.843 .01 4 83 22
i 900 439.854 .01 2 74 71
i 900 439.897 .01 2 74 68
i 900 440.098 .01 2 74 64
i 900 440.12  .01 2 74 60
i 900 440.125 .01 4 83 19
i 900 440.141 .01 2 74 56
i 900 440.16  .01 2 74 53
i 900 440.181 .01 2 74 50
i 900 440.221 .01 2 74 47
i 900 440.361 .01 2 74 53
i 900 440.382 .01 2 74 61
i 900 440.392 .01 3 74 53
i 900 440.403 .01 2 74 68
i 900 440.422 .01 2 74 73
i 900 440.444 .01 2 74 76
i 900 440.483 .01 2 74 80
i 900 440.524 .01 2 74 84
i 900 440.562 .01 2 74 89
i 900 440.603 .01 2 74 93
i 900 440.643 .01 2 74 98
i 900 440.683 .01 2 74 102
i 900 440.724 .01 2 74 105
i 900 440.864 .01 2 74 102
i 900 440.885 .01 2 74 98
i 900 440.904 .01 2 74 93
i 900 440.925 .01 2 74 90
i 900 440.944 .01 2 74 87
i 900 441.005 .01 2 74 83
i 900 441.045 .01 2 74 80
i 900 441.065 .01 2 74 77
i 900 441.104 .01 2 74 74
i 900 441.12  .01 3 74 54
i 900 441.145 .01 2 74 69
i 900 441.165 .01 2 74 66
i 900 441.187 .01 2 74 62
i 900 441.205 .01 2 74 59
i 900 441.226 .01 2 74 56
i 900 441.246 .01 2 74 52
i 900 441.269 .01 2 74 48
i 900 441.287 .01 2 74 45
i 900 441.327 .01 2 74 41
i 900 441.389 .01 4 83 18
i 900 441.448 .01 2 74 44
i 900 441.507 .01 2 74 47
i 900 441.61  .01 2 74 50
i 900 441.631 .01 2 74 56
i 900 441.653 .01 2 74 63
i 900 441.671 .01 2 74 69
i 900 441.692 .01 2 74 75
i 900 441.702 .01 3 74 55
i 900 441.711 .01 2 74 79
i 900 441.733 .01 2 74 82
i 900 441.772 .01 2 74 86
i 900 441.792 .01 2 74 89
i 900 441.831 .01 2 74 94
i 900 441.853 .01 2 74 97
i 900 441.897 .01 2 74 100
i 900 441.973 .01 2 74 95
i 900 441.994 .01 2 74 91
i 900 442.013 .01 2 74 88
i 900 442.053 .01 2 74 84
i 900 442.094 .01 2 74 80
i 900 442.118 .01 2 74 77
i 900 442.155 .01 2 74 73
i 900 442.198 .01 2 74 69
i 900 442.198 .01 4 74 110
i 900 442.235 .01 2 74 66
i 900 442.357 .01 2 74 63
i 900 442.376 .01 2 74 60
i 900 442.418 .01 2 74 54
i 900 442.431 .01 3 74 56
i 900 442.437 .01 2 74 50
i 900 442.457 .01 2 74 47
i 900 442.5   .01 2 74 43
i 900 442.637 .01 2 74 50
i 900 442.658 .01 2 74 58
i 900 442.677 .01 2 74 68
i 900 442.698 .01 2 74 77
i 900 442.721 .01 2 74 82
i 900 442.761 .01 2 74 85
i 900 442.821 .01 2 74 89
i 900 442.84  .01 2 74 92
i 900 442.84  .01 4 74 113
i 900 442.881 .01 2 74 95
i 900 442.921 .01 2 74 99
i 900 442.965 .01 2 74 102
i 900 443.013 .01 3 74 57
i 900 443.023 .01 2 74 105
i 900 443.143 .01 2 74 99
i 900 443.164 .01 2 74 93
i 900 443.185 .01 2 74 88
i 900 443.204 .01 2 74 83
i 900 443.223 .01 2 74 80
i 900 443.24  .01 4 74 115
i 900 443.244 .01 2 74 76
i 900 443.264 .01 2 74 72
i 900 443.306 .01 2 74 69
i 900 443.546 .01 2 74 65
i 900 443.567 .01 2 74 60
i 900 443.587 .01 2 74 56
i 900 443.596 .01 3 74 58
i 900 443.608 .01 2 74 52
i 900 443.628 .01 2 74 48
i 900 443.668 .01 2 74 44
i 900 443.803 .01 4 74 117
i 900 443.829 .01 2 74 50
i 900 443.848 .01 2 74 56
i 900 443.868 .01 2 74 61
i 900 443.889 .01 2 74 65
i 900 443.909 .01 2 74 69
i 900 443.929 .01 2 74 72
i 900 444.13  .01 2 74 75
i 900 444.149 .01 2 74 79
i 900 444.172 .01 2 74 84
i 900 444.19  .01 2 74 90
i 900 444.21  .01 2 74 94
i 900 444.23  .01 2 74 97
i 900 444.245 .01 4 74 118
i 900 444.272 .01 2 74 100
i 900 444.324 .01 3 74 59
i 900 444.372 .01 2 74 96
i 900 444.392 .01 2 74 92
i 900 444.412 .01 2 74 89
i 900 444.432 .01 2 74 86
i 900 444.452 .01 2 74 83
i 900 444.494 .01 2 74 79
i 900 444.513 .01 2 74 76
i 900 444.573 .01 2 74 73
i 900 444.666 .01 4 74 119
i 900 444.675 .01 2 74 68
i 900 444.693 .01 2 74 64
i 900 444.716 .01 2 74 59
i 900 444.734 .01 2 74 55
i 900 444.756 .01 2 74 52
i 900 444.776 .01 2 74 49
i 900 444.817 .01 2 74 45
i 900 444.858 .01 2 74 41
i 900 444.898 .01 2 74 36
i 900 444.906 .01 3 74 60
i 900 444.918 .01 2 74 33
i 900 445.017 .01 2 74 39
i 900 445.039 .01 2 74 48
i 900 445.058 .01 2 74 57
i 900 445.079 .01 2 74 65
i 900 445.098 .01 2 74 72
i 900 445.119 .01 2 74 77
i 900 445.138 .01 2 74 81
i 900 445.181 .01 2 74 85
i 900 445.209 .01 4 74 121
i 900 445.26  .01 2 74 88
i 900 445.3   .01 2 74 91
i 900 445.34  .01 2 74 95
i 900 445.36  .01 2 74 99
i 900 445.4   .01 2 74 102
i 900 445.483 .01 2 74 97
i 900 445.489 .01 3 74 61
i 900 445.501 .01 2 74 93
i 900 445.522 .01 2 74 89
i 900 445.54  .01 2 74 85
i 900 445.562 .01 2 74 82
i 900 445.593 .01 2 74 79
i 900 445.603 .01 2 74 76
i 900 445.631 .01 4 74 124
i 900 445.664 .01 2 74 73
i 900 445.724 .01 2 74 70
i 900 445.824 .01 2 74 67
i 900 445.868 .01 2 74 64
i 900 445.885 .01 2 74 61
i 900 445.904 .01 2 74 58
i 900 445.925 .01 2 74 54
i 900 445.946 .01 2 74 50
i 900 445.966 .01 2 74 47
i 900 445.973 .01 4 74 127
i 900 445.986 .01 2 74 44
i 900 446.147 .01 2 74 48
i 900 446.17  .01 2 74 54
i 900 446.187 .01 2 74 59
i 900 446.207 .01 2 74 64
i 900 446.217 .01 3 74 62
i 900 446.226 .01 2 74 68
i 900 446.249 .01 2 74 73
i 900 446.267 .01 2 74 77
i 900 446.289 .01 2 74 81
i 900 446.327 .01 2 74 84
i 900 446.387 .01 2 74 87
i 900 446.408 .01 2 74 90
i 900 446.446 .01 2 74 95
i 900 446.469 .01 2 74 98
i 900 446.488 .01 2 74 102
i 900 446.508 .01 2 74 105
i 900 446.53  .01 2 74 108
i 900 446.689 .01 2 74 103
i 900 446.712 .01 2 74 100
i 900 446.732 .01 2 74 96
i 900 446.749 .01 4 81 99
i 900 446.751 .01 2 74 92
i 900 446.768 .01 4 81 103
i 900 446.77  .01 2 74 88
i 900 446.789 .01 4 81 107
i 900 446.8   .01 3 74 63
i 900 446.809 .01 4 81 111
i 900 446.813 .01 2 74 85
i 900 446.83  .01 4 81 116
i 900 446.849 .01 4 81 120
i 900 446.87  .01 4 81 124
i 900 446.888 .01 4 81 127
i 900 446.895 .01 2 74 82
i 900 446.974 .01 2 74 79
i 900 447.016 .01 2 74 76
i 900 447.056 .01 2 74 73
i 900 447.098 .01 2 74 69
i 900 447.116 .01 2 74 66
i 900 447.136 .01 2 74 63
i 900 447.154 .01 2 74 59
i 900 447.176 .01 2 74 55
i 900 447.196 .01 2 74 52
i 900 447.215 .01 2 74 48
i 900 447.238 .01 2 74 45
i 900 447.276 .01 2 74 41
i 900 447.377 .01 2 74 46
i 900 447.382 .01 3 74 64
i 900 447.398 .01 2 74 53
i 900 447.418 .01 2 74 60
i 900 447.438 .01 2 74 67
i 900 447.455 .01 2 74 72
i 900 447.479 .01 2 74 76
i 900 447.499 .01 2 74 81
i 900 447.518 .01 2 74 84
i 900 447.537 .01 2 74 87
i 900 447.559 .01 2 74 90
i 900 447.571 .01 4 80 51
i 900 447.591 .01 4 80 48
i 900 447.598 .01 2 74 93
i 900 447.611 .01 4 80 45
i 900 447.639 .01 2 74 96
i 900 447.651 .01 4 80 41
i 900 447.658 .01 2 74 99
i 900 447.7   .01 2 74 105
i 900 447.739 .01 2 74 108
i 900 447.841 .01 2 74 104
i 900 447.864 .01 2 74 99
i 900 447.882 .01 2 74 95
i 900 447.903 .01 2 74 91
i 900 447.923 .01 2 74 88
i 900 447.944 .01 2 74 85
i 900 447.962 .01 2 74 82
i 900 448.023 .01 2 74 79
i 900 448.11  .01 3 74 65
i 900 448.124 .01 2 74 76
i 900 448.263 .01 2 74 72
i 900 448.306 .01 2 74 66
i 900 448.329 .01 2 74 63
i 900 448.347 .01 2 74 59
i 900 448.366 .01 2 74 56
i 900 448.409 .01 2 74 52
i 900 448.488 .01 2 74 58
i 900 448.507 .01 2 74 65
i 900 448.528 .01 2 74 76
i 900 448.55  .01 2 74 86
i 900 448.568 .01 2 74 93
i 900 448.59  .01 2 74 96
i 900 448.693 .01 3 74 66
i 900 448.749 .01 2 74 90
i 900 448.767 .01 2 74 84
i 900 448.79  .01 2 74 76
i 900 448.809 .01 2 74 69
i 900 448.832 .01 2 74 63
i 900 448.849 .01 2 74 59
i 900 448.892 .01 2 74 56
i 900 449.052 .01 2 74 60
i 900 449.073 .01 2 74 67
i 900 449.096 .01 2 74 75
i 900 449.113 .01 2 74 83
i 900 449.133 .01 2 74 88
i 900 449.151 .01 2 74 91
i 900 449.313 .01 2 74 87
i 900 449.334 .01 2 74 81
i 900 449.353 .01 2 74 74
i 900 449.375 .01 2 74 65
i 900 449.395 .01 2 74 57
i 900 449.416 .01 2 74 52
i 900 449.421 .01 3 74 67
i 900 449.437 .01 2 74 47
i 900 449.477 .01 2 74 44
i 900 449.638 .01 2 74 50
i 900 449.658 .01 2 74 58
i 900 449.677 .01 2 74 66
i 900 449.698 .01 2 74 75
i 900 449.718 .01 2 74 83
i 900 449.738 .01 2 74 88
i 900 449.759 .01 2 74 91
i 900 449.8   .01 4 80 43
i 900 449.899 .01 2 74 94
i 900 449.91  .01 3 74 68
i 900 449.939 .01 2 74 97
i 900 449.98  .01 2 74 100
i 900 450.06  .01 2 74 96
i 900 450.082 .01 2 74 92
i 900 450.099 .01 2 74 87
i 900 450.101 .01 4 80 46
i 900 450.12  .01 2 74 82
i 900 450.141 .01 2 74 77
i 900 450.162 .01 2 74 73
i 900 450.181 .01 2 74 69
i 900 450.201 .01 2 74 66
i 900 450.224 .01 4 80 49
i 900 450.244 .01 2 74 63
i 900 450.302 .01 4 80 52
i 900 450.403 .01 4 80 55
i 900 450.501 .01 4 80 58
i 900 450.605 .01 2 74 59
i 900 450.628 .01 2 74 55
i 900 450.638 .01 3 74 67
i 900 450.645 .01 2 74 50
i 900 450.666 .01 2 74 45
i 900 450.683 .01 4 80 61
i 900 450.684 .01 2 74 42
i 900 450.709 .01 2 74 38
i 900 450.726 .01 2 74 35
i 900 450.79  .01 2 74 32
i 900 450.847 .01 2 74 35
i 900 450.868 .01 2 74 39
i 900 450.887 .01 2 74 46
i 900 450.908 .01 2 74 53
i 900 450.928 .01 2 74 57
i 900 450.948 .01 2 74 60
i 900 450.969 .01 2 74 63
i 900 450.989 .01 2 74 66
i 900 451.009 .01 2 74 69
i 900 451.068 .01 2 74 72
i 900 451.17  .01 2 74 68
i 900 451.19  .01 2 74 63
i 900 451.209 .01 2 74 56
i 900 451.221 .01 3 74 66
i 900 451.229 .01 2 74 48
i 900 451.25  .01 2 74 43
i 900 451.272 .01 2 74 40
i 900 451.432 .01 2 74 48
i 900 451.454 .01 2 74 57
i 900 451.473 .01 2 74 65
i 900 451.494 .01 2 74 70
i 900 451.513 .01 2 74 73
i 900 451.656 .01 2 74 69
i 900 451.675 .01 2 74 63
i 900 451.694 .01 2 74 55
i 900 451.715 .01 2 74 46
i 900 451.735 .01 2 74 41
i 900 451.756 .01 2 74 36
i 900 451.897 .01 2 74 39
i 900 451.915 .01 2 74 42
i 900 451.937 .01 2 74 49
i 900 451.949 .01 3 74 65
i 900 451.956 .01 2 74 59
i 900 451.977 .01 2 74 70
i 900 451.999 .01 2 74 81
i 900 452.017 .01 2 74 87
i 900 452.057 .01 2 74 90
i 900 452.238 .01 2 74 85
i 900 452.257 .01 2 74 82
i 900 452.278 .01 2 74 78
i 900 452.3   .01 2 74 74
i 900 452.317 .01 2 74 70
i 900 452.338 .01 2 74 66
i 900 452.359 .01 2 74 63
i 900 452.38  .01 2 74 59
i 900 452.4   .01 2 74 56
i 900 452.439 .01 2 74 52
i 900 452.459 .01 2 74 49
i 900 452.499 .01 2 74 45
i 900 452.531 .01 3 74 64
i 900 452.54  .01 2 74 40
i 900 452.62  .01 2 74 37
i 900 452.949 .01 4 75 2
i 900 452.962 .01 2 74 42
i 900 452.982 .01 2 74 46
i 900 453.002 .01 2 74 52
i 900 453.012 .01 4 75 5
i 900 453.022 .01 2 74 58
i 900 453.041 .01 2 74 63
i 900 453.05  .01 4 75 8
i 900 453.062 .01 2 74 67
i 900 453.102 .01 2 74 70
i 900 453.109 .01 4 75 11
i 900 453.183 .01 2 74 73
i 900 453.189 .01 4 75 14
i 900 453.259 .01 3 74 63
i 900 453.304 .01 2 74 69
i 900 453.312 .01 4 75 17
i 900 453.325 .01 2 74 62
i 900 453.343 .01 2 74 55
i 900 453.365 .01 2 74 49
i 900 453.384 .01 2 74 44
i 900 453.404 .01 2 74 40
i 900 453.425 .01 2 74 36
i 900 453.444 .01 2 74 32
i 900 453.465 .01 2 74 28
i 900 453.485 .01 2 74 24
i 900 453.587 .01 2 74 28
i 900 453.607 .01 2 74 35
i 900 453.626 .01 2 74 42
i 900 453.647 .01 2 74 49
i 900 453.667 .01 2 74 56
i 900 453.687 .01 2 74 63
i 900 453.707 .01 2 74 69
i 900 453.727 .01 2 74 72
i 900 453.829 .01 2 74 69
i 900 453.842 .01 3 74 62
i 900 453.849 .01 2 74 61
i 900 453.87  .01 2 74 52
i 900 453.888 .01 2 74 42
i 900 453.91  .01 2 74 35
i 900 453.931 .01 2 74 30
i 900 453.951 .01 2 74 26
i 900 453.972 .01 2 74 22
i 900 453.991 .01 2 74 19
i 900 454.031 .01 2 74 16
i 900 454.054 .01 4 75 19
i 900 454.092 .01 2 74 13
i 900 454.111 .01 4 75 23
i 900 454.133 .01 2 74 10
i 900 454.171 .01 2 74 6
i 900 454.173 .01 4 75 27
i 900 454.212 .01 2 74 3
i 900 454.213 .01 4 75 30
i 900 454.273 .01 2 74 0
i 900 454.332 .01 2 74 3
i 900 454.354 .01 2 74 9
i 900 454.375 .01 2 74 18
i 900 454.395 .01 2 74 26
i 900 454.415 .01 2 74 34
i 900 454.437 .01 2 74 42
i 900 454.455 .01 2 74 49
i 900 454.476 .01 2 74 57
i 900 454.495 .01 2 74 64
i 900 454.517 .01 2 74 72
i 900 454.535 .01 2 74 76
i 900 454.556 .01 2 74 81
i 900 454.57  .01 3 74 61
i 900 454.596 .01 2 74 86
i 900 454.616 .01 2 74 89
i 900 454.636 .01 2 74 92
i 900 454.658 .01 2 74 96
i 900 454.676 .01 2 74 100
i 900 454.698 .01 2 74 103
i 900 454.837 .01 2 74 100
i 900 454.858 .01 2 74 93
i 900 454.88  .01 2 74 86
i 900 454.901 .01 2 74 79
i 900 454.92  .01 2 74 74
i 900 454.938 .01 2 74 70
i 900 454.957 .01 2 74 67
i 900 454.978 .01 2 74 63
i 900 454.999 .01 2 74 59
i 900 455.019 .01 2 74 55
i 900 455.039 .01 2 74 52
i 900 455.139 .01 2 74 49
i 900 455.153 .01 3 74 60
i 900 455.2   .01 2 74 46
i 900 455.24  .01 2 74 41
i 900 455.259 .01 2 74 37
i 900 455.28  .01 2 74 34
i 900 455.323 .01 2 74 30
i 900 455.522 .01 2 74 33
i 900 455.542 .01 2 74 37
i 900 455.564 .01 2 74 41
i 900 455.586 .01 2 74 45
i 900 455.604 .01 2 74 49
i 900 455.624 .01 2 74 53
i 900 455.644 .01 2 74 56
i 900 455.664 .01 2 74 59
i 900 455.704 .01 2 74 62
i 900 455.759 .01 4 75 29
i 900 455.806 .01 2 74 65
i 900 455.825 .01 2 74 68
i 900 455.846 .01 2 74 71
i 900 455.881 .01 3 74 59
i 900 455.888 .01 2 74 74
i 900 455.94  .01 4 75 26
i 900 456.008 .01 2 74 70
i 900 456.028 .01 2 74 67
i 900 456.042 .01 4 75 23
i 900 456.05  .01 2 74 63
i 900 456.067 .01 2 74 59
i 900 456.088 .01 2 74 54
i 900 456.107 .01 2 74 48
i 900 456.128 .01 2 74 43
i 900 456.15  .01 2 74 37
i 900 456.161 .01 4 75 20
i 900 456.17  .01 2 74 33
i 900 456.19  .01 2 74 30
i 900 456.302 .01 4 75 17
i 900 456.414 .01 2 74 35
i 900 456.434 .01 2 74 41
i 900 456.454 .01 2 74 48
i 900 456.463 .01 3 74 58
i 900 456.476 .01 2 74 55
i 900 456.494 .01 2 74 61
i 900 456.513 .01 2 74 67
i 900 456.534 .01 2 74 73
i 900 456.554 .01 2 74 79
i 900 456.575 .01 2 74 82
i 900 456.655 .01 2 74 86
i 900 456.678 .01 2 74 89
i 900 456.717 .01 2 74 93
i 900 456.837 .01 2 74 86
i 900 456.857 .01 2 74 81
i 900 456.878 .01 2 74 75
i 900 456.897 .01 2 74 69
i 900 456.917 .01 2 74 63
i 900 456.938 .01 2 74 57
i 900 456.959 .01 2 74 51
i 900 456.977 .01 2 74 46
i 900 456.999 .01 2 74 43
i 900 457.003 .01 4 75 16
i 900 457.018 .01 2 74 39
i 900 457.039 .01 2 74 36
i 900 457.059 .01 2 74 33
i 900 457.079 .01 2 74 30
i 900 457.119 .01 2 74 27
i 900 457.137 .01 4 74 125
i 900 457.192 .01 3 74 57
i 900 457.24  .01 2 74 31
i 900 457.28  .01 2 74 36
i 900 457.3   .01 2 74 40
i 900 457.34  .01 2 74 43
i 900 457.377 .01 4 74 122
i 900 457.387 .01 4 75 13
i 900 457.443 .01 2 74 46
i 900 457.497 .01 4 74 119
i 900 457.5   .01 2 74 50
i 900 457.522 .01 2 74 54
i 900 457.542 .01 2 74 60
i 900 457.562 .01 2 74 67
i 900 457.584 .01 2 74 76
i 900 457.602 .01 2 74 81
i 900 457.642 .01 2 74 84
i 900 457.659 .01 4 74 116
i 900 457.718 .01 4 74 113
i 900 457.774 .01 3 74 56
i 900 457.801 .01 2 74 81
i 900 457.819 .01 4 74 109
i 900 457.823 .01 2 74 75
i 900 457.843 .01 2 74 68
i 900 457.863 .01 2 74 61
i 900 457.883 .01 2 74 56
i 900 457.925 .01 2 74 53
i 900 458.001 .01 4 74 106
i 900 458.045 .01 2 74 56
i 900 458.063 .01 4 74 103
i 900 458.065 .01 2 74 62
i 900 458.085 .01 2 74 67
i 900 458.107 .01 2 74 73
i 900 458.125 .01 2 74 79
i 900 458.147 .01 2 74 83
i 900 458.165 .01 2 74 87
i 900 458.206 .01 2 74 90
i 900 458.357 .01 3 74 55
i 900 458.469 .01 2 74 93
i 900 458.55  .01 2 74 96
i 900 458.665 .01 4 74 99
i 900 458.67  .01 2 74 90
i 900 458.692 .01 2 74 86
i 900 458.711 .01 2 74 80
i 900 458.724 .01 4 74 96
i 900 458.732 .01 2 74 72
i 900 458.752 .01 2 74 65
i 900 458.773 .01 2 74 59
i 900 458.793 .01 2 74 56
i 900 458.994 .01 3 74 54
i 900 459.029 .01 2 83 47
i 900 459.226 .01 4 74 94
i 900 459.372 .01 2 74 52
i 900 459.414 .01 2 74 56
i 900 459.432 .01 2 74 59
i 900 459.466 .01 2 83 48
i 900 459.473 .01 2 74 62
i 900 459.654 .01 2 74 65
i 900 459.722 .01 3 74 55
i 900 459.728 .01 4 74 91
i 900 459.937 .01 2 74 68
i 900 460.048 .01 2 83 50
i 900 460.17  .01 4 74 88
i 900 460.261 .01 2 74 71
i 900 460.304 .01 3 74 56
i 900 460.46  .01 2 74 74
i 900 460.611 .01 4 74 85
i 900 460.631 .01 2 83 52
i 900 460.762 .01 2 74 77
i 900 460.887 .01 3 74 57
i 900 460.901 .01 2 74 80
i 900 460.973 .01 4 74 82
i 900 461.165 .01 2 74 84
i 900 461.213 .01 2 83 54
i 900 461.226 .01 2 74 87
i 900 461.375 .01 4 74 79
i 900 461.388 .01 2 74 90
i 900 461.446 .01 2 74 93
i 900 461.469 .01 3 74 58
i 900 461.525 .01 2 74 96
i 900 461.587 .01 2 74 99
i 900 461.667 .01 2 74 102
i 900 461.715 .01 4 74 76
i 900 461.768 .01 2 74 105
i 900 461.849 .01 2 74 108
i 900 461.942 .01 2 83 56
i 900 462.052 .01 3 74 59
i 900 462.093 .01 4 83 19
i 900 462.137 .01 4 74 74
i 900 462.253 .01 2 74 107
i 900 462.293 .01 2 74 103
i 900 462.317 .01 2 74 100
i 900 462.355 .01 2 74 97
i 900 462.434 .01 4 83 22
i 900 462.516 .01 2 74 94
i 900 462.524 .01 2 83 58
i 900 462.56  .01 2 74 91
i 900 462.598 .01 2 74 88
i 900 462.634 .01 3 74 60
i 900 462.642 .01 2 74 85
i 900 462.719 .01 4 74 72
i 900 462.756 .01 4 83 25
i 900 462.798 .01 2 74 82
i 900 462.883 .01 2 74 78
i 900 462.922 .01 2 74 75
i 900 463.025 .01 2 74 72
i 900 463.084 .01 2 74 69
i 900 463.107 .01 2 83 60
i 900 463.125 .01 2 74 66
i 900 463.165 .01 2 74 63
i 900 463.177 .01 4 83 28
i 900 463.183 .01 4 74 69
i 900 463.185 .01 2 74 60
i 900 463.217 .01 3 74 61
i 900 463.224 .01 2 74 57
i 900 463.285 .01 2 74 54
i 900 463.387 .01 2 74 51
i 900 463.446 .01 2 74 48
i 900 463.507 .01 2 74 45
i 900 463.658 .01 4 83 30
i 900 463.689 .01 2 74 51
i 900 463.689 .01 2 83 62
i 900 463.709 .01 2 74 56
i 900 463.728 .01 2 74 60
i 900 463.749 .01 2 74 64
i 900 463.766 .01 2 74 67
i 900 463.784 .01 4 74 66
i 900 463.792 .01 2 74 70
i 900 463.8   .01 3 74 62
i 900 463.809 .01 2 74 73
i 900 463.848 .01 2 74 77
i 900 463.869 .01 2 74 80
i 900 463.909 .01 2 74 85
i 900 463.929 .01 2 74 88
i 900 463.969 .01 2 74 93
i 900 464.009 .01 2 74 97
i 900 464.07  .01 2 74 101
i 900 464.226 .01 4 74 64
i 900 464.272 .01 2 83 64
i 900 464.353 .01 2 74 98
i 900 464.382 .01 3 74 63
i 900 464.474 .01 2 74 95
i 900 464.576 .01 2 74 92
i 900 464.637 .01 2 74 89
i 900 464.699 .01 2 74 86
i 900 464.709 .01 2 83 65
i 900 464.786 .01 4 83 29
i 900 464.802 .01 2 74 83
i 900 464.858 .01 2 74 80
i 900 464.9   .01 2 74 77
i 900 464.939 .01 2 74 73
i 900 464.98  .01 2 74 70
i 900 465.023 .01 2 74 66
i 900 465.06  .01 2 74 63
i 900 465.069 .01 4 74 62
i 900 465.104 .01 2 74 60
i 900 465.11  .01 3 74 64
i 900 465.144 .01 4 83 26
i 900 465.162 .01 2 74 56
i 900 465.223 .01 2 74 52
i 900 465.244 .01 2 74 49
i 900 465.291 .01 2 83 67
i 900 465.321 .01 2 74 46
i 900 465.465 .01 2 74 51
i 900 465.485 .01 2 74 54
i 900 465.525 .01 2 74 59
i 900 465.565 .01 2 74 62
i 900 465.647 .01 2 74 65
i 900 465.692 .01 4 74 59
i 900 465.693 .01 3 74 65
i 900 465.749 .01 2 74 69
i 900 465.79  .01 2 74 72
i 900 465.829 .01 2 74 76
i 900 465.868 .01 2 74 80
i 900 465.874 .01 2 83 69
i 900 465.91  .01 2 74 83
i 900 465.95  .01 2 74 86
i 900 465.99  .01 2 74 89
i 900 466.03  .01 2 74 92
i 900 466.07  .01 2 74 95
i 900 466.131 .01 2 74 99
i 900 466.173 .01 4 74 57
i 900 466.19  .01 2 74 102
i 900 466.23  .01 2 74 105
i 900 466.275 .01 3 74 66
i 900 466.292 .01 2 74 109
i 900 466.34  .01 4 77 70
i 900 466.38  .01 4 77 75
i 900 466.456 .01 2 83 71
i 900 466.46  .01 4 77 78
i 900 466.553 .01 2 74 105
i 900 466.574 .01 2 74 102
i 900 466.593 .01 2 74 99
i 900 466.614 .01 2 74 96
i 900 466.654 .01 2 74 92
i 900 466.795 .01 2 74 89
i 900 466.858 .01 3 74 67
i 900 466.894 .01 2 74 86
i 900 466.938 .01 2 74 83
i 900 466.974 .01 2 74 80
i 900 467.016 .01 2 74 76
i 900 467.039 .01 2 83 73
i 900 467.056 .01 2 74 73
i 900 467.115 .01 2 74 69
i 900 467.156 .01 2 74 66
i 900 467.217 .01 4 74 55
i 900 467.398 .01 2 74 69
i 900 467.439 .01 2 74 73
i 900 467.44  .01 3 74 68
i 900 467.476 .01 2 83 74
i 900 467.479 .01 2 74 76
i 900 467.499 .01 2 74 79
i 900 467.559 .01 2 74 82
i 900 467.619 .01 2 74 86
i 900 467.659 .01 2 74 89
i 900 467.659 .01 4 74 52
i 900 467.718 .01 2 74 92
i 900 467.761 .01 2 74 95
i 900 467.821 .01 2 74 98
i 900 467.841 .01 4 74 49
i 900 468.002 .01 2 74 95
i 900 468.023 .01 3 74 69
i 900 468.043 .01 2 74 92
i 900 468.064 .01 2 74 89
i 900 468.105 .01 2 74 86
i 900 468.125 .01 2 74 83
i 900 468.165 .01 2 74 79
i 900 468.185 .01 2 74 76
i 900 468.228 .01 2 74 73
i 900 468.286 .01 2 74 70
i 900 468.386 .01 2 74 74
i 900 468.405 .01 2 74 79
i 900 468.426 .01 2 74 83
i 900 468.448 .01 2 74 87
i 900 468.466 .01 2 74 90
i 900 468.507 .01 2 74 94
i 900 468.547 .01 2 74 99
i 900 468.551 .01 3 74 70
i 900 468.586 .01 2 74 102
i 900 468.607 .01 2 74 105
i 900 468.647 .01 2 74 109
i 900 468.709 .01 2 74 112
i 900 468.809 .01 2 74 109
i 900 468.829 .01 2 74 104
i 900 468.849 .01 2 74 98
i 900 468.87  .01 2 74 92
i 900 468.889 .01 2 74 88
i 900 468.912 .01 2 74 83
i 900 468.929 .01 2 74 79
i 900 468.938 .01 4 74 73
i 900 468.949 .01 2 74 75
i 900 468.971 .01 2 74 72
i 900 469.133 .01 3 74 69
i 900 469.291 .01 2 74 79
i 900 469.312 .01 2 74 84
i 900 469.331 .01 2 74 88
i 900 469.351 .01 2 74 91
i 900 469.391 .01 2 74 95
i 900 469.573 .01 2 74 98
i 900 469.615 .01 2 74 101
i 900 469.639 .01 4 74 76
i 900 469.655 .01 2 74 104
i 900 469.716 .01 3 74 68
i 900 469.836 .01 2 74 101
i 900 469.857 .01 2 74 98
i 900 469.874 .01 2 74 95
i 900 469.916 .01 2 74 90
i 900 469.951 .01 4 83 27
i 900 469.956 .01 2 74 86
i 900 469.996 .01 2 74 83
i 900 470.037 .01 2 74 80
i 900 470.098 .01 2 74 76
i 900 470.138 .01 2 74 71
i 900 470.178 .01 2 74 67
i 900 470.239 .01 2 74 64
i 900 470.298 .01 3 74 67
i 900 470.321 .01 4 74 77
i 900 470.359 .01 2 74 60
i 900 470.422 .01 2 74 56
i 900 470.44  .01 2 74 53
i 900 470.462 .01 2 74 50
i 900 470.501 .01 2 74 46
i 900 470.643 .01 2 74 52
i 900 470.664 .01 2 74 59
i 900 470.684 .01 2 74 66
i 900 470.705 .01 2 74 72
i 900 470.722 .01 2 74 77
i 900 470.747 .01 2 74 82
i 900 470.764 .01 2 74 85
i 900 470.785 .01 2 74 88
i 900 470.804 .01 2 74 91
i 900 470.844 .01 2 74 95
i 900 470.881 .01 3 74 66
i 900 470.883 .01 4 74 80
i 900 470.887 .01 2 74 99
i 900 470.925 .01 2 74 104
i 900 470.966 .01 2 74 108
i 900 471.006 .01 2 74 112
i 900 471.107 .01 2 74 109
i 900 471.126 .01 2 74 106
i 900 471.147 .01 2 74 102
i 900 471.167 .01 2 74 99
i 900 471.189 .01 2 74 96
i 900 471.206 .01 2 74 93
i 900 471.227 .01 2 74 90
i 900 471.245 .01 2 74 87
i 900 471.264 .01 4 74 83
i 900 471.286 .01 2 74 83
i 900 471.347 .01 2 74 80
i 900 471.408 .01 4 83 28
i 900 471.463 .01 3 74 65
i 900 471.507 .01 2 74 77
i 900 471.546 .01 2 74 74
i 900 471.567 .01 4 74 86
i 900 471.599 .01 2 74 70
i 900 471.609 .01 2 74 67
i 900 471.628 .01 2 74 63
i 900 471.648 .01 2 74 60
i 900 471.685 .01 2 74 56
i 900 471.707 .01 2 74 53
i 900 471.747 .01 2 74 49
i 900 471.851 .01 2 74 52
i 900 471.87  .01 2 74 56
i 900 471.888 .01 2 74 63
i 900 471.911 .01 2 74 69
i 900 471.929 .01 2 74 74
i 900 471.95  .01 2 74 78
i 900 471.99  .01 2 74 81
i 900 472.008 .01 4 74 89
i 900 472.046 .01 3 74 64
i 900 472.132 .01 2 74 84
i 900 472.153 .01 2 74 87
i 900 472.173 .01 2 74 91
i 900 472.194 .01 2 74 95
i 900 472.215 .01 2 74 98
i 900 472.255 .01 2 74 101
i 900 472.314 .01 2 74 105
i 900 472.437 .01 2 74 99
i 900 472.456 .01 2 74 93
i 900 472.476 .01 2 74 88
i 900 472.496 .01 2 74 83
i 900 472.517 .01 2 74 80
i 900 472.53  .01 4 74 92
i 900 472.536 .01 2 74 76
i 900 472.576 .01 2 74 73
i 900 472.628 .01 3 74 63
i 900 472.739 .01 2 74 69
i 900 472.759 .01 2 74 64
i 900 472.78  .01 2 74 59
i 900 472.803 .01 2 74 56
i 900 472.84  .01 2 74 52
i 900 472.864 .01 4 83 29
i 900 472.881 .01 2 74 48
i 900 472.912 .01 4 74 95
i 900 472.98  .01 2 74 54
i 900 473.002 .01 2 74 60
i 900 473.02  .01 2 74 69
i 900 473.042 .01 2 74 79
i 900 473.063 .01 2 74 86
i 900 473.081 .01 2 74 91
i 900 473.092 .01 4 74 98
i 900 473.104 .01 2 74 95
i 900 473.122 .01 2 74 98
i 900 473.142 .01 2 74 102
i 900 473.162 .01 2 74 105
i 900 473.202 .01 2 74 109
i 900 473.211 .01 3 74 62
i 900 473.223 .01 2 74 112
i 900 473.241 .01 2 74 115
i 900 473.283 .01 2 74 120
i 900 473.465 .01 2 74 117
i 900 473.486 .01 2 74 111
i 900 473.507 .01 2 74 106
i 900 473.528 .01 2 74 101
i 900 473.547 .01 2 74 95
i 900 473.569 .01 2 74 90
i 900 473.587 .01 2 74 86
i 900 473.608 .01 2 74 83
i 900 473.648 .01 2 74 80
i 900 473.7   .01 4 77 96
i 900 473.793 .01 3 74 61
i 900 473.911 .01 2 74 77
i 900 473.931 .01 2 74 74
i 900 473.95  .01 2 74 69
i 900 473.972 .01 2 74 63
i 900 473.99  .01 2 74 56
i 900 474.011 .01 2 74 52
i 900 474.031 .01 2 74 49
i 900 474.07  .01 2 74 46
i 900 474.171 .01 2 74 52
i 900 474.182 .01 4 77 94
i 900 474.192 .01 2 74 56
i 900 474.212 .01 2 74 62
i 900 474.233 .01 2 74 67
i 900 474.252 .01 2 74 72
i 900 474.273 .01 2 74 76
i 900 474.283 .01 4 77 91
i 900 474.292 .01 2 74 80
i 900 474.312 .01 2 74 83
i 900 474.32  .01 4 83 30
i 900 474.376 .01 3 74 60
i 900 474.394 .01 2 74 86
i 900 474.433 .01 2 74 89
i 900 474.442 .01 4 77 88
i 900 474.452 .01 2 74 92
i 900 474.472 .01 2 74 96
i 900 474.494 .01 2 74 100
i 900 474.513 .01 2 74 103
i 900 474.556 .01 2 74 106
i 900 474.563 .01 4 77 85
i 900 474.661 .01 4 77 82
i 900 474.699 .01 4 74 100
i 900 474.716 .01 2 74 103
i 900 474.723 .01 4 77 79
i 900 474.735 .01 2 74 99
i 900 474.757 .01 2 74 94
i 900 474.764 .01 4 77 76
i 900 474.778 .01 2 74 89
i 900 474.8   .01 2 74 84
i 900 474.819 .01 2 74 78
i 900 474.838 .01 2 74 73
i 900 474.858 .01 2 74 69
i 900 474.878 .01 2 74 66
i 900 474.959 .01 3 74 59
i 900 474.999 .01 2 74 63
i 900 475.039 .01 2 74 59
i 900 475.06  .01 2 74 56
i 900 475.081 .01 2 74 53
i 900 475.102 .01 2 74 49
i 900 475.125 .01 2 74 45
i 900 475.141 .01 4 74 103
i 900 475.161 .01 2 74 41
i 900 475.283 .01 2 74 45
i 900 475.303 .01 2 74 53
i 900 475.324 .01 2 74 63
i 900 475.346 .01 2 74 71
i 900 475.365 .01 2 74 78
i 900 475.383 .01 2 74 85
i 900 475.401 .01 4 74 106
i 900 475.404 .01 2 74 90
i 900 475.425 .01 2 74 94
i 900 475.445 .01 2 74 97
i 900 475.463 .01 2 74 100
i 900 475.482 .01 2 74 103
i 900 475.525 .01 2 74 108
i 900 475.541 .01 3 74 58
i 900 475.564 .01 2 74 113
i 900 475.604 .01 2 74 117
i 900 475.626 .01 2 74 120
i 900 475.666 .01 2 74 124
i 900 475.776 .01 4 83 31
i 900 475.786 .01 2 74 121
i 900 475.807 .01 2 74 118
i 900 475.808 .01 4 77 75
i 900 475.826 .01 2 74 113
i 900 475.847 .01 2 74 108
i 900 475.866 .01 2 74 103
i 900 475.887 .01 2 74 100
i 900 475.905 .01 2 74 97
i 900 475.943 .01 4 74 108
i 900 475.95  .01 2 74 93
i 900 475.969 .01 4 77 72
i 900 475.986 .01 2 74 90
i 900 476.068 .01 2 74 87
i 900 476.124 .01 3 74 57
i 900 476.209 .01 4 77 69
i 900 476.249 .01 2 74 84
i 900 476.29  .01 2 74 79
i 900 476.309 .01 2 74 73
i 900 476.332 .01 2 74 68
i 900 476.349 .01 2 74 64
i 900 476.41  .01 2 74 61
i 900 476.53  .01 2 74 67
i 900 476.551 .01 2 74 70
i 900 476.57  .01 2 74 73
i 900 476.611 .01 2 74 79
i 900 476.631 .01 2 74 82
i 900 476.671 .01 2 74 87
i 900 476.69  .01 2 74 90
i 900 476.706 .01 3 74 56
i 900 476.73  .01 2 74 94
i 900 476.774 .01 2 74 97
i 900 476.812 .01 2 74 101
i 900 477.013 .01 2 74 95
i 900 477.033 .01 2 74 90
i 900 477.053 .01 2 74 85
i 900 477.074 .01 2 74 81
i 900 477.097 .01 2 74 76
i 900 477.136 .01 2 74 71
i 900 477.178 .01 2 74 68
i 900 477.233 .01 4 83 32
i 900 477.289 .01 3 74 55
i 900 477.38  .01 2 74 64
i 900 477.401 .01 2 74 60
i 900 477.422 .01 2 74 56
i 900 477.442 .01 2 74 53
i 900 477.462 .01 2 74 50
i 900 477.502 .01 2 74 47
i 900 477.643 .01 2 74 53
i 900 477.664 .01 2 74 61
i 900 477.684 .01 2 74 68
i 900 477.704 .01 2 74 73
i 900 477.726 .01 2 74 76
i 900 477.764 .01 2 74 80
i 900 477.806 .01 2 74 84
i 900 477.842 .01 3 74 54
i 900 477.843 .01 2 74 89
i 900 477.884 .01 2 74 93
i 900 477.925 .01 2 74 98
i 900 477.965 .01 2 74 102
i 900 478.006 .01 2 74 105
i 900 478.145 .01 2 74 102
i 900 478.166 .01 2 74 98
i 900 478.185 .01 2 74 93
i 900 478.206 .01 2 74 90
i 900 478.226 .01 2 74 87
i 900 478.286 .01 2 74 83
i 900 478.326 .01 2 74 80
i 900 478.347 .01 2 74 77
i 900 478.386 .01 2 74 74
i 900 478.427 .01 2 74 69
i 900 478.446 .01 2 74 66
i 900 478.468 .01 2 74 62
i 900 478.486 .01 2 74 59
i 900 478.507 .01 2 74 56
i 900 478.528 .01 2 74 52
i 900 478.551 .01 2 74 48
i 900 478.569 .01 2 74 45
i 900 478.609 .01 2 74 41
i 900 478.689 .01 4 83 33
i 900 478.729 .01 2 74 44
i 900 478.789 .01 2 74 47
i 900 478.892 .01 2 74 50
i 900 478.912 .01 2 74 56
i 900 478.934 .01 2 74 63
i 900 478.952 .01 2 74 69
i 900 478.973 .01 2 74 75
i 900 478.992 .01 2 74 79
i 900 479.014 .01 2 74 82
i 900 479.053 .01 2 74 86
i 900 479.074 .01 2 74 89
i 900 479.113 .01 2 74 94
i 900 479.134 .01 2 74 97
i 900 479.178 .01 2 74 100
i 900 479.255 .01 2 74 95
i 900 479.275 .01 2 74 91
i 900 479.295 .01 2 74 88
i 900 479.335 .01 2 74 84
i 900 479.376 .01 2 74 80
i 900 479.399 .01 2 74 77
i 900 479.437 .01 2 74 73
i 900 479.479 .01 2 74 69
i 900 479.479 .01 4 74 110
i 900 479.517 .01 2 74 66
i 900 479.638 .01 2 74 63
i 900 479.658 .01 2 74 60
i 900 479.7   .01 2 74 54
i 900 479.718 .01 2 74 50
i 900 479.739 .01 2 74 47
i 900 479.781 .01 2 74 43
i 900 479.918 .01 2 74 50
i 900 479.939 .01 2 74 58
i 900 479.959 .01 2 74 68
i 900 479.979 .01 2 74 77
i 900 480.002 .01 2 74 82
i 900 480.042 .01 2 74 85
i 900 480.103 .01 2 74 89
i 900 480.121 .01 2 74 92
i 900 480.121 .01 4 74 113
i 900 480.145 .01 4 83 34
i 900 480.162 .01 2 74 95
i 900 480.202 .01 2 74 99
i 900 480.246 .01 2 74 102
i 900 480.304 .01 2 74 105
i 900 480.425 .01 2 74 99
i 900 480.445 .01 2 74 93
i 900 480.467 .01 2 74 88
i 900 480.485 .01 2 74 83
i 900 480.505 .01 2 74 80
i 900 480.522 .01 4 74 115
i 900 480.525 .01 2 74 76
i 900 480.546 .01 2 74 72
i 900 480.587 .01 2 74 69
i 900 480.827 .01 2 74 65
i 900 480.848 .01 2 74 60
i 900 480.869 .01 2 74 56
i 900 480.889 .01 2 74 52
i 900 480.91  .01 2 74 48
i 900 480.95  .01 2 74 44
i 900 481.085 .01 4 74 117
i 900 481.11  .01 2 74 50
i 900 481.13  .01 2 74 56
i 900 481.149 .01 2 74 61
i 900 481.171 .01 2 74 65
i 900 481.19  .01 2 74 69
i 900 481.211 .01 2 74 72
i 900 481.411 .01 2 74 75
i 900 481.431 .01 2 74 79
i 900 481.454 .01 2 74 84
i 900 481.472 .01 2 74 90
i 900 481.491 .01 2 74 94
i 900 481.509 .01 4 83 35
i 900 481.512 .01 2 74 97
i 900 481.526 .01 4 74 118
i 900 481.553 .01 2 74 100
i 900 481.654 .01 2 74 96
i 900 481.673 .01 2 74 92
i 900 481.694 .01 2 74 89
i 900 481.713 .01 2 74 86
i 900 481.734 .01 2 74 83
i 900 481.775 .01 2 74 79
i 900 481.795 .01 2 74 76
i 900 481.854 .01 2 74 73
i 900 481.948 .01 4 74 119
i 900 481.956 .01 2 74 68
i 900 481.974 .01 2 74 64
i 900 481.997 .01 2 74 59
i 900 482.016 .01 2 74 55
i 900 482.037 .01 2 74 52
i 900 482.058 .01 2 74 49
i 900 482.098 .01 2 74 45
i 900 482.139 .01 2 74 41
i 900 482.179 .01 2 74 36
i 900 482.2   .01 2 74 33
i 900 482.298 .01 2 74 39
i 900 482.32  .01 2 74 48
i 900 482.34  .01 2 74 57
i 900 482.36  .01 2 74 65
i 900 482.38  .01 2 74 72
i 900 482.4   .01 2 74 77
i 900 482.42  .01 2 74 81
i 900 482.462 .01 2 74 85
i 900 482.49  .01 4 74 121
i 900 482.541 .01 2 74 88
i 900 482.581 .01 2 74 91
i 900 482.621 .01 2 74 95
i 900 482.642 .01 2 74 99
i 900 482.682 .01 2 74 102
i 900 482.764 .01 2 74 97
i 900 482.783 .01 2 74 93
i 900 482.803 .01 2 74 89
i 900 482.821 .01 2 74 85
i 900 482.843 .01 2 74 82
i 900 482.875 .01 2 74 79
i 900 482.884 .01 2 74 76
i 900 482.912 .01 4 74 124
i 900 482.945 .01 2 74 73
i 900 483.006 .01 2 74 70
i 900 483.105 .01 2 74 67
i 900 483.149 .01 2 74 64
i 900 483.166 .01 2 74 61
i 900 483.185 .01 2 74 58
i 900 483.206 .01 2 74 54
i 900 483.228 .01 2 74 50
i 900 483.247 .01 2 74 47
i 900 483.255 .01 4 74 127
i 900 483.268 .01 2 74 44
i 900 483.403 .01 4 83 34
i 900 483.428 .01 2 74 48
i 900 483.451 .01 2 74 54
i 900 483.468 .01 2 74 59
i 900 483.489 .01 2 74 64
i 900 483.507 .01 2 74 68
i 900 483.53  .01 2 74 73
i 900 483.548 .01 2 74 77
i 900 483.57  .01 2 74 81
i 900 483.609 .01 2 74 84
i 900 483.668 .01 2 74 87
i 900 483.689 .01 2 74 90
i 900 483.728 .01 2 74 95
i 900 483.751 .01 2 74 98
i 900 483.769 .01 2 74 102
i 900 483.79  .01 2 74 105
i 900 483.812 .01 2 74 108
i 900 483.971 .01 2 74 103
i 900 483.994 .01 2 74 100
i 900 484.013 .01 2 74 96
i 900 484.03  .01 4 81 99
i 900 484.033 .01 2 74 92
i 900 484.05  .01 4 81 103
i 900 484.052 .01 2 74 88
i 900 484.07  .01 4 81 107
i 900 484.091 .01 4 81 111
i 900 484.094 .01 2 74 85
i 900 484.111 .01 4 81 116
i 900 484.131 .01 4 81 120
i 900 484.151 .01 4 81 124
i 900 484.17  .01 4 81 127
i 900 484.177 .01 2 74 82
i 900 484.256 .01 2 74 79
i 900 484.297 .01 2 74 76
i 900 484.337 .01 2 74 73
i 900 484.38  .01 2 74 69
i 900 484.398 .01 2 74 66
i 900 484.417 .01 2 74 63
i 900 484.435 .01 2 74 59
i 900 484.457 .01 2 74 55
i 900 484.478 .01 2 74 52
i 900 484.496 .01 2 74 48
i 900 484.519 .01 2 74 45
i 900 484.558 .01 2 74 41
i 900 484.659 .01 2 74 46
i 900 484.679 .01 2 74 53
i 900 484.7   .01 2 74 60
i 900 484.719 .01 2 74 67
i 900 484.736 .01 2 74 72
i 900 484.761 .01 2 74 76
i 900 484.78  .01 2 74 81
i 900 484.8   .01 2 74 84
i 900 484.819 .01 2 74 87
i 900 484.841 .01 2 74 90
i 900 484.853 .01 4 80 51
i 900 484.872 .01 4 80 48
i 900 484.88  .01 2 74 93
i 900 484.893 .01 4 80 45
i 900 484.921 .01 2 74 96
i 900 484.933 .01 4 80 41
i 900 484.939 .01 2 74 99
i 900 484.982 .01 2 74 105
i 900 485.02  .01 2 74 108
i 900 485.122 .01 2 74 104
i 900 485.145 .01 2 74 99
i 900 485.15  .01 4 83 33
i 900 485.164 .01 2 74 95
i 900 485.184 .01 2 74 91
i 900 485.205 .01 2 74 88
i 900 485.226 .01 2 74 85
i 900 485.244 .01 2 74 82
i 900 485.304 .01 2 74 79
i 900 485.405 .01 2 74 76
i 900 485.545 .01 2 74 72
i 900 485.587 .01 2 74 66
i 900 485.61  .01 2 74 63
i 900 485.628 .01 2 74 59
i 900 485.648 .01 2 74 56
i 900 485.69  .01 2 74 52
i 900 485.769 .01 2 74 58
i 900 485.789 .01 2 74 65
i 900 485.809 .01 2 74 76
i 900 485.831 .01 2 74 86
i 900 485.849 .01 2 74 93
i 900 485.871 .01 2 74 96
i 900 486.03  .01 2 74 90
i 900 486.048 .01 2 74 84
i 900 486.071 .01 2 74 76
i 900 486.091 .01 2 74 69
i 900 486.114 .01 2 74 63
i 900 486.131 .01 2 74 59
i 900 486.173 .01 2 74 56
i 900 486.334 .01 2 74 60
i 900 486.354 .01 2 74 67
i 900 486.377 .01 2 74 75
i 900 486.394 .01 2 74 83
i 900 486.415 .01 2 74 88
i 900 486.433 .01 2 74 91
i 900 486.594 .01 2 74 87
i 900 486.615 .01 2 74 81
i 900 486.634 .01 2 74 74
i 900 486.656 .01 2 74 65
i 900 486.677 .01 2 74 57
i 900 486.698 .01 2 74 52
i 900 486.718 .01 2 74 47
i 900 486.758 .01 2 74 44
i 900 486.898 .01 4 83 32
i 900 486.92  .01 2 74 50
i 900 486.939 .01 2 74 58
i 900 486.959 .01 2 74 66
i 900 486.979 .01 2 74 75
i 900 486.99  .01 3 83 127
i 900 487     .01 2 74 83
i 900 487.019 .01 2 74 88
i 900 487.041 .01 2 74 91
i 900 487.081 .01 4 80 43
i 900 487.181 .01 2 74 94
i 900 487.221 .01 2 74 97
i 900 487.262 .01 2 74 100
i 900 487.342 .01 2 74 96
i 900 487.364 .01 2 74 92
i 900 487.381 .01 2 74 87
i 900 487.382 .01 4 80 46
i 900 487.401 .01 2 74 82
i 900 487.422 .01 2 74 77
i 900 487.444 .01 2 74 73
i 900 487.462 .01 2 74 69
i 900 487.483 .01 2 74 66
i 900 487.506 .01 4 80 49
i 900 487.525 .01 2 74 63
i 900 487.584 .01 4 80 52
i 900 487.684 .01 4 80 55
i 900 487.783 .01 4 80 58
i 900 487.887 .01 2 74 59
i 900 487.91  .01 2 74 55
i 900 487.927 .01 2 74 50
i 900 487.948 .01 2 74 45
i 900 487.965 .01 4 80 61
i 900 487.966 .01 2 74 42
i 900 487.99  .01 2 74 38
i 900 488.007 .01 2 74 35
i 900 488.071 .01 2 74 32
i 900 488.128 .01 2 74 35
i 900 488.149 .01 2 74 39
i 900 488.168 .01 2 74 46
i 900 488.189 .01 2 74 53
i 900 488.21  .01 2 74 57
i 900 488.229 .01 2 74 60
i 900 488.251 .01 2 74 63
i 900 488.27  .01 2 74 66
i 900 488.291 .01 2 74 69
i 900 488.349 .01 2 74 72
i 900 488.451 .01 2 74 68
i 900 488.472 .01 2 74 63
i 900 488.49  .01 2 74 56
i 900 488.511 .01 2 74 48
i 900 488.531 .01 2 74 43
i 900 488.553 .01 2 74 40
i 900 488.645 .01 4 83 31
i 900 488.713 .01 2 74 48
i 900 488.735 .01 2 74 57
i 900 488.755 .01 2 74 65
i 900 488.775 .01 2 74 70
i 900 488.795 .01 2 74 73
i 900 488.938 .01 2 74 69
i 900 488.956 .01 2 74 63
i 900 488.975 .01 2 74 55
i 900 488.996 .01 2 74 46
i 900 489.017 .01 2 74 41
i 900 489.037 .01 2 74 36
i 900 489.178 .01 2 74 39
i 900 489.196 .01 2 74 42
i 900 489.218 .01 2 74 49
i 900 489.238 .01 2 74 59
i 900 489.258 .01 2 74 70
i 900 489.28  .01 2 74 81
i 900 489.298 .01 2 74 87
i 900 489.338 .01 2 74 90
i 900 489.466 .01 3 83 126
i 900 489.519 .01 2 74 85
i 900 489.539 .01 2 74 82
i 900 489.559 .01 2 74 78
i 900 489.581 .01 2 74 74
i 900 489.598 .01 2 74 70
i 900 489.62  .01 2 74 66
i 900 489.641 .01 2 74 63
i 900 489.661 .01 2 74 59
i 900 489.682 .01 2 74 56
i 900 489.721 .01 2 74 52
i 900 489.74  .01 2 74 49
i 900 489.78  .01 2 74 45
i 900 489.821 .01 2 74 40
i 900 489.901 .01 2 74 37
i 900 490.23  .01 4 75 2
i 900 490.244 .01 2 74 42
i 900 490.263 .01 2 74 46
i 900 490.284 .01 2 74 52
i 900 490.293 .01 4 75 5
i 900 490.303 .01 2 74 58
i 900 490.323 .01 2 74 63
i 900 490.331 .01 4 75 8
i 900 490.343 .01 2 74 67
i 900 490.383 .01 2 74 70
i 900 490.391 .01 4 75 11
i 900 490.393 .01 4 83 30
i 900 490.465 .01 2 74 73
i 900 490.471 .01 4 75 14
i 900 490.586 .01 2 74 69
i 900 490.593 .01 4 75 17
i 900 490.607 .01 2 74 62
i 900 490.625 .01 2 74 55
i 900 490.647 .01 2 74 49
i 900 490.666 .01 2 74 44
i 900 490.685 .01 2 74 40
i 900 490.706 .01 2 74 36
i 900 490.725 .01 2 74 32
i 900 490.746 .01 2 74 28
i 900 490.767 .01 2 74 24
i 900 490.869 .01 2 74 28
i 900 490.888 .01 2 74 35
i 900 490.908 .01 2 74 42
i 900 490.928 .01 2 74 49
i 900 490.949 .01 2 74 56
i 900 490.968 .01 2 74 63
i 900 490.989 .01 2 74 69
i 900 491.008 .01 2 74 72
i 900 491.11  .01 2 74 69
i 900 491.131 .01 2 74 61
i 900 491.151 .01 2 74 52
i 900 491.17  .01 2 74 42
i 900 491.192 .01 2 74 35
i 900 491.212 .01 2 74 30
i 900 491.233 .01 2 74 26
i 900 491.253 .01 2 74 22
i 900 491.273 .01 2 74 19
i 900 491.313 .01 2 74 16
i 900 491.336 .01 4 75 19
i 900 491.374 .01 2 74 13
i 900 491.393 .01 4 75 23
i 900 491.415 .01 2 74 10
i 900 491.452 .01 2 74 6
i 900 491.455 .01 4 75 27
i 900 491.494 .01 2 74 3
i 900 491.495 .01 4 75 30
i 900 491.554 .01 2 74 0
i 900 491.614 .01 2 74 3
i 900 491.636 .01 2 74 9
i 900 491.656 .01 2 74 18
i 900 491.677 .01 2 74 26
i 900 491.696 .01 2 74 34
i 900 491.718 .01 2 74 42
i 900 491.736 .01 2 74 49
i 900 491.757 .01 2 74 57
i 900 491.776 .01 2 74 64
i 900 491.798 .01 2 74 72
i 900 491.817 .01 2 74 76
i 900 491.837 .01 2 74 81
i 900 491.877 .01 2 74 86
i 900 491.898 .01 2 74 89
i 900 491.917 .01 2 74 92
i 900 491.939 .01 2 74 96
i 900 491.942 .01 3 83 125
i 900 491.957 .01 2 74 100
i 900 491.979 .01 2 74 103
i 900 492.119 .01 2 74 100
i 900 492.139 .01 2 74 93
i 900 492.141 .01 4 83 29
i 900 492.161 .01 2 74 86
i 900 492.183 .01 2 74 79
i 900 492.201 .01 2 74 74
i 900 492.219 .01 2 74 70
i 900 492.239 .01 2 74 67
i 900 492.259 .01 2 74 63
i 900 492.28  .01 2 74 59
i 900 492.301 .01 2 74 55
i 900 492.32  .01 2 74 52
i 900 492.421 .01 2 74 49
i 900 492.482 .01 2 74 46
i 900 492.522 .01 2 74 41
i 900 492.541 .01 2 74 37
i 900 492.562 .01 2 74 34
i 900 492.604 .01 2 74 30
i 900 492.803 .01 2 74 33
i 900 492.824 .01 2 74 37
i 900 492.846 .01 2 74 41
i 900 492.867 .01 2 74 45
i 900 492.886 .01 2 74 49
i 900 492.905 .01 2 74 53
i 900 492.926 .01 2 74 56
i 900 492.945 .01 2 74 59
i 900 492.985 .01 2 74 62
i 900 493.041 .01 4 75 29
i 900 493.087 .01 2 74 65
i 900 493.107 .01 2 74 68
i 900 493.127 .01 2 74 71
i 900 493.17  .01 2 74 74
i 900 493.222 .01 4 75 26
i 900 493.29  .01 2 74 70
i 900 493.309 .01 2 74 67
i 900 493.324 .01 4 75 23
i 900 493.331 .01 2 74 63
i 900 493.348 .01 2 74 59
i 900 493.37  .01 2 74 54
i 900 493.388 .01 2 74 48
i 900 493.41  .01 2 74 43
i 900 493.432 .01 2 74 37
i 900 493.443 .01 4 75 20
i 900 493.451 .01 2 74 33
i 900 493.472 .01 2 74 30
i 900 493.584 .01 4 75 17
i 900 493.695 .01 2 74 35
i 900 493.716 .01 2 74 41
i 900 493.735 .01 2 74 48
i 900 493.757 .01 2 74 55
i 900 493.775 .01 2 74 61
i 900 493.795 .01 2 74 67
i 900 493.815 .01 2 74 73
i 900 493.836 .01 2 74 79
i 900 493.857 .01 2 74 82
i 900 493.888 .01 4 83 28
i 900 493.937 .01 2 74 86
i 900 493.96  .01 2 74 89
i 900 493.999 .01 2 74 93
i 900 494.119 .01 2 74 86
i 900 494.138 .01 2 74 81
i 900 494.16  .01 2 74 75
i 900 494.178 .01 2 74 69
i 900 494.199 .01 2 74 63
i 900 494.219 .01 2 74 57
i 900 494.24  .01 2 74 51
i 900 494.258 .01 2 74 46
i 900 494.28  .01 2 74 43
i 900 494.285 .01 4 75 16
i 900 494.3   .01 2 74 39
i 900 494.307 .01 3 83 124
i 900 494.32  .01 2 74 36
i 900 494.341 .01 2 74 33
i 900 494.36  .01 2 74 30
i 900 494.4   .01 2 74 27
i 900 494.418 .01 4 74 125
i 900 494.452 .01 3 83 121
i 900 494.522 .01 2 74 31
i 900 494.562 .01 2 74 36
i 900 494.581 .01 2 74 40
i 900 494.598 .01 3 83 117
i 900 494.621 .01 2 74 43
i 900 494.659 .01 4 74 122
i 900 494.668 .01 4 75 13
i 900 494.724 .01 2 74 46
i 900 494.744 .01 3 83 113
i 900 494.779 .01 4 74 119
i 900 494.781 .01 2 74 50
i 900 494.803 .01 2 74 54
i 900 494.824 .01 2 74 60
i 900 494.843 .01 2 74 67
i 900 494.865 .01 2 74 76
i 900 494.883 .01 2 74 81
i 900 494.889 .01 3 83 109
i 900 494.923 .01 2 74 84
i 900 494.94  .01 4 74 116
i 900 495     .01 4 74 113
i 900 495.035 .01 3 83 105
i 900 495.082 .01 2 74 81
i 900 495.1   .01 4 74 109
i 900 495.104 .01 2 74 75
i 900 495.125 .01 2 74 68
i 900 495.144 .01 2 74 61
i 900 495.165 .01 2 74 56
i 900 495.181 .01 3 83 101
i 900 495.206 .01 2 74 53
i 900 495.283 .01 4 74 106
i 900 495.326 .01 2 74 56
i 900 495.326 .01 3 83 98
i 900 495.344 .01 4 74 103
i 900 495.347 .01 2 74 62
i 900 495.366 .01 2 74 67
i 900 495.388 .01 2 74 73
i 900 495.406 .01 2 74 79
i 900 495.428 .01 2 74 83
i 900 495.446 .01 2 74 87
i 900 495.472 .01 3 83 94
i 900 495.488 .01 2 74 90
i 900 495.617 .01 3 83 90
i 900 495.751 .01 2 74 93
i 900 495.763 .01 3 83 86
i 900 495.781 .01 4 83 27
i 900 495.831 .01 2 74 96
i 900 495.909 .01 3 83 82
i 900 495.946 .01 4 74 99
i 900 495.951 .01 2 74 90
i 900 495.973 .01 2 74 86
i 900 495.992 .01 2 74 80
i 900 496.006 .01 4 74 96
i 900 496.013 .01 2 74 72
i 900 496.034 .01 2 74 65
i 900 496.054 .01 2 74 59
i 900 496.054 .01 3 83 78
i 900 496.075 .01 2 74 56
i 900 496.2   .01 3 83 74
i 900 496.31  .01 2 83 47
i 900 496.507 .01 4 74 94
i 900 496.654 .01 2 74 52
i 900 496.695 .01 2 74 56
i 900 496.713 .01 2 74 59
i 900 496.747 .01 2 83 48
i 900 496.755 .01 2 74 62
i 900 496.935 .01 2 74 65
i 900 497.009 .01 4 74 91
i 900 497.218 .01 2 74 68
i 900 497.33  .01 2 83 50
i 900 497.408 .01 4 83 26
i 900 497.451 .01 4 74 88
i 900 497.542 .01 2 74 71
i 900 497.741 .01 2 74 74
i 900 497.844 .01 4 83 25
i 900 497.893 .01 4 74 85
i 900 497.912 .01 2 83 52
i 900 498.043 .01 2 74 77
i 900 498.183 .01 2 74 80
i 900 498.255 .01 4 74 82
i 900 498.427 .01 4 83 23
i 900 498.446 .01 2 74 84
i 900 498.495 .01 2 83 54
i 900 498.507 .01 2 74 87
i 900 498.656 .01 4 74 79
i 900 498.67  .01 2 74 90
i 900 498.728 .01 2 74 93
i 900 498.807 .01 2 74 96
i 900 498.869 .01 2 74 99
i 900 498.949 .01 2 74 102
i 900 498.996 .01 4 74 76
i 900 499.05  .01 2 74 105
i 900 499.131 .01 2 74 108
i 900 499.155 .01 4 83 21
i 900 499.223 .01 2 83 56
i 900 499.418 .01 4 74 74
i 900 499.535 .01 2 74 107
i 900 499.575 .01 2 74 103
i 900 499.598 .01 2 74 100
i 900 499.637 .01 2 74 97
i 900 499.738 .01 4 83 19
i 900 499.797 .01 2 74 94
i 900 499.806 .01 2 83 58
i 900 499.842 .01 2 74 91
i 900 499.88  .01 2 74 88
i 900 499.923 .01 2 74 85
i 900 500.001 .01 4 74 72
i 900 500.08  .01 2 74 82
i 900 500.165 .01 2 74 78
i 900 500.204 .01 2 74 75
i 900 500.307 .01 2 74 72
i 900 500.365 .01 2 74 69
i 900 500.388 .01 2 83 60
i 900 500.406 .01 2 74 66
i 900 500.446 .01 2 74 63
i 900 500.465 .01 4 74 69
i 900 500.466 .01 4 83 17
i 900 500.467 .01 2 74 60
i 900 500.506 .01 2 74 57
i 900 500.567 .01 2 74 54
i 900 500.668 .01 2 74 51
i 900 500.728 .01 2 74 48
i 900 500.789 .01 2 74 45
i 900 500.971 .01 2 74 51
i 900 500.971 .01 2 83 62
i 900 500.99  .01 2 74 56
i 900 501.009 .01 2 74 60
i 900 501.03  .01 2 74 64
i 900 501.047 .01 2 74 67
i 900 501.048 .01 4 83 15
i 900 501.065 .01 4 74 66
i 900 501.074 .01 2 74 70
i 900 501.091 .01 2 74 73
i 900 501.13  .01 2 74 77
i 900 501.15  .01 2 74 80
i 900 501.19  .01 2 74 85
i 900 501.211 .01 2 74 88
i 900 501.251 .01 2 74 93
i 900 501.291 .01 2 74 97
i 900 501.352 .01 2 74 101
i 900 501.507 .01 4 74 64
i 900 501.553 .01 2 83 64
i 900 501.631 .01 4 83 13
i 900 501.634 .01 2 74 98
i 900 501.756 .01 2 74 95
i 900 501.858 .01 2 74 92
i 900 501.918 .01 2 74 89
i 900 501.98  .01 2 74 86
i 900 501.99  .01 2 83 65
i 900 502.068 .01 4 83 12
i 900 502.084 .01 2 74 83
i 900 502.139 .01 2 74 80
i 900 502.182 .01 2 74 77
i 900 502.221 .01 2 74 73
i 900 502.262 .01 2 74 70
i 900 502.304 .01 2 74 66
i 900 502.342 .01 2 74 63
i 900 502.35  .01 4 74 62
i 900 502.386 .01 2 74 60
i 900 502.444 .01 2 74 56
i 900 502.505 .01 2 74 52
i 900 502.525 .01 2 74 49
i 900 502.573 .01 2 83 67
i 900 502.603 .01 2 74 46
i 900 502.65  .01 4 83 10
i 900 502.746 .01 2 74 51
i 900 502.767 .01 2 74 54
i 900 502.807 .01 2 74 59
i 900 502.847 .01 2 74 62
i 900 502.928 .01 2 74 65
i 900 502.973 .01 4 74 59
i 900 503.03  .01 2 74 69
i 900 503.071 .01 2 74 72
i 900 503.11  .01 2 74 76
i 900 503.149 .01 2 74 80
i 900 503.155 .01 2 83 69
i 900 503.192 .01 2 74 83
i 900 503.232 .01 2 74 86
i 900 503.272 .01 2 74 89
i 900 503.312 .01 2 74 92
i 900 503.352 .01 2 74 95
i 900 503.378 .01 4 83 8
i 900 503.412 .01 2 74 99
i 900 503.455 .01 4 74 57
i 900 503.472 .01 2 74 102
i 900 503.512 .01 2 74 105
i 900 503.574 .01 2 74 109
i 900 503.621 .01 4 77 70
i 900 503.661 .01 4 77 75
i 900 503.738 .01 2 83 71
i 900 503.741 .01 4 77 78
i 900 503.835 .01 2 74 105
i 900 503.855 .01 2 74 102
i 900 503.875 .01 2 74 99
i 900 503.895 .01 2 74 96
i 900 503.935 .01 2 74 92
i 900 503.961 .01 4 83 6
i 900 504.076 .01 2 74 89
i 900 504.176 .01 2 74 86
i 900 504.219 .01 2 74 83
i 900 504.256 .01 2 74 80
i 900 504.297 .01 2 74 76
i 900 504.32  .01 2 83 73
i 900 504.337 .01 2 74 73
i 900 504.397 .01 2 74 69
i 900 504.438 .01 2 74 66
i 900 504.499 .01 4 74 55
i 900 504.543 .01 4 83 4
i 900 504.679 .01 2 74 69
i 900 504.721 .01 2 74 73
i 900 504.757 .01 2 83 74
i 900 504.761 .01 2 74 76
i 900 504.78  .01 2 74 79
i 900 504.841 .01 2 74 82
i 900 504.9   .01 2 74 86
i 900 504.94  .01 2 74 89
i 900 504.94  .01 4 74 52
i 900 504.98  .01 4 83 3
i 900 505     .01 2 74 92
i 900 505.042 .01 2 74 95
i 900 505.103 .01 2 74 98
i 900 505.122 .01 4 74 49
i 900 505.284 .01 2 74 95
i 900 505.325 .01 2 74 92
i 900 505.346 .01 2 74 89
i 900 505.387 .01 2 74 86
i 900 505.406 .01 2 74 83
i 900 505.446 .01 2 74 79
i 900 505.467 .01 2 74 76
i 900 505.509 .01 2 74 73
i 900 505.563 .01 4 83 1
i 900 505.568 .01 2 74 70
i 900 505.667 .01 2 74 74
i 900 505.687 .01 2 74 79
i 900 505.707 .01 2 74 83
i 900 505.729 .01 2 74 87
i 900 505.747 .01 2 74 90
i 900 505.789 .01 2 74 94
i 900 505.829 .01 2 74 99
i 900 505.867 .01 2 74 102
i 900 505.888 .01 2 74 105
i 900 505.974 .01 2 74 52
i 900 506.016 .01 2 74 56
i 900 506.034 .01 2 74 59
i 900 506.075 .01 2 74 62
i 900 506.256 .01 2 74 65
i 900 506.539 .01 2 74 68
i 900 506.596 .01 2 83 55
i 900 506.863 .01 2 74 71
i 900 507.036 .01 2 83 53
i 900 507.062 .01 2 74 74
i 900 507.364 .01 2 74 77
i 900 507.503 .01 2 74 80
i 900 507.518 .01 2 83 51
i 900 507.767 .01 2 74 84
i 900 507.827 .01 2 74 87
i 900 507.99  .01 2 74 90
i 900 508.048 .01 2 74 93
i 900 508.127 .01 2 74 96
i 900 508.181 .01 2 83 49
i 900 508.189 .01 2 74 99
i 900 508.269 .01 2 74 102
i 900 508.37  .01 2 74 105
i 900 508.451 .01 2 74 108
i 900 508.855 .01 2 74 107
i 900 508.864 .01 2 83 46
i 900 508.895 .01 2 74 103
i 900 508.918 .01 2 74 100
i 900 508.957 .01 2 74 97
i 900 509.117 .01 2 74 94
i 900 509.162 .01 2 74 91
i 900 509.2   .01 2 74 88
i 900 509.244 .01 2 74 85
i 900 509.346 .01 2 83 44
i 900 509.4   .01 2 74 82
i 900 509.485 .01 2 74 78
i 900 509.524 .01 2 74 75
i 900 509.627 .01 2 74 72
i 900 509.685 .01 2 74 69
i 900 509.727 .01 2 74 66
i 900 509.767 .01 2 74 63
i 900 509.787 .01 2 74 60
i 900 509.826 .01 2 74 57
i 900 509.887 .01 2 74 54
i 900 509.988 .01 2 83 42
i 900 509.989 .01 2 74 51
i 900 510.048 .01 2 74 48
i 900 510.109 .01 2 74 45
i 900 510.291 .01 2 74 51
i 900 510.31  .01 2 74 56
i 900 510.33  .01 2 74 60
i 900 510.35  .01 2 74 64
i 900 510.367 .01 2 74 67
i 900 510.394 .01 2 74 70
i 900 510.411 .01 2 74 73
i 900 510.45  .01 2 74 77
i 900 510.45  .01 2 83 40
i 900 510.471 .01 2 74 80
i 900 510.511 .01 2 74 85
i 900 510.531 .01 2 74 88
i 900 510.571 .01 2 74 93
i 900 510.611 .01 2 74 97
i 900 510.672 .01 2 74 101
i 900 510.911 .01 2 83 38
i 900 510.955 .01 2 74 98
i 900 511.076 .01 2 74 95
i 900 511.178 .01 2 74 92
i 900 511.239 .01 2 74 89
i 900 511.301 .01 2 74 86
i 900 511.374 .01 2 83 37
i 900 511.404 .01 2 74 83
i 900 511.46  .01 2 74 80
i 900 511.502 .01 2 74 77
i 900 511.541 .01 2 74 73
i 900 511.582 .01 2 74 70
i 900 511.625 .01 2 74 66
i 900 511.662 .01 2 74 63
i 900 511.706 .01 2 74 60
i 900 511.764 .01 2 74 56
i 900 511.825 .01 2 74 52
i 900 511.846 .01 2 74 49
i 900 511.923 .01 2 74 46
i 900 512.067 .01 2 74 51
i 900 512.087 .01 2 74 54
i 900 512.127 .01 2 74 59
i 900 512.158 .01 2 83 35
i 900 512.167 .01 2 74 62
i 900 512.249 .01 2 74 65
i 900 512.35  .01 2 74 69
i 900 512.392 .01 2 74 72
i 900 512.431 .01 2 74 76
i 900 512.469 .01 2 74 80
i 900 512.512 .01 2 74 83
i 900 512.552 .01 2 74 86
i 900 512.592 .01 2 74 89
i 900 512.599 .01 2 83 34
i 900 512.632 .01 2 74 92
i 900 512.672 .01 2 74 95
i 900 512.733 .01 2 74 99
i 900 512.792 .01 2 74 102
i 900 512.832 .01 2 74 105
i 900 512.894 .01 2 74 109
i 900 513.155 .01 2 74 105
i 900 513.176 .01 2 74 102
i 900 513.195 .01 2 74 99
i 900 513.216 .01 2 74 96
i 900 513.256 .01 2 74 92
i 900 513.283 .01 2 83 33
i 900 513.397 .01 2 74 89
i 900 513.496 .01 2 74 86
i 900 513.54  .01 2 74 83
i 900 513.576 .01 2 74 80
i 900 513.617 .01 2 74 76
i 900 513.658 .01 2 74 73
i 900 513.683 .01 2 83 32
i 900 513.717 .01 2 74 69
i 900 513.758 .01 2 74 66
i 900 514     .01 2 74 69
i 900 514.041 .01 2 74 73
i 900 514.081 .01 2 74 76
i 900 514.1   .01 2 74 79
i 900 514.161 .01 2 74 82
i 900 514.221 .01 2 74 86
i 900 514.225 .01 2 83 31
i 900 514.261 .01 2 74 89
i 900 514.32  .01 2 74 92
i 900 514.363 .01 2 74 95
i 900 514.423 .01 2 74 98
i 900 514.604 .01 2 74 95
i 900 514.645 .01 2 74 92
i 900 514.666 .01 2 74 89
i 900 514.707 .01 2 74 86
i 900 514.727 .01 2 74 83
i 900 514.767 .01 2 74 79
i 900 514.787 .01 2 74 76
i 900 514.83  .01 2 74 73
i 900 514.867 .01 2 83 30
i 900 514.888 .01 2 74 70
i 900 514.988 .01 2 74 74
i 900 515.007 .01 2 74 79
i 900 515.028 .01 2 74 83
i 900 515.05  .01 2 74 87
i 900 515.068 .01 2 74 90
i 900 515.109 .01 2 74 94
i 900 515.149 .01 2 74 99
i 900 515.188 .01 2 74 102
i 900 515.208 .01 2 74 105
i 900 515.249 .01 2 74 109
i 900 515.31  .01 2 74 112
i 900 515.411 .01 2 74 109
i 900 515.431 .01 2 74 104
i 900 515.451 .01 2 74 98
i 900 515.472 .01 2 74 92
i 900 515.491 .01 2 74 88
i 900 515.514 .01 2 74 83
i 900 515.531 .01 2 74 79
i 900 515.551 .01 2 74 75
i 900 515.573 .01 2 74 72
i 900 515.852 .01 2 83 29
i 900 515.893 .01 2 74 79
i 900 515.914 .01 2 74 84
i 900 515.933 .01 2 74 88
i 900 515.952 .01 2 74 91
i 900 515.992 .01 2 74 95
i 900 516.175 .01 2 74 98
i 900 516.217 .01 2 74 101
i 900 516.257 .01 2 74 104
i 900 516.274 .01 2 83 28
i 900 516.438 .01 2 74 101
i 900 516.458 .01 2 74 98
i 900 516.475 .01 2 74 95
i 900 516.518 .01 2 74 90
i 900 516.558 .01 2 74 86
i 900 516.598 .01 2 74 83
i 900 516.639 .01 2 74 80
i 900 516.7   .01 2 74 76
i 900 516.74  .01 2 74 71
i 900 516.78  .01 2 74 67
i 900 516.841 .01 2 74 64
i 900 516.961 .01 2 74 60
i 900 517.024 .01 2 74 56
i 900 517.042 .01 2 74 53
i 900 517.064 .01 2 74 50
i 900 517.103 .01 2 74 46
i 900 517.138 .01 2 83 27
i 900 517.245 .01 2 74 52
i 900 517.266 .01 2 74 59
i 900 517.286 .01 2 74 66
i 900 517.307 .01 2 74 72
i 900 517.324 .01 2 74 77
i 900 517.349 .01 2 74 82
i 900 517.366 .01 2 74 85
i 900 517.387 .01 2 74 88
i 900 517.406 .01 2 74 91
i 900 517.446 .01 2 74 95
i 900 517.489 .01 2 74 99
i 900 517.526 .01 2 74 104
i 900 517.568 .01 2 74 108
i 900 517.6   .01 2 83 26
i 900 517.608 .01 2 74 112
i 900 517.708 .01 2 74 109
i 900 517.728 .01 2 74 106
i 900 517.749 .01 2 74 102
i 900 517.769 .01 2 74 99
i 900 517.791 .01 2 74 96
i 900 517.808 .01 2 74 93
i 900 517.829 .01 2 74 90
i 900 517.847 .01 2 74 87
i 900 517.888 .01 2 74 83
i 900 517.949 .01 2 74 80
i 900 518.022 .01 2 83 24
i 900 518.109 .01 2 74 77
i 900 518.148 .01 2 74 74
i 900 518.201 .01 2 74 70
i 900 518.211 .01 2 74 67
i 900 518.23  .01 2 74 63
i 900 518.25  .01 2 74 60
i 900 518.287 .01 2 74 56
i 900 518.309 .01 2 74 53
i 900 518.349 .01 2 74 49
i 900 518.452 .01 2 74 52
i 900 518.472 .01 2 74 56
i 900 518.49  .01 2 74 63
i 900 518.513 .01 2 74 69
i 900 518.531 .01 2 74 74
i 900 518.552 .01 2 74 78
i 900 518.592 .01 2 74 81
i 900 518.734 .01 2 74 84
i 900 518.755 .01 2 74 87
i 900 518.775 .01 2 74 91
i 900 518.796 .01 2 74 95
i 900 518.817 .01 2 74 98
i 900 518.857 .01 2 74 101
i 900 518.916 .01 2 74 105
i 900 519.039 .01 2 74 99
i 900 519.045 .01 2 83 22
i 900 519.058 .01 2 74 93
i 900 519.077 .01 2 74 88
i 900 519.098 .01 2 74 83
i 900 519.119 .01 2 74 80
i 900 519.138 .01 2 74 76
i 900 519.178 .01 2 74 73
i 900 519.341 .01 2 74 69
i 900 519.361 .01 2 74 64
i 900 519.382 .01 2 74 59
i 900 519.405 .01 2 74 56
i 900 519.442 .01 2 74 52
i 900 519.483 .01 2 74 48
i 900 519.582 .01 2 74 54
i 900 519.604 .01 2 74 60
i 900 519.622 .01 2 74 69
i 900 519.644 .01 2 74 79
i 900 519.665 .01 2 74 86
i 900 519.673 .01 2 82 59
i 900 519.683 .01 2 74 91
i 900 519.706 .01 2 74 95
i 900 519.712 .01 2 82 56
i 900 519.724 .01 2 74 98
i 900 519.744 .01 2 74 102
i 900 519.764 .01 2 74 105
i 900 519.773 .01 2 82 53
i 900 519.804 .01 2 74 109
i 900 519.825 .01 2 74 112
i 900 519.843 .01 2 74 115
i 900 519.848 .01 2 83 20
i 900 519.884 .01 2 74 120
i 900 519.894 .01 2 82 50
i 900 519.973 .01 2 82 47
i 900 520.034 .01 2 82 44
i 900 520.067 .01 2 74 117
i 900 520.088 .01 2 74 111
i 900 520.109 .01 2 74 106
i 900 520.13  .01 2 74 101
i 900 520.149 .01 2 74 95
i 900 520.171 .01 2 74 90
i 900 520.189 .01 2 74 86
i 900 520.21  .01 2 74 83
i 900 520.25  .01 2 74 80
i 900 520.31  .01 2 83 18
i 900 520.416 .01 2 82 41
i 900 520.465 .01 2 83 50
i 900 520.492 .01 2 83 17
i 900 520.513 .01 2 74 77
i 900 520.533 .01 2 74 74
i 900 520.552 .01 2 74 69
i 900 520.574 .01 2 74 63
i 900 520.592 .01 2 74 56
i 900 520.613 .01 2 74 52
i 900 520.633 .01 2 74 49
i 900 520.672 .01 2 74 46
i 900 520.698 .01 2 82 38
i 900 520.773 .01 2 74 52
i 900 520.793 .01 2 74 56
i 900 520.814 .01 2 74 62
i 900 520.835 .01 2 74 67
i 900 520.854 .01 2 74 72
i 900 520.875 .01 2 74 76
i 900 520.877 .01 2 82 35
i 900 520.894 .01 2 74 80
i 900 520.914 .01 2 74 83
i 900 520.996 .01 2 74 86
i 900 521.035 .01 2 74 89
i 900 521.054 .01 2 74 92
i 900 521.074 .01 2 74 96
i 900 521.079 .01 2 82 32
i 900 521.096 .01 2 74 100
i 900 521.113 .01 2 83 15
i 900 521.115 .01 2 74 103
i 900 521.158 .01 2 74 106
i 900 521.28  .01 2 82 29
i 900 521.318 .01 2 74 103
i 900 521.337 .01 2 74 99
i 900 521.359 .01 2 74 94
i 900 521.38  .01 2 74 89
i 900 521.398 .01 2 82 26
i 900 521.401 .01 2 74 84
i 900 521.421 .01 2 74 78
i 900 521.44  .01 2 74 73
i 900 521.46  .01 2 74 69
i 900 521.48  .01 2 74 66
i 900 521.6   .01 2 74 63
i 900 521.641 .01 2 74 59
i 900 521.662 .01 2 74 56
i 900 521.682 .01 2 82 23
i 900 521.683 .01 2 74 53
i 900 521.695 .01 2 83 12
i 900 521.704 .01 2 74 49
i 900 521.727 .01 2 74 45
i 900 521.763 .01 2 74 41
i 900 521.884 .01 2 74 45
i 900 521.905 .01 2 74 53
i 900 521.926 .01 2 74 63
i 900 521.948 .01 2 74 71
i 900 521.967 .01 2 74 78
i 900 521.985 .01 2 74 85
i 900 522.006 .01 2 74 90
i 900 522.026 .01 2 74 94
i 900 522.047 .01 2 74 97
i 900 522.065 .01 2 74 100
i 900 522.083 .01 2 74 103
i 900 522.12  .01 2 83 9
i 900 522.124 .01 2 82 22
i 900 522.127 .01 2 74 108
i 900 522.166 .01 2 74 113
i 900 522.202 .01 2 82 19
i 900 522.206 .01 2 74 117
i 900 522.228 .01 2 74 120
i 900 522.244 .01 2 82 16
i 900 522.268 .01 2 74 124
i 900 522.284 .01 2 82 13
i 900 522.324 .01 2 82 9
i 900 522.365 .01 2 82 5
i 900 522.384 .01 2 82 1
i 900 522.388 .01 2 74 121
i 900 522.409 .01 2 74 118
i 900 522.428 .01 2 74 113
i 900 522.449 .01 2 74 108
i 900 522.468 .01 2 74 103
i 900 522.489 .01 2 74 100
i 900 522.507 .01 2 74 97
i 900 522.552 .01 2 74 93
i 900 522.558 .01 2 83 6
i 900 522.588 .01 2 74 90
i 900 522.67  .01 2 74 87
i 900 522.85  .01 2 74 84
i 900 522.892 .01 2 74 79
i 900 522.911 .01 2 74 73
i 900 522.934 .01 2 74 68
i 900 522.951 .01 2 74 64
i 900 523.012 .01 2 74 61
i 900 523.06  .01 2 83 3
i 900 523.262 .01 2 83 0
; the notes of the MIDI file: instrument, start, length, key, velocity
i 1 2.33    0.02   50 101
i 2 2.33    0.02   57 60
i 2 2.33    0.067  57 65
i 1 2.33    0.255  50 81
i 2 2.621   0.097  57 59
i 3 2.621   0.277  45 72
i 2 2.913   0.119  57 56
i 1 2.913   0.34   50 70
i 2 3.204   0.109  57 59
i 3 3.204   0.329  45 69
i 2 3.495   0.133  57 58
i 1 3.495   0.35   50 74
i 2 3.786   0.115  57 59
i 3 3.786   0.352  45 68
i 2 4.078   0.129  57 60
i 1 4.078   0.322  50 74
i 2 4.369   0.109  57 60
i 3 4.369   0.353  45 72
i 2 4.66    0.12   57 65
i 1 4.66    0.351  50 72
i 2 4.951   0.108  57 60
i 3 4.951   0.317  45 70
i 2 5.243   0.112  57 65
i 1 5.243   0.336  50 74
i 2 5.534   0.1    57 62
i 3 5.534   0.312  45 74
i 2 5.825   0.106  57 63
i 1 5.825   0.37   50 72
i 2 6.117   0.103  57 62
i 3 6.117   0.285  45 78
i 2 6.408   0.112  57 64
i 3 6.408   0.292  57 71
i 1 6.408   0.351  50 76
i 2 6.699   0.1    57 62
i 3 6.699   0.306  45 78
i 2 6.99    0.091  57 62
i 1 6.99    0.352  50 76
i 2 7.282   0.093  57 62
i 3 7.282   0.347  45 72
i 2 7.573   0.102  57 64
i 1 7.573   0.352  50 78
i 2 7.864   0.091  57 62
i 3 7.864   0.339  45 74
i 2 8.155   0.093  57 63
i 1 8.155   0.347  50 78
i 2 8.447   0.097  57 62
i 3 8.447   0.325  45 74
i 2 8.738   0.107  57 65
i 1 8.738   0.375  50 81
i 2 9.029   0.092  57 64
i 3 9.029   0.326  45 74
i 2 9.32    0.102  57 67
i 1 9.32    0.345  50 74
i 2 9.612   0.103  57 64
i 3 9.612   0.329  45 76
i 2 9.903   0.114  57 63
i 1 9.903   0.362  50 81
i 2 10.194  0.11   57 63
i 3 10.194  0.32   45 78
i 2 10.485  0.103  57 64
i 1 10.485  0.342  50 85
i 2 10.777  0.114  57 63
i 3 10.777  0.312  45 78
i 2 11.068  0.098  57 65
i 1 11.068  0.174  50 101
i 3 11.068  0.312  57 70
i 3 11.359  0.036  45 81
i 2 11.359  0.09   57 70
i 1 11.359  0.144  50 85
i 1 11.65   0.02   50 101
i 2 11.65   0.02   57 60
i 2 11.65   0.067  57 65
i 1 11.65   0.255  50 81
i 4 11.65   204.517     57 62
i 2 11.942  0.097  57 59
i 3 11.942  0.277  45 72
i 2 12.233  0.119  57 56
i 1 12.233  0.34   50 70
i 2 12.524  0.109  57 59
i 3 12.524  0.329  45 69
i 2 12.816  0.133  57 58
i 1 12.816  0.35   50 74
i 2 13.107  0.115  57 59
i 3 13.107  0.352  45 68
i 2 13.398  0.129  57 60
i 1 13.398  0.322  50 74
i 2 13.689  0.109  57 60
i 3 13.689  0.353  45 72
i 2 13.981  0.12   57 65
i 1 13.981  0.351  50 72
i 2 14.272  0.108  57 60
i 3 14.272  0.317  45 70
i 2 14.563  0.112  57 65
i 1 14.563  0.336  50 74
i 2 14.854  0.1    57 62
i 3 14.854  0.312  45 74
i 2 15.146  0.106  57 63
i 1 15.146  0.37   50 72
i 2 15.437  0.103  57 62
i 3 15.437  0.285  45 78
i 2 15.728  0.112  57 64
i 3 15.728  0.292  57 71
i 1 15.728  0.351  50 76
i 2 16.019  0.1    57 62
i 3 16.019  0.306  45 78
i 2 16.311  0.091  57 62
i 1 16.311  0.352  50 76
i 2 16.602  0.093  57 62
i 3 16.602  0.347  45 72
i 2 16.893  0.102  57 64
i 1 16.893  0.352  50 78
i 2 17.184  0.091  57 62
i 3 17.184  0.339  45 74
i 2 17.476  0.093  57 63
i 1 17.476  0.347  50 78
i 2 17.767  0.097  57 62
i 3 17.767  0.325  45 74
i 2 18.058  0.107  57 65
i 1 18.058  0.375  50 81
i 2 18.35   0.092  57 64
i 3 18.35   0.326  45 74
i 2 18.641  0.102  57 67
i 1 18.641  0.345  50 74
i 2 18.932  0.103  57 64
i 3 18.932  0.329  45 76
i 2 19.223  0.114  57 63
i 1 19.223  0.362  50 81
i 2 19.515  0.11   57 63
i 3 19.515  0.32   45 78
i 2 19.806  0.103  57 64
i 1 19.806  0.342  50 85
i 2 20.097  0.114  57 63
i 3 20.097  0.312  45 78
i 2 20.388  0.098  57 65
i 1 20.388  0.174  50 101
i 3 20.388  0.312  57 70
i 3 20.68   0.036  45 81
i 2 20.68   0.09   57 70
i 1 20.68   0.144  50 85
i 1 20.971  0.02   50 101
i 2 20.971  0.02   57 60
i 5 20.971  0.066  88 67
i 5 20.971  0.066  93 75
i 2 20.971  0.067  57 65
i 1 20.971  0.255  50 81
i 5 21.116  0.076  88 68
i 5 21.116  0.089  93 76
i 2 21.262  0.097  57 59
i 3 21.262  0.277  45 72
i 5 21.408  0.066  88 67
i 5 21.408  0.067  93 79
i 5 21.553  0.078  88 69
i 5 21.553  0.085  93 77
i 2 21.553  0.119  57 56
i 1 21.553  0.34   50 70
i 5 21.845  0.064  88 67
i 5 21.845  0.073  93 75
i 2 21.845  0.109  57 59
i 3 21.845  0.329  45 69
i 5 22.136  0.066  88 69
i 5 22.136  0.069  93 81
i 2 22.136  0.133  57 58
i 1 22.136  0.35   50 74
i 5 22.282  0.068  88 66
i 5 22.282  0.079  93 75
i 2 22.427  0.115  57 59
i 3 22.427  0.352  45 68
i 5 22.573  0.058  88 69
i 5 22.573  0.061  93 81
i 5 22.718  0.062  88 69
i 5 22.718  0.076  93 76
i 2 22.718  0.129  57 60
i 1 22.718  0.322  50 74
i 2 23.01   0.109  57 60
i 3 23.01   0.353  45 72
i 5 23.301  0.058  88 66
i 5 23.301  0.068  93 74
i 2 23.301  0.12   57 65
i 1 23.301  0.351  50 72
i 5 23.447  0.062  88 71
i 5 23.447  0.074  93 77
i 2 23.592  0.108  57 60
i 3 23.592  0.317  45 70
i 5 23.738  0.058  88 72
i 5 23.738  0.058  93 85
i 5 23.883  0.067  88 68
i 5 23.883  0.073  93 79
i 2 23.883  0.112  57 65
i 1 23.883  0.336  50 74
i 5 24.175  0.061  88 73
i 5 24.175  0.066  93 83
i 2 24.175  0.1    57 62
i 3 24.175  0.312  45 74
i 5 24.466  0.05   88 70
i 5 24.466  0.063  93 85
i 2 24.466  0.106  57 63
i 1 24.466  0.37   50 72
i 5 24.612  0.058  88 69
i 5 24.612  0.072  93 77
i 2 24.757  0.103  57 62
i 3 24.757  0.285  45 78
i 5 24.903  0.051  88 68
i 5 24.903  0.066  93 81
i 5 25.049  0.063  88 72
i 5 25.049  0.076  93 78
i 2 25.049  0.112  57 64
i 3 25.049  0.292  57 71
i 1 25.049  0.351  50 76
i 2 25.34   0.1    57 62
i 3 25.34   0.306  45 78
i 5 25.631  0.059  88 69
i 5 25.631  0.062  93 78
i 2 25.631  0.091  57 62
i 1 25.631  0.352  50 76
i 5 25.777  0.068  88 68
i 5 25.777  0.076  93 75
i 2 25.922  0.093  57 62
i 3 25.922  0.347  45 72
i 5 26.068  0.052  88 69
i 5 26.068  0.059  93 81
i 5 26.214  0.066  88 71
i 5 26.214  0.075  93 77
i 2 26.214  0.102  57 64
i 1 26.214  0.352  50 78
i 5 26.505  0.057  88 70
i 5 26.505  0.064  93 81
i 2 26.505  0.091  57 62
i 3 26.505  0.339  45 74
i 5 26.796  0.057  88 72
i 5 26.796  0.061  93 81
i 2 26.796  0.093  57 63
i 1 26.796  0.347  50 78
i 5 26.942  0.063  88 71
i 5 26.942  0.069  93 75
i 2 27.087  0.097  57 62
i 3 27.087  0.325  45 74
i 5 27.233  0.045  88 69
i 5 27.233  0.058  93 81
i 5 27.379  0.064  88 73
i 5 27.379  0.074  93 85
i 2 27.379  0.107  57 65
i 1 27.379  0.375  50 81
i 2 27.67   0.092  57 64
i 3 27.67   0.326  45 74
i 5 27.961  0.05   89 68
i 5 27.961  0.053  96 75
i 2 27.961  0.102  57 67
i 1 27.961  0.345  50 74
i 5 28.107  0.064  89 68
i 5 28.107  0.072  96 75
i 2 28.252  0.103  57 64
i 3 28.252  0.329  45 76
i 5 28.398  0.052  96 90
i 5 28.398  0.058  89 73
i 5 28.544  0.068  89 70
i 5 28.544  0.07   96 81
i 2 28.544  0.114  57 63
i 1 28.544  0.362  50 81
i 5 28.835  0.063  96 87
i 5 28.835  0.067  89 73
i 2 28.835  0.11   57 63
i 3 28.835  0.32   45 78
i 5 29.126  0.063  89 72
i 5 29.126  0.068  96 85
i 2 29.126  0.103  57 64
i 1 29.126  0.342  50 85
i 5 29.272  0.061  89 69
i 5 29.272  0.069  96 83
i 2 29.417  0.114  57 63
i 3 29.417  0.312  45 78
i 5 29.563  0.053  89 71
i 5 29.563  0.053  96 85
i 5 29.709  0.063  89 77
i 5 29.709  0.066  96 83
i 2 29.709  0.098  57 65
i 1 29.709  0.174  50 101
i 3 29.709  0.312  57 70
i 3 30      0.036  45 81
i 2 30      0.09   57 70
i 1 30      0.144  50 85
i 1 30.291  0.02   50 101
i 2 30.291  0.02   57 60
i 5 30.291  0.066  88 57
i 5 30.291  0.066  93 78
i 2 30.291  0.067  57 65
i 5 30.291  0.067  76 101
i 1 30.291  0.255  50 81
i 5 30.437  0.069  76 85
i 5 30.437  0.076  88 55
i 5 30.437  0.089  93 75
i 2 30.583  0.097  57 59
i 3 30.583  0.277  45 72
i 5 30.728  0.066  88 76
i 5 30.728  0.067  93 61
i 5 30.728  0.076  76 90
i 5 30.874  0.078  88 69
i 5 30.874  0.08   69 101
i 5 30.874  0.085  93 77
i 2 30.874  0.119  57 56
i 1 30.874  0.34   50 70
i 5 31.165  0.064  88 67
i 5 31.165  0.073  93 75
i 5 31.165  0.08   69 81
i 2 31.165  0.109  57 59
i 3 31.165  0.329  45 69
i 5 31.456  0.061  76 85
i 5 31.456  0.066  88 69
i 5 31.456  0.069  93 81
i 2 31.456  0.133  57 58
i 1 31.456  0.35   50 74
i 5 31.602  0.066  76 85
i 5 31.602  0.068  88 66
i 5 31.602  0.079  93 75
i 2 31.748  0.115  57 59
i 3 31.748  0.352  45 68
i 5 31.893  0.058  88 69
i 5 31.893  0.061  93 81
i 5 31.893  0.063  76 85
i 5 32.039  0.062  88 69
i 5 32.039  0.076  93 76
i 5 32.039  0.087  79 101
i 2 32.039  0.129  57 60
i 1 32.039  0.322  50 74
i 2 32.33   0.109  57 60
i 3 32.33   0.353  45 72
i 5 32.621  0.058  76 79
i 5 32.621  0.058  88 66
i 5 32.621  0.068  93 74
i 2 32.621  0.12   57 65
i 1 32.621  0.351  50 72
i 5 32.767  0.056  76 79
i 5 32.767  0.062  88 71
i 5 32.767  0.074  93 77
i 2 32.913  0.108  57 60
i 3 32.913  0.317  45 70
i 5 33.058  0.058  88 72
i 5 33.058  0.058  93 85
i 5 33.058  0.064  76 85
i 5 33.204  0.067  88 68
i 5 33.204  0.073  93 79
i 5 33.204  0.083  69 90
i 2 33.204  0.112  57 65
i 1 33.204  0.336  50 74
i 5 33.495  0.061  88 73
i 5 33.495  0.066  93 83
i 5 33.495  0.093  69 90
i 2 33.495  0.1    57 62
i 3 33.495  0.312  45 74
i 5 33.786  0.05   88 70
i 5 33.786  0.063  93 85
i 5 33.786  0.064  76 85
i 2 33.786  0.106  57 63
i 1 33.786  0.37   50 72
i 5 33.932  0.058  88 69
i 5 33.932  0.072  93 77
i 5 33.932  0.08   76 85
i 2 34.078  0.103  57 62
i 3 34.078  0.285  45 78
i 5 34.223  0.051  88 68
i 5 34.223  0.064  76 85
i 5 34.223  0.066  93 81
i 5 34.369  0.063  88 72
i 5 34.369  0.076  93 78
i 5 34.369  0.102  79 101
i 2 34.369  0.112  57 64
i 3 34.369  0.292  57 71
i 1 34.369  0.351  50 76
i 2 34.66   0.1    57 62
i 3 34.66   0.306  45 78
i 5 34.951  0.059  88 69
i 5 34.951  0.062  76 85
i 5 34.951  0.062  93 78
i 2 34.951  0.091  57 62
i 1 34.951  0.352  50 76
i 5 35.097  0.068  88 68
i 5 35.097  0.076  93 75
i 5 35.097  0.084  76 81
i 2 35.243  0.093  57 62
i 3 35.243  0.347  45 72
i 5 35.388  0.052  88 69
i 5 35.388  0.059  93 81
i 5 35.388  0.066  76 90
i 5 35.534  0.066  88 71
i 5 35.534  0.075  93 77
i 2 35.534  0.102  57 64
i 5 35.534  0.108  69 76
i 1 35.534  0.352  50 78
i 5 35.825  0.057  88 70
i 5 35.825  0.064  93 81
i 5 35.825  0.087  69 72
i 2 35.825  0.091  57 62
i 3 35.825  0.339  45 74
i 5 36.116  0.057  88 72
i 5 36.116  0.061  93 81
i 5 36.116  0.063  76 85
i 2 36.116  0.093  57 63
i 1 36.116  0.347  50 78
i 5 36.262  0.063  88 71
i 5 36.262  0.069  93 75
i 5 36.262  0.076  76 81
i 2 36.408  0.097  57 62
i 3 36.408  0.325  45 74
i 5 36.553  0.045  88 69
i 5 36.553  0.058  93 81
i 5 36.553  0.075  76 85
i 5 36.699  0.064  88 73
i 5 36.699  0.074  93 85
i 5 36.699  0.092  79 101
i 2 36.699  0.107  57 65
i 1 36.699  0.375  50 81
i 2 36.99   0.092  57 64
i 3 36.99   0.326  45 74
i 5 37.282  0.05   89 68
i 5 37.282  0.053  96 75
i 2 37.282  0.102  57 67
i 1 37.282  0.345  50 74
i 5 37.427  0.064  89 68
i 5 37.427  0.072  96 75
i 2 37.573  0.103  57 64
i 3 37.573  0.329  45 76
i 5 37.718  0.052  96 90
i 5 37.718  0.058  89 73
i 5 37.864  0.068  89 70
i 5 37.864  0.07   96 81
i 2 37.864  0.114  57 63
i 1 37.864  0.362  50 81
i 5 38.155  0.063  96 87
i 5 38.155  0.067  89 73
i 2 38.155  0.11   57 63
i 3 38.155  0.32   45 78
i 5 38.447  0.063  89 72
i 5 38.447  0.068  96 85
i 2 38.447  0.103  57 64
i 1 38.447  0.342  50 85
i 5 38.592  0.061  89 69
i 5 38.592  0.069  96 83
i 2 38.738  0.114  57 63
i 3 38.738  0.312  45 78
i 5 38.883  0.053  89 71
i 5 38.883  0.053  96 85
i 5 39.029  0.063  89 77
i 5 39.029  0.066  96 83
i 2 39.029  0.098  57 65
i 1 39.029  0.174  50 101
i 3 39.029  0.312  57 70
i 3 39.32   0.036  45 81
i 2 39.32   0.09   57 70
i 1 39.32   0.144  50 85
i 1 39.612  0.02   50 101
i 2 39.612  0.02   57 60
i 5 39.612  0.066  88 67
i 5 39.612  0.066  93 75
i 2 39.612  0.067  57 65
i 1 39.612  0.255  50 81
i 5 39.757  0.076  88 68
i 5 39.757  0.089  93 76
i 2 39.903  0.097  57 59
i 3 39.903  0.277  45 72
i 5 40.049  0.066  88 67
i 5 40.049  0.067  93 79
i 5 40.194  0.078  88 69
i 5 40.194  0.085  93 77
i 2 40.194  0.119  57 56
i 1 40.194  0.34   50 70
i 5 40.485  0.064  88 67
i 5 40.485  0.073  93 75
i 2 40.485  0.109  57 59
i 3 40.485  0.329  45 69
i 5 40.777  0.066  88 69
i 5 40.777  0.069  93 81
i 2 40.777  0.133  57 58
i 1 40.777  0.35   50 74
i 5 40.922  0.068  88 66
i 5 40.922  0.079  93 75
i 2 41.068  0.115  57 59
i 3 41.068  0.352  45 68
i 5 41.214  0.058  88 69
i 5 41.214  0.061  93 81
i 5 41.359  0.062  88 69
i 5 41.359  0.076  93 76
i 2 41.359  0.129  57 60
i 1 41.359  0.322  50 74
i 2 41.65   0.109  57 60
i 3 41.65   0.353  45 72
i 5 41.942  0.058  88 66
i 5 41.942  0.068  93 74
i 2 41.942  0.12   57 65
i 1 41.942  0.351  50 72
i 5 42.087  0.062  88 71
i 5 42.087  0.074  93 77
i 2 42.233  0.108  57 60
i 3 42.233  0.317  45 70
i 5 42.379  0.058  88 72
i 5 42.379  0.058  93 85
i 5 42.524  0.067  88 68
i 5 42.524  0.073  93 79
i 2 42.524  0.112  57 65
i 1 42.524  0.336  50 74
i 5 42.816  0.061  88 73
i 5 42.816  0.066  93 83
i 2 42.816  0.1    57 62
i 3 42.816  0.312  45 74
i 5 43.107  0.05   88 70
i 5 43.107  0.063  93 85
i 2 43.107  0.106  57 63
i 1 43.107  0.37   50 72
i 5 43.252  0.058  88 69
i 5 43.252  0.072  93 77
i 2 43.398  0.103  57 62
i 3 43.398  0.285  45 78
i 5 43.544  0.051  88 68
i 5 43.544  0.066  93 81
i 5 43.689  0.063  88 72
i 5 43.689  0.076  93 78
i 2 43.689  0.112  57 64
i 3 43.689  0.292  57 71
i 1 43.689  0.351  50 76
i 2 43.981  0.1    57 62
i 3 43.981  0.306  45 78
i 5 44.272  0.059  88 69
i 5 44.272  0.062  93 78
i 2 44.272  0.091  57 62
i 1 44.272  0.352  50 76
i 5 44.417  0.068  88 68
i 5 44.417  0.076  93 75
i 2 44.563  0.093  57 62
i 3 44.563  0.347  45 72
i 5 44.709  0.052  88 69
i 5 44.709  0.059  93 81
i 5 44.854  0.066  88 71
i 5 44.854  0.075  93 77
i 2 44.854  0.102  57 64
i 1 44.854  0.352  50 78
i 5 45.146  0.057  88 70
i 5 45.146  0.064  93 81
i 2 45.146  0.091  57 62
i 3 45.146  0.339  45 74
i 5 45.437  0.057  88 72
i 5 45.437  0.061  93 81
i 2 45.437  0.093  57 63
i 1 45.437  0.347  50 78
i 5 45.583  0.063  88 71
i 5 45.583  0.069  93 75
i 2 45.728  0.097  57 62
i 3 45.728  0.325  45 74
i 5 45.874  0.045  88 69
i 5 45.874  0.058  93 81
i 5 46.019  0.064  88 73
i 5 46.019  0.074  93 85
i 2 46.019  0.107  57 65
i 1 46.019  0.375  50 81
i 2 46.311  0.092  57 64
i 3 46.311  0.326  45 74
i 5 46.602  0.05   89 68
i 5 46.602  0.053  96 75
i 2 46.602  0.102  57 67
i 1 46.602  0.345  50 74
i 5 46.748  0.064  89 68
i 5 46.748  0.072  96 75
i 2 46.893  0.103  57 64
i 3 46.893  0.329  45 76
i 5 47.039  0.052  96 90
i 5 47.039  0.058  89 73
i 5 47.184  0.068  89 70
i 5 47.184  0.07   96 81
i 2 47.184  0.114  57 63
i 1 47.184  0.362  50 81
i 5 47.476  0.063  96 87
i 5 47.476  0.067  89 73
i 2 47.476  0.11   57 63
i 3 47.476  0.32   45 78
i 5 47.767  0.063  89 72
i 5 47.767  0.068  96 85
i 2 47.767  0.103  57 64
i 1 47.767  0.342  50 85
i 5 47.913  0.061  89 69
i 5 47.913  0.069  96 83
i 2 48.058  0.114  57 63
i 3 48.058  0.312  45 78
i 5 48.204  0.053  89 71
i 5 48.204  0.053  96 85
i 5 48.349  0.063  89 77
i 5 48.349  0.066  96 83
i 2 48.349  0.098  57 65
i 1 48.349  0.174  50 101
i 3 48.349  0.312  57 70
i 3 48.641  0.036  45 81
i 2 48.641  0.09   57 70
i 1 48.641  0.144  50 85
i 1 48.932  0.02   50 101
i 2 48.932  0.02   57 60
i 5 48.932  0.066  88 57
i 5 48.932  0.066  93 78
i 2 48.932  0.067  57 65
i 5 48.932  0.067  76 101
i 1 48.932  0.255  50 81
i 5 49.078  0.069  76 85
i 5 49.078  0.076  88 55
i 5 49.078  0.089  93 75
i 2 49.223  0.097  57 59
i 3 49.223  0.277  45 72
i 5 49.369  0.066  88 76
i 5 49.369  0.067  93 61
i 5 49.369  0.076  76 90
i 5 49.515  0.078  88 69
i 5 49.515  0.08   69 101
i 5 49.515  0.085  93 77
i 2 49.515  0.119  57 56
i 1 49.515  0.34   50 70
i 5 49.806  0.064  88 67
i 5 49.806  0.073  93 75
i 5 49.806  0.08   69 81
i 2 49.806  0.109  57 59
i 3 49.806  0.329  45 69
i 5 50.097  0.061  76 85
i 5 50.097  0.066  88 69
i 5 50.097  0.069  93 81
i 2 50.097  0.133  57 58
i 1 50.097  0.35   50 74
i 5 50.243  0.066  76 85
i 5 50.243  0.068  88 66
i 5 50.243  0.079  93 75
i 2 50.388  0.115  57 59
i 3 50.388  0.352  45 68
i 5 50.534  0.058  88 69
i 5 50.534  0.061  93 81
i 5 50.534  0.063  76 85
i 5 50.68   0.062  88 69
i 5 50.68   0.076  93 76
i 5 50.68   0.087  79 101
i 2 50.68   0.129  57 60
i 1 50.68   0.322  50 74
i 2 50.971  0.109  57 60
i 3 50.971  0.353  45 72
i 5 51.262  0.058  76 79
i 5 51.262  0.058  88 66
i 5 51.262  0.068  93 74
i 2 51.262  0.12   57 65
i 1 51.262  0.351  50 72
i 5 51.408  0.056  76 79
i 5 51.408  0.062  88 71
i 5 51.408  0.074  93 77
i 2 51.553  0.108  57 60
i 3 51.553  0.317  45 70
i 5 51.699  0.058  88 72
i 5 51.699  0.058  93 85
i 5 51.699  0.064  76 85
i 5 51.845  0.067  88 68
i 5 51.845  0.073  93 79
i 5 51.845  0.083  69 90
i 2 51.845  0.112  57 65
i 1 51.845  0.336  50 74
i 5 52.136  0.061  88 73
i 5 52.136  0.066  93 83
i 5 52.136  0.093  69 90
i 2 52.136  0.1    57 62
i 3 52.136  0.312  45 74
i 5 52.427  0.05   88 70
i 5 52.427  0.063  93 85
i 5 52.427  0.064  76 85
i 2 52.427  0.106  57 63
i 1 52.427  0.37   50 72
i 5 52.573  0.058  88 69
i 5 52.573  0.072  93 77
i 5 52.573  0.08   76 85
i 2 52.718  0.103  57 62
i 3 52.718  0.285  45 78
i 5 52.864  0.051  88 68
i 5 52.864  0.064  76 85
i 5 52.864  0.066  93 81
i 5 53.01   0.063  88 72
i 5 53.01   0.076  93 78
i 5 53.01   0.102  79 101
i 2 53.01   0.112  57 64
i 3 53.01   0.292  57 71
i 1 53.01   0.351  50 76
i 2 53.301  0.1    57 62
i 3 53.301  0.306  45 78
i 5 53.592  0.059  88 69
i 5 53.592  0.062  76 85
i 5 53.592  0.062  93 78
i 2 53.592  0.091  57 62
i 1 53.592  0.352  50 76
i 5 53.738  0.068  88 68
i 5 53.738  0.076  93 75
i 5 53.738  0.084  76 81
i 2 53.883  0.093  57 62
i 3 53.883  0.347  45 72
i 5 54.029  0.052  88 69
i 5 54.029  0.059  93 81
i 5 54.029  0.066  76 90
i 5 54.175  0.066  88 71
i 5 54.175  0.075  93 77
i 2 54.175  0.102  57 64
i 5 54.175  0.108  69 76
i 1 54.175  0.352  50 78
i 5 54.466  0.057  88 70
i 5 54.466  0.064  93 81
i 5 54.466  0.087  69 72
i 2 54.466  0.091  57 62
i 3 54.466  0.339  45 74
i 5 54.757  0.057  88 72
i 5 54.757  0.061  93 81
i 5 54.757  0.063  76 85
i 2 54.757  0.093  57 63
i 1 54.757  0.347  50 78
i 5 54.903  0.063  88 71
i 5 54.903  0.069  93 75
i 5 54.903  0.076  76 81
i 2 55.049  0.097  57 62
i 3 55.049  0.325  45 74
i 5 55.194  0.045  88 69
i 5 55.194  0.058  93 81
i 5 55.194  0.075  76 85
i 5 55.34   0.064  88 73
i 5 55.34   0.074  93 85
i 5 55.34   0.092  79 101
i 2 55.34   0.107  57 65
i 1 55.34   0.375  50 81
i 2 55.631  0.092  57 64
i 3 55.631  0.326  45 74
i 5 55.922  0.05   89 68
i 5 55.922  0.053  96 75
i 2 55.922  0.102  57 67
i 1 55.922  0.345  50 74
i 5 56.068  0.064  89 68
i 5 56.068  0.072  96 75
i 2 56.214  0.103  57 64
i 3 56.214  0.329  45 76
i 5 56.359  0.052  96 90
i 5 56.359  0.058  89 73
i 5 56.505  0.068  89 70
i 5 56.505  0.07   96 81
i 2 56.505  0.114  57 63
i 1 56.505  0.362  50 81
i 5 56.796  0.063  96 87
i 5 56.796  0.067  89 73
i 2 56.796  0.11   57 63
i 3 56.796  0.32   45 78
i 5 57.087  0.063  89 72
i 5 57.087  0.068  96 85
i 2 57.087  0.103  57 64
i 1 57.087  0.342  50 85
i 5 57.233  0.061  89 69
i 5 57.233  0.069  96 83
i 2 57.379  0.114  57 63
i 3 57.379  0.312  45 78
i 5 57.524  0.053  89 71
i 5 57.524  0.053  96 85
i 5 57.67   0.063  89 77
i 5 57.67   0.066  96 83
i 2 57.67   0.098  57 65
i 1 57.67   0.174  50 101
i 3 57.67   0.312  57 70
i 3 57.961  0.036  45 81
i 2 57.961  0.09   57 70
i 1 57.961  0.144  50 85
i 1 58.252  0.02   50 101
i 2 58.252  0.02   57 60
i 5 58.252  0.066  88 67
i 5 58.252  0.066  93 75
i 2 58.252  0.067  57 65
i 1 58.252  0.255  50 81
i 5 58.398  0.076  88 68
i 5 58.398  0.089  93 76
i 2 58.544  0.097  57 59
i 3 58.544  0.277  45 72
i 5 58.689  0.066  88 67
i 5 58.689  0.067  93 79
i 5 58.835  0.078  88 69
i 5 58.835  0.085  93 77
i 2 58.835  0.119  57 56
i 1 58.835  0.34   50 70
i 5 59.126  0.064  88 67
i 5 59.126  0.073  93 75
i 2 59.126  0.109  57 59
i 3 59.126  0.329  45 69
i 5 59.417  0.066  88 69
i 5 59.417  0.069  93 81
i 2 59.417  0.133  57 58
i 1 59.417  0.35   50 74
i 5 59.563  0.068  88 66
i 5 59.563  0.079  93 75
i 2 59.709  0.115  57 59
i 3 59.709  0.352  45 68
i 5 59.854  0.058  88 69
i 5 59.854  0.061  93 81
i 5 60      0.062  88 69
i 5 60      0.076  93 76
i 2 60      0.129  57 60
i 1 60      0.322  50 74
i 2 60.291  0.109  57 60
i 3 60.291  0.353  45 72
i 5 60.582  0.058  88 66
i 5 60.582  0.068  93 74
i 2 60.582  0.12   57 65
i 1 60.582  0.351  50 72
i 5 60.728  0.062  88 71
i 5 60.728  0.074  93 77
i 2 60.874  0.108  57 60
i 3 60.874  0.317  45 70
i 5 61.019  0.058  88 72
i 5 61.019  0.058  93 85
i 5 61.165  0.067  88 68
i 5 61.165  0.073  93 79
i 2 61.165  0.112  57 65
i 1 61.165  0.336  50 74
i 5 61.456  0.061  88 73
i 5 61.456  0.066  93 83
i 2 61.456  0.1    57 62
i 3 61.456  0.312  45 74
i 5 61.748  0.05   88 70
i 5 61.748  0.063  93 85
i 2 61.748  0.106  57 63
i 1 61.748  0.37   50 72
i 5 61.893  0.058  88 69
i 5 61.893  0.072  93 77
i 2 62.039  0.103  57 62
i 3 62.039  0.285  45 78
i 5 62.184  0.051  88 68
i 5 62.184  0.066  93 81
i 5 62.33   0.063  88 72
i 5 62.33   0.076  93 78
i 2 62.33   0.112  57 64
i 3 62.33   0.292  57 71
i 1 62.33   0.351  50 76
i 2 62.621  0.1    57 62
i 3 62.621  0.306  45 78
i 5 62.913  0.059  88 69
i 5 62.913  0.062  93 78
i 2 62.913  0.091  57 62
i 1 62.913  0.352  50 76
i 5 63.058  0.068  88 68
i 5 63.058  0.076  93 75
i 2 63.204  0.093  57 62
i 3 63.204  0.347  45 72
i 5 63.349  0.052  88 69
i 5 63.349  0.059  93 81
i 5 63.495  0.066  88 71
i 5 63.495  0.075  93 77
i 2 63.495  0.102  57 64
i 1 63.495  0.352  50 78
i 5 63.786  0.057  88 70
i 5 63.786  0.064  93 81
i 2 63.786  0.091  57 62
i 3 63.786  0.339  45 74
i 5 64.078  0.057  88 72
i 5 64.078  0.061  93 81
i 2 64.078  0.093  57 63
i 1 64.078  0.347  50 78
i 5 64.223  0.063  88 71
i 5 64.223  0.069  93 75
i 2 64.369  0.097  57 62
i 3 64.369  0.325  45 74
i 5 64.515  0.045  88 69
i 5 64.515  0.058  93 81
i 5 64.66   0.064  88 73
i 5 64.66   0.074  93 85
i 2 64.66   0.107  57 65
i 1 64.66   0.375  50 81
i 2 64.951  0.092  57 64
i 3 64.951  0.326  45 74
i 5 65.243  0.05   89 68
i 5 65.243  0.053  96 75
i 2 65.243  0.102  57 67
i 1 65.243  0.345  50 74
i 5 65.388  0.064  89 68
i 5 65.388  0.072  96 75
i 2 65.534  0.103  57 64
i 3 65.534  0.329  45 76
i 5 65.68   0.052  96 90
i 5 65.68   0.058  89 73
i 5 65.825  0.068  89 70
i 5 65.825  0.07   96 81
i 2 65.825  0.114  57 63
i 1 65.825  0.362  50 81
i 5 66.116  0.063  96 87
i 5 66.116  0.067  89 73
i 2 66.116  0.11   57 63
i 3 66.116  0.32   45 78
i 5 66.408  0.063  89 72
i 5 66.408  0.068  96 85
i 2 66.408  0.103  57 64
i 1 66.408  0.342  50 85
i 5 66.553  0.061  89 69
i 5 66.553  0.069  96 83
i 2 66.699  0.114  57 63
i 3 66.699  0.312  45 78
i 5 66.845  0.053  89 71
i 5 66.845  0.053  96 85
i 5 66.99   0.063  89 77
i 5 66.99   0.066  96 83
i 2 66.99   0.098  57 65
i 1 66.99   0.174  50 101
i 3 66.99   0.312  57 70
i 3 67.282  0.036  45 81
i 2 67.282  0.09   57 70
i 1 67.282  0.144  50 85
i 1 67.573  0.02   50 101
i 2 67.573  0.02   57 60
i 5 67.573  0.066  88 57
i 5 67.573  0.066  93 78
i 2 67.573  0.067  57 65
i 5 67.573  0.067  76 101
i 1 67.573  0.255  50 81
i 5 67.718  0.069  76 85
i 5 67.718  0.076  88 55
i 5 67.718  0.089  93 75
i 2 67.864  0.097  57 59
i 3 67.864  0.277  45 72
i 5 68.01   0.066  88 76
i 5 68.01   0.067  93 61
i 5 68.01   0.076  76 90
i 5 68.155  0.078  88 69
i 5 68.155  0.08   69 101
i 5 68.155  0.085  93 77
i 2 68.155  0.119  57 56
i 1 68.155  0.34   50 70
i 5 68.447  0.064  88 67
i 5 68.447  0.073  93 75
i 5 68.447  0.08   69 81
i 2 68.447  0.109  57 59
i 3 68.447  0.329  45 69
i 5 68.738  0.061  76 85
i 5 68.738  0.066  88 69
i 5 68.738  0.069  93 81
i 2 68.738  0.133  57 58
i 1 68.738  0.35   50 74
i 5 68.883  0.066  76 85
i 5 68.883  0.068  88 66
i 5 68.883  0.079  93 75
i 2 69.029  0.115  57 59
i 3 69.029  0.352  45 68
i 5 69.175  0.058  88 69
i 5 69.175  0.061  93 81
i 5 69.175  0.063  76 85
i 5 69.32   0.062  88 69
i 5 69.32   0.076  93 76
i 5 69.32   0.087  79 101
i 2 69.32   0.129  57 60
i 1 69.32   0.322  50 74
i 2 69.612  0.109  57 60
i 3 69.612  0.353  45 72
i 5 69.903  0.058  76 79
i 5 69.903  0.058  88 66
i 5 69.903  0.068  93 74
i 2 69.903  0.12   57 65
i 1 69.903  0.351  50 72
i 5 70.049  0.056  76 79
i 5 70.049  0.062  88 71
i 5 70.049  0.074  93 77
i 2 70.194  0.108  57 60
i 3 70.194  0.317  45 70
i 5 70.34   0.058  88 72
i 5 70.34   0.058  93 85
i 5 70.34   0.064  76 85
i 5 70.485  0.067  88 68
i 5 70.485  0.073  93 79
i 5 70.485  0.083  69 90
i 2 70.485  0.112  57 65
i 1 70.485  0.336  50 74
i 5 70.777  0.061  88 73
i 5 70.777  0.066  93 83
i 5 70.777  0.093  69 90
i 2 70.777  0.1    57 62
i 3 70.777  0.312  45 74
i 5 71.068  0.05   88 70
i 5 71.068  0.063  93 85
i 5 71.068  0.064  76 85
i 2 71.068  0.106  57 63
i 1 71.068  0.37   50 72
i 5 71.214  0.058  88 69
i 5 71.214  0.072  93 77
i 5 71.214  0.08   76 85
i 2 71.359  0.103  57 62
i 3 71.359  0.285  45 78
i 5 71.505  0.051  88 68
i 5 71.505  0.064  76 85
i 5 71.505  0.066  93 81
i 5 71.65   0.063  88 72
i 5 71.65   0.076  93 78
i 5 71.65   0.102  79 101
i 2 71.65   0.112  57 64
i 3 71.65   0.292  57 71
i 1 71.65   0.351  50 76
i 2 71.942  0.1    57 62
i 3 71.942  0.306  45 78
i 5 72.233  0.059  88 69
i 5 72.233  0.062  76 85
i 5 72.233  0.062  93 78
i 2 72.233  0.091  57 62
i 1 72.233  0.352  50 76
i 5 72.379  0.068  88 68
i 5 72.379  0.076  93 75
i 5 72.379  0.084  76 81
i 2 72.524  0.093  57 62
i 3 72.524  0.347  45 72
i 5 72.67   0.052  88 69
i 5 72.67   0.059  93 81
i 5 72.67   0.066  76 90
i 5 72.815  0.066  88 71
i 5 72.815  0.075  93 77
i 2 72.815  0.102  57 64
i 5 72.815  0.108  69 76
i 1 72.815  0.352  50 78
i 5 73.107  0.057  88 70
i 5 73.107  0.064  93 81
i 5 73.107  0.087  69 72
i 2 73.107  0.091  57 62
i 3 73.107  0.339  45 74
i 5 73.398  0.057  88 72
i 5 73.398  0.061  93 81
i 5 73.398  0.063  76 85
i 2 73.398  0.093  57 63
i 1 73.398  0.347  50 78
i 5 73.544  0.063  88 71
i 5 73.544  0.069  93 75
i 5 73.544  0.076  76 81
i 2 73.689  0.097  57 62
i 3 73.689  0.325  45 74
i 5 73.835  0.045  88 69
i 5 73.835  0.058  93 81
i 5 73.835  0.075  76 85
i 5 73.981  0.064  88 73
i 5 73.981  0.074  93 85
i 5 73.981  0.092  79 101
i 2 73.981  0.107  57 65
i 1 73.981  0.375  50 81
i 2 74.272  0.092  57 64
i 3 74.272  0.326  45 74
i 5 74.563  0.05   89 68
i 5 74.563  0.053  96 75
i 2 74.563  0.102  57 67
i 1 74.563  0.345  50 74
i 5 74.709  0.064  89 68
i 5 74.709  0.072  96 75
i 2 74.854  0.103  57 64
i 3 74.854  0.329  45 76
i 5 75      0.052  96 90
i 5 75      0.058  89 73
i 5 75.146  0.068  89 70
i 5 75.146  0.07   96 81
i 2 75.146  0.114  57 63
i 1 75.146  0.362  50 81
i 5 75.437  0.063  96 87
i 5 75.437  0.067  89 73
i 2 75.437  0.11   57 63
i 3 75.437  0.32   45 78
i 5 75.728  0.063  89 72
i 5 75.728  0.068  96 85
i 2 75.728  0.103  57 64
i 1 75.728  0.342  50 85
i 5 75.874  0.061  89 69
i 5 75.874  0.069  96 83
i 2 76.019  0.114  57 63
i 3 76.019  0.312  45 78
i 5 76.165  0.053  89 71
i 5 76.165  0.053  96 85
i 5 76.311  0.063  89 77
i 5 76.311  0.066  96 83
i 2 76.311  0.098  57 65
i 1 76.311  0.174  50 101
i 3 76.311  0.312  57 70
i 3 76.602  0.036  45 81
i 2 76.602  0.09   57 70
i 1 76.602  0.144  50 85
i 1 76.893  0.02   50 101
i 2 76.893  0.02   57 60
i 5 76.893  0.066  88 67
i 5 76.893  0.066  93 75
i 2 76.893  0.067  57 65
i 1 76.893  0.255  50 81
i 5 77.039  0.076  88 68
i 5 77.039  0.089  93 76
i 2 77.184  0.097  57 59
i 3 77.184  0.277  45 72
i 5 77.33   0.066  88 67
i 5 77.33   0.067  93 79
i 5 77.476  0.078  88 69
i 5 77.476  0.085  93 77
i 2 77.476  0.119  57 56
i 1 77.476  0.34   50 70
i 5 77.767  0.064  88 67
i 5 77.767  0.073  93 75
i 2 77.767  0.109  57 59
i 3 77.767  0.329  45 69
i 5 78.058  0.066  88 69
i 5 78.058  0.069  93 81
i 2 78.058  0.133  57 58
i 1 78.058  0.35   50 74
i 5 78.204  0.068  88 66
i 5 78.204  0.079  93 75
i 2 78.349  0.115  57 59
i 3 78.349  0.352  45 68
i 5 78.495  0.058  88 69
i 5 78.495  0.061  93 81
i 5 78.641  0.062  88 69
i 5 78.641  0.076  93 76
i 2 78.641  0.129  57 60
i 1 78.641  0.322  50 74
i 2 78.932  0.109  57 60
i 3 78.932  0.353  45 72
i 5 79.223  0.058  88 66
i 5 79.223  0.068  93 74
i 2 79.223  0.12   57 65
i 1 79.223  0.351  50 72
i 5 79.369  0.062  88 71
i 5 79.369  0.074  93 77
i 2 79.515  0.108  57 60
i 3 79.515  0.317  45 70
i 5 79.66   0.058  88 72
i 5 79.66   0.058  93 85
i 5 79.806  0.067  88 68
i 5 79.806  0.073  93 79
i 2 79.806  0.112  57 65
i 1 79.806  0.336  50 74
i 5 80.097  0.061  88 73
i 5 80.097  0.066  93 83
i 2 80.097  0.1    57 62
i 3 80.097  0.312  45 74
i 5 80.388  0.05   88 70
i 5 80.388  0.063  93 85
i 2 80.388  0.106  57 63
i 1 80.388  0.37   50 72
i 5 80.534  0.058  88 69
i 5 80.534  0.072  93 77
i 2 80.68   0.103  57 62
i 3 80.68   0.285  45 78
i 5 80.825  0.051  88 68
i 5 80.825  0.066  93 81
i 5 80.971  0.063  88 72
i 5 80.971  0.076  93 78
i 2 80.971  0.112  57 64
i 3 80.971  0.292  57 71
i 1 80.971  0.351  50 76
i 2 81.262  0.1    57 62
i 3 81.262  0.306  45 78
i 5 81.553  0.059  88 69
i 5 81.553  0.062  93 78
i 2 81.553  0.091  57 62
i 1 81.553  0.352  50 76
i 5 81.699  0.068  88 68
i 5 81.699  0.076  93 75
i 2 81.845  0.093  57 62
i 3 81.845  0.347  45 72
i 5 81.99   0.052  88 69
i 5 81.99   0.059  93 81
i 5 82.136  0.066  88 71
i 5 82.136  0.075  93 77
i 2 82.136  0.102  57 64
i 1 82.136  0.352  50 78
i 5 82.427  0.057  88 70
i 5 82.427  0.064  93 81
i 2 82.427  0.091  57 62
i 3 82.427  0.339  45 74
i 5 82.718  0.057  88 72
i 5 82.718  0.061  93 81
i 2 82.718  0.093  57 63
i 1 82.718  0.347  50 78
i 5 82.864  0.063  88 71
i 5 82.864  0.069  93 75
i 2 83.01   0.097  57 62
i 3 83.01   0.325  45 74
i 5 83.155  0.045  88 69
i 5 83.155  0.058  93 81
i 5 83.301  0.064  88 73
i 5 83.301  0.074  93 85
i 2 83.301  0.107  57 65
i 1 83.301  0.375  50 81
i 2 83.592  0.092  57 64
i 3 83.592  0.326  45 74
i 5 83.883  0.05   89 68
i 5 83.883  0.053  96 75
i 2 83.883  0.102  57 67
i 1 83.883  0.345  50 74
i 5 84.029  0.064  89 68
i 5 84.029  0.072  96 75
i 2 84.175  0.103  57 64
i 3 84.175  0.329  45 76
i 5 84.32   0.052  96 90
i 5 84.32   0.058  89 73
i 5 84.466  0.068  89 70
i 5 84.466  0.07   96 81
i 2 84.466  0.114  57 63
i 1 84.466  0.362  50 81
i 5 84.757  0.063  96 87
i 5 84.757  0.067  89 73
i 2 84.757  0.11   57 63
i 3 84.757  0.32   45 78
i 5 85.049  0.063  89 72
i 5 85.049  0.068  96 85
i 2 85.049  0.103  57 64
i 1 85.049  0.342  50 85
i 5 85.194  0.061  89 69
i 5 85.194  0.069  96 83
i 2 85.34   0.114  57 63
i 3 85.34   0.312  45 78
i 5 85.485  0.053  89 71
i 5 85.485  0.053  96 85
i 5 85.631  0.063  89 77
i 5 85.631  0.066  96 83
i 2 85.631  0.098  57 65
i 1 85.631  0.174  50 101
i 3 85.631  0.312  57 70
i 3 85.922  0.036  45 81
i 2 85.922  0.09   57 70
i 1 85.922  0.144  50 85
i 1 86.214  0.02   50 101
i 2 86.214  0.02   57 60
i 5 86.214  0.066  88 57
i 5 86.214  0.066  93 78
i 2 86.214  0.067  57 65
i 5 86.214  0.067  76 101
i 1 86.214  0.255  50 81
i 5 86.359  0.069  76 85
i 5 86.359  0.076  88 55
i 5 86.359  0.089  93 75
i 2 86.505  0.097  57 59
i 3 86.505  0.277  45 72
i 5 86.65   0.066  88 76
i 5 86.65   0.067  93 61
i 5 86.65   0.076  76 90
i 5 86.796  0.078  88 69
i 5 86.796  0.08   69 101
i 5 86.796  0.085  93 77
i 2 86.796  0.119  57 56
i 1 86.796  0.34   50 70
i 5 87.087  0.064  88 67
i 5 87.087  0.073  93 75
i 5 87.087  0.08   69 81
i 2 87.087  0.109  57 59
i 3 87.087  0.329  45 69
i 5 87.379  0.061  76 85
i 5 87.379  0.066  88 69
i 5 87.379  0.069  93 81
i 2 87.379  0.133  57 58
i 1 87.379  0.35   50 74
i 5 87.524  0.066  76 85
i 5 87.524  0.068  88 66
i 5 87.524  0.079  93 75
i 2 87.67   0.115  57 59
i 3 87.67   0.352  45 68
i 5 87.815  0.058  88 69
i 5 87.815  0.061  93 81
i 5 87.815  0.063  76 85
i 5 87.961  0.062  88 69
i 5 87.961  0.076  93 76
i 5 87.961  0.087  79 101
i 2 87.961  0.129  57 60
i 1 87.961  0.322  50 74
i 2 88.252  0.109  57 60
i 3 88.252  0.353  45 72
i 5 88.544  0.058  76 79
i 5 88.544  0.058  88 66
i 5 88.544  0.068  93 74
i 2 88.544  0.12   57 65
i 1 88.544  0.351  50 72
i 5 88.689  0.056  76 79
i 5 88.689  0.062  88 71
i 5 88.689  0.074  93 77
i 2 88.835  0.108  57 60
i 3 88.835  0.317  45 70
i 5 88.981  0.058  88 72
i 5 88.981  0.058  93 85
i 5 88.981  0.064  76 85
i 5 89.126  0.067  88 68
i 5 89.126  0.073  93 79
i 5 89.126  0.083  69 90
i 2 89.126  0.112  57 65
i 1 89.126  0.336  50 74
i 5 89.417  0.061  88 73
i 5 89.417  0.066  93 83
i 5 89.417  0.093  69 90
i 2 89.417  0.1    57 62
i 3 89.417  0.312  45 74
i 5 89.709  0.05   88 70
i 5 89.709  0.063  93 85
i 5 89.709  0.064  76 85
i 2 89.709  0.106  57 63
i 1 89.709  0.37   50 72
i 5 89.854  0.058  88 69
i 5 89.854  0.072  93 77
i 5 89.854  0.08   76 85
i 2 90      0.103  57 62
i 3 90      0.285  45 78
i 5 90.146  0.051  88 68
i 5 90.146  0.064  76 85
i 5 90.146  0.066  93 81
i 5 90.291  0.063  88 72
i 5 90.291  0.076  93 78
i 5 90.291  0.102  79 101
i 2 90.291  0.112  57 64
i 3 90.291  0.292  57 71
i 1 90.291  0.351  50 76
i 2 90.582  0.1    57 62
i 3 90.582  0.306  45 78
i 5 90.874  0.059  88 69
i 5 90.874  0.062  76 85
i 5 90.874  0.062  93 78
i 2 90.874  0.091  57 62
i 1 90.874  0.352  50 76
i 5 91.019  0.068  88 68
i 5 91.019  0.076  93 75
i 5 91.019  0.084  76 81
i 2 91.165  0.093  57 62
i 3 91.165  0.347  45 72
i 5 91.311  0.052  88 69
i 5 91.311  0.059  93 81
i 5 91.311  0.066  76 90
i 5 91.456  0.066  88 71
i 5 91.456  0.075  93 77
i 2 91.456  0.102  57 64
i 5 91.456  0.108  69 76
i 1 91.456  0.352  50 78
i 5 91.748  0.057  88 70
i 5 91.748  0.064  93 81
i 5 91.748  0.087  69 72
i 2 91.748  0.091  57 62
i 3 91.748  0.339  45 74
i 5 92.039  0.057  88 72
i 5 92.039  0.061  93 81
i 5 92.039  0.063  76 85
i 2 92.039  0.093  57 63
i 1 92.039  0.347  50 78
i 5 92.184  0.063  88 71
i 5 92.184  0.069  93 75
i 5 92.184  0.076  76 81
i 2 92.33   0.097  57 62
i 3 92.33   0.325  45 74
i 5 92.476  0.045  88 69
i 5 92.476  0.058  93 81
i 5 92.476  0.075  76 85
i 5 92.621  0.064  88 73
i 5 92.621  0.074  93 85
i 5 92.621  0.092  79 101
i 2 92.621  0.107  57 65
i 1 92.621  0.375  50 81
i 2 92.913  0.092  57 64
i 3 92.913  0.326  45 74
i 5 93.204  0.05   89 68
i 5 93.204  0.053  96 75
i 2 93.204  0.102  57 67
i 1 93.204  0.345  50 74
i 5 93.349  0.064  89 68
i 5 93.349  0.072  96 75
i 2 93.495  0.103  57 64
i 3 93.495  0.329  45 76
i 5 93.641  0.052  96 90
i 5 93.641  0.058  89 73
i 5 93.786  0.068  89 70
i 5 93.786  0.07   96 81
i 2 93.786  0.114  57 63
i 1 93.786  0.362  50 81
i 5 94.078  0.063  96 87
i 5 94.078  0.067  89 73
i 2 94.078  0.11   57 63
i 3 94.078  0.32   45 78
i 5 94.369  0.063  89 72
i 5 94.369  0.068  96 85
i 2 94.369  0.103  57 64
i 1 94.369  0.342  50 85
i 5 94.515  0.061  89 69
i 5 94.515  0.069  96 83
i 2 94.66   0.114  57 63
i 3 94.66   0.312  45 78
i 5 94.806  0.053  89 71
i 5 94.806  0.053  96 85
i 5 94.951  0.063  89 77
i 5 94.951  0.066  96 83
i 2 94.951  0.098  57 65
i 1 94.951  0.174  50 101
i 3 94.951  0.312  57 70
i 3 95.243  0.036  45 81
i 2 95.243  0.09   57 70
i 1 95.243  0.144  50 85
i 1 95.534  0.02   50 101
i 2 95.534  0.02   57 60
i 5 95.534  0.066  88 67
i 5 95.534  0.066  93 75
i 2 95.534  0.067  57 65
i 1 95.534  0.255  50 81
i 5 95.68   0.076  88 68
i 5 95.68   0.089  93 76
i 2 95.825  0.097  57 59
i 3 95.825  0.277  45 72
i 5 95.971  0.066  88 67
i 5 95.971  0.067  93 79
i 5 96.116  0.078  88 69
i 5 96.116  0.085  93 77
i 2 96.116  0.119  57 56
i 1 96.116  0.34   50 70
i 5 96.408  0.064  88 67
i 5 96.408  0.073  93 75
i 2 96.408  0.109  57 59
i 3 96.408  0.329  45 69
i 5 96.699  0.066  88 69
i 5 96.699  0.069  93 81
i 2 96.699  0.133  57 58
i 1 96.699  0.35   50 74
i 5 96.845  0.068  88 66
i 5 96.845  0.079  93 75
i 2 96.99   0.115  57 59
i 3 96.99   0.352  45 68
i 5 97.136  0.058  88 69
i 5 97.136  0.061  93 81
i 5 97.282  0.062  88 69
i 5 97.282  0.076  93 76
i 2 97.282  0.129  57 60
i 1 97.282  0.322  50 74
i 2 97.573  0.109  57 60
i 3 97.573  0.353  45 72
i 5 97.864  0.058  88 66
i 5 97.864  0.068  93 74
i 2 97.864  0.12   57 65
i 1 97.864  0.351  50 72
i 5 98.01   0.062  88 71
i 5 98.01   0.074  93 77
i 2 98.155  0.108  57 60
i 3 98.155  0.317  45 70
i 5 98.301  0.058  88 72
i 5 98.301  0.058  93 85
i 5 98.447  0.067  88 68
i 5 98.447  0.073  93 79
i 2 98.447  0.112  57 65
i 1 98.447  0.336  50 74
i 5 98.738  0.061  88 73
i 5 98.738  0.066  93 83
i 2 98.738  0.1    57 62
i 3 98.738  0.312  45 74
i 5 99.029  0.05   88 70
i 5 99.029  0.063  93 85
i 2 99.029  0.106  57 63
i 1 99.029  0.37   50 72
i 5 99.175  0.058  88 69
i 5 99.175  0.072  93 77
i 2 99.32   0.103  57 62
i 3 99.32   0.285  45 78
i 5 99.466  0.051  88 68
i 5 99.466  0.066  93 81
i 5 99.612  0.063  88 72
i 5 99.612  0.076  93 78
i 2 99.612  0.112  57 64
i 3 99.612  0.292  57 71
i 1 99.612  0.351  50 76
i 2 99.903  0.1    57 62
i 3 99.903  0.306  45 78
i 5 100.194 0.059  88 69
i 5 100.194 0.062  93 78
i 2 100.194 0.091  57 62
i 1 100.194 0.352  50 76
i 5 100.34  0.068  88 68
i 5 100.34  0.076  93 75
i 2 100.485 0.093  57 62
i 3 100.485 0.347  45 72
i 5 100.631 0.052  88 69
i 5 100.631 0.059  93 81
i 5 100.777 0.066  88 71
i 5 100.777 0.075  93 77
i 2 100.777 0.102  57 64
i 1 100.777 0.352  50 78
i 5 101.068 0.057  88 70
i 5 101.068 0.064  93 81
i 2 101.068 0.091  57 62
i 3 101.068 0.339  45 74
i 5 101.359 0.057  88 72
i 5 101.359 0.061  93 81
i 2 101.359 0.093  57 63
i 1 101.359 0.347  50 78
i 5 101.505 0.063  88 71
i 5 101.505 0.069  93 75
i 2 101.65  0.097  57 62
i 3 101.65  0.325  45 74
i 5 101.796 0.045  88 69
i 5 101.796 0.058  93 81
i 5 101.942 0.064  88 73
i 5 101.942 0.074  93 85
i 2 101.942 0.107  57 65
i 1 101.942 0.375  50 81
i 2 102.233 0.092  57 64
i 3 102.233 0.326  45 74
i 5 102.524 0.05   89 68
i 5 102.524 0.053  96 75
i 2 102.524 0.102  57 67
i 1 102.524 0.345  50 74
i 5 102.67  0.064  89 68
i 5 102.67  0.072  96 75
i 2 102.815 0.103  57 64
i 3 102.815 0.329  45 76
i 5 102.961 0.052  96 90
i 5 102.961 0.058  89 73
i 5 103.107 0.068  89 70
i 5 103.107 0.07   96 81
i 2 103.107 0.114  57 63
i 1 103.107 0.362  50 81
i 5 103.398 0.063  96 87
i 5 103.398 0.067  89 73
i 2 103.398 0.11   57 63
i 3 103.398 0.32   45 78
i 5 103.689 0.063  89 72
i 5 103.689 0.068  96 85
i 2 103.689 0.103  57 64
i 1 103.689 0.342  50 85
i 5 103.835 0.061  89 69
i 5 103.835 0.069  96 83
i 2 103.981 0.114  57 63
i 3 103.981 0.312  45 78
i 5 104.126 0.053  89 71
i 5 104.126 0.053  96 85
i 5 104.272 0.063  89 77
i 5 104.272 0.066  96 83
i 2 104.272 0.098  57 65
i 1 104.272 0.174  50 101
i 3 104.272 0.312  57 70
i 3 104.563 0.036  45 81
i 2 104.563 0.09   57 70
i 1 104.563 0.144  50 85
i 1 104.854 0.02   50 101
i 2 104.854 0.02   57 60
i 5 104.854 0.066  88 67
i 5 104.854 0.066  93 75
i 2 104.854 0.067  57 65
i 1 104.854 0.255  50 81
i 5 105     0.076  88 68
i 5 105     0.089  93 76
i 2 105.146 0.097  57 59
i 3 105.146 0.277  45 72
i 5 105.291 0.066  88 67
i 5 105.291 0.067  93 79
i 5 105.437 0.078  88 69
i 5 105.437 0.085  93 77
i 2 105.437 0.119  57 56
i 1 105.437 0.34   50 70
i 5 105.728 0.064  88 67
i 5 105.728 0.073  93 75
i 2 105.728 0.109  57 59
i 3 105.728 0.329  45 69
i 5 106.019 0.066  88 69
i 5 106.019 0.069  93 81
i 2 106.019 0.133  57 58
i 1 106.019 0.35   50 74
i 5 106.165 0.068  88 66
i 5 106.165 0.079  93 75
i 2 106.311 0.115  57 59
i 3 106.311 0.352  45 68
i 5 106.456 0.058  88 69
i 5 106.456 0.061  93 81
i 5 106.602 0.062  88 69
i 5 106.602 0.076  93 76
i 2 106.602 0.129  57 60
i 1 106.602 0.322  50 74
i 2 106.893 0.109  57 60
i 3 106.893 0.353  45 72
i 5 107.184 0.058  88 66
i 5 107.184 0.068  93 74
i 2 107.184 0.12   57 65
i 1 107.184 0.351  50 72
i 5 107.33  0.062  88 71
i 5 107.33  0.074  93 77
i 2 107.476 0.108  57 60
i 3 107.476 0.317  45 70
i 5 107.621 0.058  88 72
i 5 107.621 0.058  93 85
i 5 107.767 0.067  88 68
i 5 107.767 0.073  93 79
i 2 107.767 0.112  57 65
i 1 107.767 0.336  50 74
i 5 108.058 0.061  88 73
i 5 108.058 0.066  93 83
i 2 108.058 0.1    57 62
i 3 108.058 0.312  45 74
i 5 108.349 0.05   88 70
i 5 108.349 0.063  93 85
i 2 108.349 0.106  57 63
i 1 108.349 0.37   50 72
i 5 108.495 0.058  88 69
i 5 108.495 0.072  93 77
i 2 108.641 0.103  57 62
i 3 108.641 0.285  45 78
i 5 108.786 0.051  88 68
i 5 108.786 0.066  93 81
i 5 108.932 0.063  88 72
i 5 108.932 0.076  93 78
i 2 108.932 0.112  57 64
i 3 108.932 0.292  57 71
i 1 108.932 0.351  50 76
i 2 109.223 0.1    57 62
i 3 109.223 0.306  45 78
i 5 109.515 0.059  88 69
i 5 109.515 0.062  93 78
i 2 109.515 0.091  57 62
i 1 109.515 0.352  50 76
i 5 109.66  0.068  88 68
i 5 109.66  0.076  93 75
i 2 109.806 0.093  57 62
i 3 109.806 0.347  45 72
i 5 109.951 0.052  88 69
i 5 109.951 0.059  93 81
i 5 110.097 0.066  88 71
i 5 110.097 0.075  93 77
i 2 110.097 0.102  57 64
i 1 110.097 0.352  50 78
i 5 110.388 0.057  88 70
i 5 110.388 0.064  93 81
i 2 110.388 0.091  57 62
i 3 110.388 0.339  45 74
i 5 110.68  0.057  88 72
i 5 110.68  0.061  93 81
i 2 110.68  0.093  57 63
i 1 110.68  0.347  50 78
i 5 110.825 0.063  88 71
i 5 110.825 0.069  93 75
i 2 110.971 0.097  57 62
i 3 110.971 0.325  45 74
i 5 111.116 0.045  88 69
i 5 111.116 0.058  93 81
i 5 111.262 0.064  88 73
i 5 111.262 0.074  93 85
i 2 111.262 0.107  57 65
i 1 111.262 0.375  50 81
i 2 111.553 0.092  57 64
i 3 111.553 0.326  45 74
i 5 111.845 0.05   89 68
i 5 111.845 0.053  96 75
i 2 111.845 0.102  57 67
i 1 111.845 0.345  50 74
i 5 111.99  0.064  89 68
i 5 111.99  0.072  96 75
i 2 112.136 0.103  57 64
i 3 112.136 0.329  45 76
i 5 112.282 0.052  96 90
i 5 112.282 0.058  89 73
i 5 112.427 0.068  89 70
i 5 112.427 0.07   96 81
i 2 112.427 0.114  57 63
i 1 112.427 0.362  50 81
i 5 112.718 0.063  96 87
i 5 112.718 0.067  89 73
i 2 112.718 0.11   57 63
i 3 112.718 0.32   45 78
i 5 113.01  0.063  89 72
i 5 113.01  0.068  96 85
i 2 113.01  0.103  57 64
i 1 113.01  0.342  50 85
i 5 113.155 0.061  89 69
i 5 113.155 0.069  96 83
i 2 113.301 0.114  57 63
i 3 113.301 0.312  45 78
i 5 113.447 0.053  89 71
i 5 113.447 0.053  96 85
i 5 113.592 0.063  89 77
i 5 113.592 0.066  96 83
i 2 113.592 0.098  57 65
i 1 113.592 0.174  50 101
i 3 113.592 0.312  57 70
i 3 113.883 0.036  45 81
i 2 113.883 0.09   57 70
i 1 113.883 0.144  50 85
i 1 114.175 0.02   50 101
i 2 114.175 0.02   57 60
i 5 114.175 0.066  88 67
i 5 114.175 0.066  93 75
i 2 114.175 0.067  57 65
i 1 114.175 0.255  50 81
i 5 114.32  0.076  88 68
i 5 114.32  0.089  93 76
i 2 114.466 0.097  57 59
i 3 114.466 0.277  45 72
i 5 114.612 0.066  88 67
i 5 114.612 0.067  93 79
i 5 114.757 0.078  88 69
i 5 114.757 0.085  93 77
i 2 114.757 0.119  57 56
i 1 114.757 0.34   50 70
i 5 115.048 0.064  88 67
i 5 115.048 0.073  93 75
i 2 115.048 0.109  57 59
i 3 115.048 0.329  45 69
i 5 115.34  0.066  88 69
i 5 115.34  0.069  93 81
i 2 115.34  0.133  57 58
i 1 115.34  0.35   50 74
i 5 115.485 0.068  88 66
i 5 115.485 0.079  93 75
i 2 115.631 0.115  57 59
i 3 115.631 0.352  45 68
i 5 115.777 0.058  88 69
i 5 115.777 0.061  93 81
i 5 115.922 0.062  88 69
i 5 115.922 0.076  93 76
i 2 115.922 0.129  57 60
i 1 115.922 0.322  50 74
i 2 116.214 0.109  57 60
i 3 116.214 0.353  45 72
i 5 116.505 0.058  88 66
i 5 116.505 0.068  93 74
i 2 116.505 0.12   57 65
i 1 116.505 0.351  50 72
i 5 116.65  0.062  88 71
i 5 116.65  0.074  93 77
i 2 116.796 0.108  57 60
i 3 116.796 0.317  45 70
i 5 116.942 0.058  88 72
i 5 116.942 0.058  93 85
i 5 117.087 0.067  88 68
i 5 117.087 0.073  93 79
i 2 117.087 0.112  57 65
i 1 117.087 0.336  50 74
i 5 117.379 0.061  88 73
i 5 117.379 0.066  93 83
i 2 117.379 0.1    57 62
i 3 117.379 0.312  45 74
i 5 117.67  0.05   88 70
i 5 117.67  0.063  93 85
i 2 117.67  0.106  57 63
i 1 117.67  0.37   50 72
i 5 117.815 0.058  88 69
i 5 117.815 0.072  93 77
i 2 117.961 0.103  57 62
i 3 117.961 0.285  45 78
i 5 118.107 0.051  88 68
i 5 118.107 0.066  93 81
i 5 118.252 0.063  88 72
i 5 118.252 0.076  93 78
i 2 118.252 0.112  57 64
i 3 118.252 0.292  57 71
i 1 118.252 0.351  50 76
i 2 118.544 0.1    57 62
i 3 118.544 0.306  45 78
i 5 118.835 0.059  88 69
i 5 118.835 0.062  93 78
i 2 118.835 0.091  57 62
i 1 118.835 0.352  50 76
i 5 118.981 0.068  88 68
i 5 118.981 0.076  93 75
i 2 119.126 0.093  57 62
i 3 119.126 0.347  45 72
i 5 119.272 0.052  88 69
i 5 119.272 0.059  93 81
i 5 119.417 0.066  88 71
i 5 119.417 0.075  93 77
i 2 119.417 0.102  57 64
i 1 119.417 0.352  50 78
i 5 119.709 0.057  88 70
i 5 119.709 0.064  93 81
i 2 119.709 0.091  57 62
i 3 119.709 0.339  45 74
i 5 120     0.057  88 72
i 5 120     0.061  93 81
i 2 120     0.093  57 63
i 1 120     0.347  50 78
i 5 120.146 0.063  88 71
i 5 120.146 0.069  93 75
i 2 120.291 0.097  57 62
i 3 120.291 0.325  45 74
i 5 120.437 0.045  88 69
i 5 120.437 0.058  93 81
i 5 120.582 0.064  88 73
i 5 120.582 0.074  93 85
i 2 120.582 0.107  57 65
i 1 120.582 0.375  50 81
i 2 120.874 0.092  57 64
i 3 120.874 0.326  45 74
i 5 121.165 0.05   89 68
i 5 121.165 0.053  96 75
i 2 121.165 0.102  57 67
i 1 121.165 0.345  50 74
i 5 121.311 0.064  89 68
i 5 121.311 0.072  96 75
i 2 121.456 0.103  57 64
i 3 121.456 0.329  45 76
i 5 121.602 0.052  96 90
i 5 121.602 0.058  89 73
i 5 121.748 0.068  89 70
i 5 121.748 0.07   96 81
i 2 121.748 0.114  57 63
i 1 121.748 0.362  50 81
i 5 122.039 0.063  96 87
i 5 122.039 0.067  89 73
i 2 122.039 0.11   57 63
i 3 122.039 0.32   45 78
i 5 122.33  0.063  89 72
i 5 122.33  0.068  96 85
i 2 122.33  0.103  57 64
i 1 122.33  0.342  50 85
i 5 122.476 0.061  89 69
i 5 122.476 0.069  96 83
i 2 122.621 0.114  57 63
i 3 122.621 0.312  45 78
i 5 122.767 0.053  89 71
i 5 122.767 0.053  96 85
i 5 122.913 0.063  89 77
i 5 122.913 0.066  96 83
i 2 122.913 0.098  57 65
i 1 122.913 0.174  50 101
i 3 122.913 0.312  57 70
i 3 123.204 0.036  45 81
i 2 123.204 0.09   57 70
i 1 123.204 0.144  50 85
i 1 123.495 0.02   50 101
i 2 123.495 0.02   57 60
i 5 123.495 0.066  88 67
i 5 123.495 0.066  93 75
i 2 123.495 0.067  57 65
i 1 123.495 0.255  50 81
i 5 123.641 0.076  88 68
i 5 123.641 0.089  93 76
i 2 123.786 0.097  57 59
i 3 123.786 0.277  45 72
i 5 123.932 0.066  88 67
i 5 123.932 0.067  93 79
i 5 124.078 0.078  88 69
i 5 124.078 0.085  93 77
i 2 124.078 0.119  57 56
i 1 124.078 0.34   50 70
i 5 124.369 0.064  88 67
i 5 124.369 0.073  93 75
i 2 124.369 0.109  57 59
i 3 124.369 0.329  45 69
i 5 124.66  0.066  88 69
i 5 124.66  0.069  93 81
i 2 124.66  0.133  57 58
i 1 124.66  0.35   50 74
i 5 124.806 0.068  88 66
i 5 124.806 0.079  93 75
i 2 124.951 0.115  57 59
i 3 124.951 0.352  45 68
i 5 125.097 0.058  88 69
i 5 125.097 0.061  93 81
i 5 125.243 0.062  88 69
i 5 125.243 0.076  93 76
i 2 125.243 0.129  57 60
i 1 125.243 0.322  50 74
i 2 125.534 0.109  57 60
i 3 125.534 0.353  45 72
i 5 125.825 0.058  88 66
i 5 125.825 0.068  93 74
i 2 125.825 0.12   57 65
i 1 125.825 0.351  50 72
i 5 125.971 0.062  88 71
i 5 125.971 0.074  93 77
i 2 126.116 0.108  57 60
i 3 126.116 0.317  45 70
i 5 126.262 0.058  88 72
i 5 126.262 0.058  93 85
i 5 126.408 0.067  88 68
i 5 126.408 0.073  93 79
i 2 126.408 0.112  57 65
i 1 126.408 0.336  50 74
i 5 126.699 0.061  88 73
i 5 126.699 0.066  93 83
i 2 126.699 0.1    57 62
i 3 126.699 0.312  45 74
i 5 126.99  0.05   88 70
i 5 126.99  0.063  93 85
i 2 126.99  0.106  57 63
i 1 126.99  0.37   50 72
i 5 127.136 0.058  88 69
i 5 127.136 0.072  93 77
i 2 127.281 0.103  57 62
i 3 127.281 0.285  45 78
i 5 127.427 0.051  88 68
i 5 127.427 0.066  93 81
i 5 127.573 0.063  88 72
i 5 127.573 0.076  93 78
i 2 127.573 0.112  57 64
i 3 127.573 0.292  57 71
i 1 127.573 0.351  50 76
i 2 127.864 0.1    57 62
i 3 127.864 0.306  45 78
i 5 128.155 0.059  88 69
i 5 128.155 0.062  93 78
i 2 128.155 0.091  57 62
i 1 128.155 0.352  50 76
i 5 128.301 0.068  88 68
i 5 128.301 0.076  93 75
i 2 128.447 0.093  57 62
i 3 128.447 0.347  45 72
i 5 128.592 0.052  88 69
i 5 128.592 0.059  93 81
i 5 128.738 0.066  88 71
i 5 128.738 0.075  93 77
i 2 128.738 0.102  57 64
i 1 128.738 0.352  50 78
i 5 129.029 0.057  88 70
i 5 129.029 0.064  93 81
i 2 129.029 0.091  57 62
i 3 129.029 0.339  45 74
i 5 129.32  0.057  88 72
i 5 129.32  0.061  93 81
i 2 129.32  0.093  57 63
i 1 129.32  0.347  50 78
i 5 129.466 0.063  88 71
i 5 129.466 0.069  93 75
i 2 129.612 0.097  57 62
i 3 129.612 0.325  45 74
i 5 129.757 0.045  88 69
i 5 129.757 0.058  93 81
i 5 129.903 0.064  88 73
i 5 129.903 0.074  93 85
i 2 129.903 0.107  57 65
i 1 129.903 0.375  50 81
i 2 130.194 0.092  57 64
i 3 130.194 0.326  45 74
i 5 130.485 0.05   89 68
i 5 130.485 0.053  96 75
i 2 130.485 0.102  57 67
i 1 130.485 0.345  50 74
i 5 130.631 0.064  89 68
i 5 130.631 0.072  96 75
i 2 130.777 0.103  57 64
i 3 130.777 0.329  45 76
i 5 130.922 0.052  96 90
i 5 130.922 0.058  89 73
i 5 131.068 0.068  89 70
i 5 131.068 0.07   96 81
i 2 131.068 0.114  57 63
i 1 131.068 0.362  50 81
i 5 131.359 0.063  96 87
i 5 131.359 0.067  89 73
i 2 131.359 0.11   57 63
i 3 131.359 0.32   45 78
i 5 131.65  0.063  89 72
i 5 131.65  0.068  96 85
i 2 131.65  0.103  57 64
i 1 131.65  0.342  50 85
i 5 131.796 0.141  89 64
i 5 131.796 0.141  96 64
i 2 131.942 0.114  57 63
i 3 131.942 0.312  45 78
i 5 132.087 0.053  89 71
i 5 132.087 0.053  96 85
i 5 132.233 0.063  89 77
i 5 132.233 0.066  96 83
i 2 132.233 0.098  57 65
i 1 132.233 0.174  50 101
i 3 132.233 0.312  57 70
i 3 132.524 0.036  45 81
i 5 132.524 0.063  89 77
i 5 132.524 0.066  96 83
i 2 132.524 0.09   57 70
i 1 132.524 0.144  50 85
i 1 132.815 0.02   50 101
i 2 132.815 0.02   57 60
i 2 132.815 0.067  57 65
i 5 132.815 0.067  76 101
i 6 132.815 0.106  60 101
i 1 132.815 0.255  50 81
i 5 132.961 0.069  76 85
i 2 133.107 0.097  57 59
i 3 133.107 0.277  45 72
i 5 133.252 0.076  76 90
i 6 133.252 0.079  60 101
i 5 133.398 0.08   69 101
i 6 133.398 0.103  60 101
i 2 133.398 0.119  57 56
i 1 133.398 0.34   50 70
i 6 133.689 0.079  60 101
i 5 133.689 0.08   69 81
i 2 133.689 0.109  57 59
i 3 133.689 0.329  45 69
i 5 133.981 0.061  76 85
i 6 133.981 0.096  60 101
i 2 133.981 0.133  57 58
i 1 133.981 0.35   50 74
i 5 134.126 0.066  76 85
i 2 134.272 0.115  57 59
i 3 134.272 0.352  45 68
i 5 134.417 0.063  76 85
i 6 134.417 0.075  60 101
i 5 134.563 0.087  79 101
i 6 134.563 0.101  60 113
i 2 134.563 0.129  57 60
i 1 134.563 0.322  50 74
i 6 134.854 0.083  60 101
i 2 134.854 0.109  57 60
i 3 134.854 0.353  45 72
i 5 135.146 0.058  76 79
i 6 135.146 0.101  60 101
i 2 135.146 0.12   57 65
i 1 135.146 0.351  50 72
i 5 135.291 0.056  76 79
i 2 135.437 0.108  57 60
i 3 135.437 0.317  45 70
i 5 135.582 0.064  76 85
i 6 135.582 0.076  60 101
i 5 135.728 0.083  69 90
i 6 135.728 0.093  60 113
i 2 135.728 0.112  57 65
i 1 135.728 0.336  50 74
i 6 136.019 0.081  60 101
i 5 136.019 0.093  69 90
i 2 136.019 0.1    57 62
i 3 136.019 0.312  45 74
i 5 136.311 0.064  76 85
i 6 136.311 0.095  60 101
i 2 136.311 0.106  57 63
i 1 136.311 0.37   50 72
i 5 136.456 0.08   76 85
i 2 136.602 0.103  57 62
i 3 136.602 0.285  45 78
i 5 136.748 0.064  76 85
i 6 136.748 0.08   60 101
i 6 136.893 0.095  60 126
i 5 136.893 0.102  79 101
i 2 136.893 0.112  57 64
i 3 136.893 0.292  57 71
i 1 136.893 0.351  50 76
i 6 137.184 0.081  60 101
i 2 137.184 0.1    57 62
i 3 137.184 0.306  45 78
i 5 137.476 0.062  76 85
i 6 137.476 0.083  60 113
i 2 137.476 0.091  57 62
i 1 137.476 0.352  50 76
i 5 137.621 0.084  76 81
i 2 137.767 0.093  57 62
i 3 137.767 0.347  45 72
i 5 137.913 0.066  76 90
i 6 137.913 0.07   60 90
i 6 138.058 0.096  60 113
i 2 138.058 0.102  57 64
i 5 138.058 0.108  69 76
i 1 138.058 0.352  50 78
i 6 138.349 0.079  60 101
i 5 138.349 0.087  69 72
i 2 138.349 0.091  57 62
i 3 138.349 0.339  45 74
i 5 138.641 0.063  76 85
i 6 138.641 0.089  60 113
i 2 138.641 0.093  57 63
i 1 138.641 0.347  50 78
i 5 138.786 0.076  76 81
i 2 138.932 0.097  57 62
i 3 138.932 0.325  45 74
i 6 139.078 0.072  60 101
i 5 139.078 0.075  76 85
i 6 139.223 0.089  60 113
i 5 139.223 0.092  79 101
i 2 139.223 0.107  57 65
i 1 139.223 0.375  50 81
i 6 139.514 0.08   60 101
i 2 139.514 0.092  57 64
i 3 139.514 0.326  45 74
i 5 139.806 0.067  76 101
i 6 139.806 0.096  60 126
i 2 139.806 0.102  57 67
i 1 139.806 0.345  50 74
i 5 139.951 0.069  76 85
i 2 140.097 0.103  57 64
i 3 140.097 0.329  45 76
i 6 140.243 0.074  60 90
i 5 140.243 0.076  76 90
i 5 140.388 0.08   69 101
i 6 140.388 0.097  60 113
i 2 140.388 0.114  57 63
i 1 140.388 0.362  50 81
i 5 140.68  0.08   69 81
i 6 140.68  0.09   60 90
i 2 140.68  0.11   57 63
i 3 140.68  0.32   45 78
i 5 140.971 0.061  76 85
i 6 140.971 0.1    60 101
i 2 140.971 0.103  57 64
i 1 140.971 0.342  50 85
i 5 141.116 0.066  76 85
i 2 141.262 0.114  57 63
i 3 141.262 0.312  45 78
i 5 141.408 0.063  76 85
i 6 141.408 0.078  60 90
i 5 141.553 0.087  79 101
i 2 141.553 0.098  57 65
i 6 141.553 0.101  60 126
i 1 141.553 0.174  50 101
i 3 141.553 0.312  57 70
i 3 141.845 0.036  45 81
i 6 141.845 0.079  60 113
i 2 141.845 0.09   57 70
i 1 141.845 0.144  50 85
i 1 142.136 0.02   50 101
i 2 142.136 0.02   57 60
i 5 142.136 0.058  76 79
i 2 142.136 0.067  57 65
i 1 142.136 0.255  50 81
i 3 142.136 0.37   64 113
i 5 142.281 0.056  76 79
i 2 142.427 0.097  57 59
i 5 142.573 0.064  76 85
i 5 142.718 0.083  69 90
i 3 142.718 0.09   64 113
i 2 142.718 0.119  57 56
i 1 142.718 0.34   50 70
i 3 143.01  0.087  64 113
i 5 143.01  0.093  69 90
i 2 143.01  0.109  57 59
i 5 143.301 0.064  76 85
i 2 143.301 0.133  57 58
i 3 143.301 0.345  64 126
i 1 143.301 0.35   50 74
i 5 143.447 0.08   76 85
i 2 143.592 0.115  57 59
i 5 143.738 0.064  76 85
i 3 143.883 0.086  64 126
i 5 143.883 0.102  79 101
i 2 143.883 0.129  57 60
i 1 143.883 0.322  50 74
i 3 144.175 0.083  64 113
i 2 144.175 0.109  57 60
i 5 144.466 0.062  76 85
i 2 144.466 0.12   57 65
i 1 144.466 0.351  50 72
i 3 144.466 0.369  64 113
i 5 144.612 0.084  76 81
i 2 144.757 0.108  57 60
i 5 144.903 0.066  76 90
i 3 145.048 0.083  64 101
i 5 145.048 0.108  69 76
i 2 145.048 0.112  57 65
i 1 145.048 0.336  50 74
i 3 145.34  0.086  64 101
i 5 145.34  0.087  69 72
i 2 145.34  0.1    57 62
i 5 145.631 0.063  76 85
i 2 145.631 0.106  57 63
i 3 145.631 0.339  64 101
i 1 145.631 0.37   50 72
i 5 145.777 0.076  76 81
i 2 145.922 0.103  57 62
i 5 146.068 0.075  76 85
i 3 146.214 0.074  64 113
i 5 146.214 0.092  79 101
i 2 146.214 0.112  57 64
i 1 146.214 0.351  50 76
i 3 146.505 0.074  64 113
i 2 146.505 0.1    57 62
i 5 146.796 0.067  76 101
i 2 146.796 0.091  57 62
i 3 146.796 0.326  64 113
i 1 146.796 0.352  50 76
i 5 146.942 0.069  76 85
i 2 147.087 0.093  57 62
i 5 147.233 0.076  76 90
i 3 147.379 0.075  64 113
i 5 147.379 0.08   69 101
i 2 147.379 0.102  57 64
i 1 147.379 0.352  50 78
i 3 147.67  0.072  64 113
i 5 147.67  0.08   69 81
i 2 147.67  0.091  57 62
i 5 147.961 0.061  76 85
i 2 147.961 0.093  57 63
i 3 147.961 0.319  64 113
i 1 147.961 0.347  50 78
i 5 148.107 0.066  76 85
i 2 148.252 0.097  57 62
i 5 148.398 0.063  76 85
i 3 148.544 0.073  64 113
i 5 148.544 0.087  79 101
i 2 148.544 0.107  57 65
i 1 148.544 0.375  50 81
i 3 148.835 0.08   64 113
i 2 148.835 0.092  57 64
i 5 149.126 0.058  76 79
i 2 149.126 0.102  57 67
i 3 149.126 0.319  64 113
i 1 149.126 0.345  50 74
i 5 149.272 0.056  76 79
i 2 149.417 0.103  57 64
i 5 149.563 0.064  76 85
i 3 149.709 0.079  64 126
i 5 149.709 0.083  69 90
i 2 149.709 0.114  57 63
i 1 149.709 0.362  50 81
i 3 150     0.08   64 113
i 5 150     0.093  69 90
i 2 150     0.11   57 63
i 5 150.291 0.064  76 85
i 2 150.291 0.103  57 64
i 1 150.291 0.342  50 85
i 3 150.291 0.362  64 113
i 5 150.437 0.08   76 85
i 2 150.582 0.114  57 63
i 5 150.728 0.064  76 85
i 3 150.874 0.083  64 113
i 2 150.874 0.098  57 65
i 5 150.874 0.102  79 101
i 1 150.874 0.174  50 101
i 3 151.165 0.08   64 113
i 2 151.165 0.09   57 70
i 1 151.165 0.144  50 85
i 1 151.456 0.02   50 101
i 2 151.456 0.02   57 60
i 5 151.456 0.062  76 85
i 2 151.456 0.067  57 65
i 1 151.456 0.255  50 81
i 3 151.456 0.325  64 113
i 5 151.602 0.084  76 81
i 2 151.748 0.097  57 59
i 5 151.893 0.066  76 90
i 5 152.039 0.066  88 67
i 5 152.039 0.066  93 75
i 3 152.039 0.083  64 113
i 5 152.039 0.108  69 76
i 2 152.039 0.119  57 56
i 1 152.039 0.34   50 70
i 5 152.184 0.076  88 68
i 5 152.184 0.089  93 76
i 3 152.33  0.08   64 113
i 5 152.33  0.087  69 72
i 2 152.33  0.109  57 59
i 5 152.476 0.066  88 67
i 5 152.476 0.067  93 79
i 5 152.621 0.063  76 85
i 5 152.621 0.078  88 69
i 5 152.621 0.085  93 77
i 2 152.621 0.133  57 58
i 3 152.621 0.343  64 113
i 1 152.621 0.35   50 74
i 5 152.767 0.076  76 81
i 5 152.913 0.064  88 67
i 5 152.913 0.073  93 75
i 2 152.913 0.115  57 59
i 5 153.058 0.075  76 85
i 5 153.204 0.066  88 69
i 5 153.204 0.069  93 81
i 3 153.204 0.092  64 113
i 5 153.204 0.092  79 101
i 2 153.204 0.129  57 60
i 1 153.204 0.322  50 74
i 5 153.349 0.068  88 66
i 5 153.349 0.079  93 75
i 3 153.495 0.084  64 90
i 2 153.495 0.109  57 60
i 5 153.641 0.058  88 69
i 5 153.641 0.061  93 81
i 5 153.786 0.062  88 69
i 5 153.786 0.067  76 101
i 5 153.786 0.076  93 76
i 2 153.786 0.12   57 65
i 1 153.786 0.351  50 72
i 3 153.786 0.354  64 113
i 5 153.932 0.069  76 85
i 2 154.078 0.108  57 60
i 5 154.223 0.076  76 90
i 5 154.369 0.058  88 66
i 5 154.369 0.068  93 74
i 5 154.369 0.08   69 101
i 3 154.369 0.081  64 113
i 2 154.369 0.112  57 65
i 1 154.369 0.336  50 74
i 5 154.514 0.062  88 71
i 5 154.514 0.074  93 77
i 3 154.66  0.08   64 113
i 5 154.66  0.08   69 81
i 2 154.66  0.1    57 62
i 5 154.806 0.058  88 72
i 5 154.806 0.058  93 85
i 5 154.951 0.061  76 85
i 5 154.951 0.067  88 68
i 5 154.951 0.073  93 79
i 2 154.951 0.106  57 63
i 3 154.951 0.318  64 101
i 1 154.951 0.37   50 72
i 5 155.097 0.066  76 85
i 5 155.243 0.061  88 73
i 5 155.243 0.066  93 83
i 2 155.243 0.103  57 62
i 5 155.388 0.063  76 85
i 5 155.534 0.05   88 70
i 5 155.534 0.063  93 85
i 5 155.534 0.087  79 101
i 3 155.534 0.091  64 113
i 2 155.534 0.112  57 64
i 1 155.534 0.351  50 76
i 5 155.68  0.058  88 69
i 5 155.68  0.072  93 77
i 3 155.825 0.084  64 101
i 2 155.825 0.1    57 62
i 5 155.971 0.051  88 68
i 5 155.971 0.066  93 81
i 5 156.116 0.058  76 79
i 5 156.116 0.063  88 72
i 5 156.116 0.076  93 78
i 2 156.116 0.091  57 62
i 3 156.116 0.322  64 101
i 1 156.116 0.352  50 76
i 5 156.262 0.056  76 79
i 2 156.408 0.093  57 62
i 5 156.553 0.064  76 85
i 5 156.699 0.059  88 69
i 5 156.699 0.062  93 78
i 5 156.699 0.083  69 90
i 3 156.699 0.089  64 113
i 2 156.699 0.102  57 64
i 1 156.699 0.352  50 78
i 5 156.845 0.068  88 68
i 5 156.845 0.076  93 75
i 3 156.99  0.08   64 101
i 2 156.99  0.091  57 62
i 5 156.99  0.093  69 90
i 5 157.136 0.052  88 69
i 5 157.136 0.059  93 81
i 5 157.281 0.064  76 85
i 5 157.281 0.066  88 71
i 5 157.281 0.075  93 77
i 2 157.281 0.093  57 63
i 3 157.281 0.346  64 101
i 1 157.281 0.347  50 78
i 5 157.427 0.08   76 85
i 5 157.573 0.057  88 70
i 5 157.573 0.064  93 81
i 2 157.573 0.097  57 62
i 5 157.718 0.064  76 85
i 5 157.864 0.057  88 72
i 5 157.864 0.061  93 81
i 3 157.864 0.092  64 90
i 5 157.864 0.102  79 101
i 2 157.864 0.107  57 65
i 1 157.864 0.375  50 81
i 5 158.01  0.063  88 71
i 5 158.01  0.069  93 75
i 3 158.155 0.081  64 90
i 2 158.155 0.092  57 64
i 5 158.301 0.045  88 69
i 5 158.301 0.058  93 81
i 5 158.447 0.062  76 85
i 5 158.447 0.064  88 73
i 5 158.447 0.074  93 85
i 2 158.447 0.102  57 67
i 3 158.447 0.342  64 113
i 1 158.447 0.345  50 74
i 5 158.592 0.084  76 81
i 2 158.738 0.103  57 64
i 5 158.883 0.066  76 90
i 5 159.029 0.05   89 68
i 5 159.029 0.053  96 75
i 3 159.029 0.08   64 113
i 5 159.029 0.108  69 76
i 2 159.029 0.114  57 63
i 1 159.029 0.362  50 81
i 5 159.175 0.064  89 68
i 5 159.175 0.072  96 75
i 3 159.32  0.072  64 113
i 5 159.32  0.087  69 72
i 2 159.32  0.11   57 63
i 5 159.466 0.052  96 90
i 5 159.466 0.058  89 73
i 5 159.612 0.063  76 85
i 5 159.612 0.068  89 70
i 5 159.612 0.07   96 81
i 2 159.612 0.103  57 64
i 1 159.612 0.342  50 85
i 3 159.612 0.367  64 126
i 5 159.757 0.076  76 81
i 5 159.903 0.063  96 87
i 5 159.903 0.067  89 73
i 2 159.903 0.114  57 63
i 5 160.048 0.075  76 85
i 5 160.194 0.063  89 72
i 5 160.194 0.068  96 85
i 3 160.194 0.08   64 113
i 5 160.194 0.092  79 101
i 1 160.194 0.174  50 101
i 2 160.194 0.286  57 64
i 5 160.34  0.061  89 69
i 5 160.34  0.069  96 83
i 3 160.485 0.072  64 113
i 1 160.485 0.144  50 85
i 2 160.485 0.286  57 64
i 5 160.631 0.053  89 71
i 5 160.631 0.053  96 85
i 1 160.777 0.02   50 101
i 2 160.777 0.02   57 60
i 5 160.777 0.063  89 77
i 5 160.777 0.066  96 83
i 2 160.777 0.067  57 65
i 1 160.777 0.255  50 81
i 4 160.777 4.653  76 69
i 4 160.777 36.695 69 75
i 2 161.068 0.097  57 59
i 3 161.068 0.277  45 72
i 2 161.359 0.119  57 56
i 1 161.359 0.34   50 70
i 5 161.65  0.078  81 70
i 2 161.65  0.109  57 59
i 3 161.65  0.329  45 69
i 5 161.942 0.076  81 74
i 2 161.942 0.133  57 58
i 1 161.942 0.35   50 74
i 2 162.233 0.115  57 59
i 3 162.233 0.352  45 68
i 5 162.379 0.072  81 74
i 2 162.524 0.129  57 60
i 1 162.524 0.322  50 74
i 5 162.815 0.083  81 74
i 2 162.815 0.109  57 60
i 3 162.815 0.353  45 72
i 2 163.107 0.12   57 65
i 1 163.107 0.351  50 72
i 2 163.398 0.108  57 60
i 3 163.398 0.317  45 70
i 2 163.689 0.112  57 65
i 1 163.689 0.336  50 74
i 2 163.981 0.1    57 62
i 3 163.981 0.312  45 74
i 2 164.272 0.106  57 63
i 1 164.272 0.37   50 72
i 2 164.563 0.103  57 62
i 3 164.563 0.285  45 78
i 2 164.854 0.112  57 64
i 3 164.854 0.292  57 71
i 1 164.854 0.351  50 76
i 2 165.146 0.1    57 62
i 3 165.146 0.306  45 78
i 2 165.437 0.091  57 62
i 1 165.437 0.352  50 76
i 4 165.437 4.688  77 65
i 2 165.728 0.093  57 62
i 3 165.728 0.347  45 72
i 2 166.019 0.102  57 64
i 1 166.019 0.352  50 78
i 2 166.311 0.091  57 62
i 3 166.311 0.339  45 74
i 2 166.602 0.093  57 63
i 1 166.602 0.347  50 78
i 2 166.893 0.097  57 62
i 3 166.893 0.325  45 74
i 2 167.184 0.107  57 65
i 1 167.184 0.375  50 81
i 2 167.476 0.092  57 64
i 3 167.476 0.326  45 74
i 2 167.767 0.102  57 67
i 1 167.767 0.345  50 74
i 2 168.058 0.103  57 64
i 3 168.058 0.329  45 76
i 2 168.349 0.114  57 63
i 1 168.349 0.362  50 81
i 2 168.641 0.11   57 63
i 3 168.641 0.32   45 78
i 2 168.932 0.103  57 64
i 1 168.932 0.342  50 85
i 2 169.223 0.114  57 63
i 3 169.223 0.312  45 78
i 2 169.514 0.098  57 65
i 1 169.514 0.174  50 101
i 3 169.514 0.312  57 70
i 3 169.806 0.036  45 81
i 2 169.806 0.09   57 70
i 1 169.806 0.144  50 85
i 1 170.097 0.02   50 101
i 2 170.097 0.02   57 60
i 2 170.097 0.067  57 65
i 1 170.097 0.255  50 81
i 4 170.097 4.644  76 59
i 2 170.388 0.097  57 59
i 3 170.388 0.277  45 72
i 2 170.68  0.119  57 56
i 1 170.68  0.34   50 70
i 5 170.971 0.075  81 61
i 2 170.971 0.109  57 59
i 3 170.971 0.329  45 69
i 5 171.262 0.095  81 66
i 2 171.262 0.133  57 58
i 1 171.262 0.35   50 74
i 2 171.553 0.115  57 59
i 3 171.553 0.352  45 68
i 5 171.699 0.098  81 68
i 2 171.845 0.129  57 60
i 1 171.845 0.322  50 74
i 5 172.136 0.092  81 70
i 2 172.136 0.109  57 60
i 3 172.136 0.353  45 72
i 2 172.427 0.12   57 65
i 1 172.427 0.351  50 72
i 2 172.718 0.108  57 60
i 3 172.718 0.317  45 70
i 2 173.01  0.112  57 65
i 1 173.01  0.336  50 74
i 2 173.301 0.1    57 62
i 3 173.301 0.312  45 74
i 2 173.592 0.106  57 63
i 1 173.592 0.37   50 72
i 2 173.883 0.103  57 62
i 3 173.883 0.285  45 78
i 2 174.175 0.112  57 64
i 3 174.175 0.292  57 71
i 1 174.175 0.351  50 76
i 2 174.466 0.1    57 62
i 3 174.466 0.306  45 78
i 2 174.757 0.091  57 62
i 1 174.757 0.352  50 76
i 4 174.757 4.694  81 68
i 4 174.757 22.763 72 69
i 2 175.048 0.093  57 62
i 3 175.048 0.347  45 72
i 2 175.34  0.102  57 64
i 1 175.34  0.352  50 78
i 2 175.631 0.091  57 62
i 3 175.631 0.339  45 74
i 2 175.922 0.093  57 63
i 1 175.922 0.347  50 78
i 2 176.214 0.097  57 62
i 3 176.214 0.325  45 74
i 2 176.505 0.107  57 65
i 1 176.505 0.375  50 81
i 2 176.796 0.092  57 64
i 3 176.796 0.326  45 74
i 2 177.087 0.102  57 67
i 1 177.087 0.345  50 74
i 2 177.379 0.103  57 64
i 3 177.379 0.329  45 76
i 2 177.67  0.114  57 63
i 1 177.67  0.362  50 81
i 2 177.961 0.11   57 63
i 3 177.961 0.32   45 78
i 2 178.252 0.103  57 64
i 1 178.252 0.342  50 85
i 2 178.544 0.114  57 63
i 3 178.544 0.312  45 78
i 2 178.835 0.098  57 65
i 1 178.835 0.174  50 101
i 3 178.835 0.312  57 70
i 3 179.126 0.036  45 81
i 2 179.126 0.09   57 70
i 1 179.126 0.144  50 85
i 1 179.417 0.02   50 101
i 2 179.417 0.02   57 60
i 2 179.417 0.067  57 65
i 1 179.417 0.255  50 81
i 4 179.417 4.677  76 90
i 2 179.709 0.097  57 59
i 3 179.709 0.277  45 72
i 2 180     0.119  57 56
i 1 180     0.34   50 70
i 2 180.291 0.109  57 59
i 5 180.291 0.112  81 66
i 3 180.291 0.329  45 69
i 5 180.582 0.107  81 68
i 2 180.582 0.133  57 58
i 1 180.582 0.35   50 74
i 2 180.874 0.115  57 59
i 3 180.874 0.352  45 68
i 5 181.019 0.093  81 67
i 2 181.165 0.129  57 60
i 1 181.165 0.322  50 74
i 5 181.456 0.086  81 69
i 2 181.456 0.109  57 60
i 3 181.456 0.353  45 72
i 5 181.747 0.095  81 69
i 2 181.747 0.12   57 65
i 1 181.747 0.351  50 72
i 2 182.039 0.108  57 60
i 3 182.039 0.317  45 70
i 2 182.33  0.112  57 65
i 1 182.33  0.336  50 74
i 5 182.621 0.097  81 67
i 2 182.621 0.1    57 62
i 3 182.621 0.312  45 74
i 5 182.913 0.102  81 70
i 2 182.913 0.106  57 63
i 1 182.913 0.37   50 72
i 2 183.204 0.103  57 62
i 3 183.204 0.285  45 78
i 5 183.349 0.097  81 74
i 2 183.495 0.112  57 64
i 3 183.495 0.292  57 71
i 1 183.495 0.351  50 76
i 5 183.786 0.086  81 74
i 2 183.786 0.1    57 62
i 3 183.786 0.306  45 78
i 5 184.078 0.084  81 78
i 2 184.078 0.091  57 62
i 1 184.078 0.352  50 76
i 4 184.078 4.712  77 81
i 2 184.369 0.093  57 62
i 3 184.369 0.347  45 72
i 2 184.66  0.102  57 64
i 1 184.66  0.352  50 78
i 2 184.951 0.091  57 62
i 3 184.951 0.339  45 74
i 2 185.243 0.093  57 63
i 1 185.243 0.347  50 78
i 2 185.534 0.097  57 62
i 3 185.534 0.325  45 74
i 2 185.825 0.107  57 65
i 1 185.825 0.375  50 81
i 2 186.116 0.092  57 64
i 3 186.116 0.326  45 74
i 2 186.408 0.102  57 67
i 1 186.408 0.345  50 74
i 2 186.699 0.103  57 64
i 3 186.699 0.329  45 76
i 2 186.99  0.114  57 63
i 1 186.99  0.362  50 81
i 2 187.281 0.11   57 63
i 3 187.281 0.32   45 78
i 2 187.573 0.103  57 64
i 1 187.573 0.342  50 85
i 2 187.864 0.114  57 63
i 3 187.864 0.312  45 78
i 2 188.155 0.098  57 65
i 1 188.155 0.174  50 101
i 3 188.155 0.312  57 70
i 3 188.447 0.036  45 81
i 2 188.447 0.09   57 70
i 1 188.447 0.144  50 85
i 1 188.738 0.02   50 101
i 2 188.738 0.02   57 60
i 2 188.738 0.067  57 65
i 1 188.738 0.255  50 81
i 4 188.738 4.734  76 67
i 2 189.029 0.097  57 59
i 3 189.029 0.277  45 72
i 2 189.32  0.119  57 56
i 1 189.32  0.34   50 70
i 5 189.612 0.079  81 66
i 2 189.612 0.109  57 59
i 3 189.612 0.329  45 69
i 5 189.903 0.084  81 67
i 2 189.903 0.133  57 58
i 1 189.903 0.35   50 74
i 2 190.194 0.115  57 59
i 3 190.194 0.352  45 68
i 5 190.34  0.08   81 70
i 2 190.485 0.129  57 60
i 1 190.485 0.322  50 74
i 5 190.777 0.075  81 76
i 2 190.777 0.109  57 60
i 3 190.777 0.353  45 72
i 2 191.068 0.12   57 65
i 1 191.068 0.351  50 72
i 2 191.359 0.108  57 60
i 3 191.359 0.317  45 70
i 2 191.65  0.112  57 65
i 1 191.65  0.336  50 74
i 2 191.942 0.1    57 62
i 3 191.942 0.312  45 74
i 2 192.233 0.106  57 63
i 1 192.233 0.37   50 72
i 2 192.524 0.103  57 62
i 3 192.524 0.285  45 78
i 2 192.815 0.112  57 64
i 3 192.815 0.292  57 71
i 1 192.815 0.351  50 76
i 2 193.107 0.1    57 62
i 3 193.107 0.306  45 78
i 2 193.398 0.091  57 62
i 1 193.398 0.352  50 76
i 4 193.398 4.096  81 85
i 2 193.689 0.093  57 62
i 3 193.689 0.347  45 72
i 2 193.98  0.102  57 64
i 1 193.98  0.352  50 78
i 2 194.272 0.091  57 62
i 3 194.272 0.339  45 74
i 2 194.563 0.093  57 63
i 1 194.563 0.347  50 78
i 2 194.854 0.097  57 62
i 3 194.854 0.325  45 74
i 2 195.146 0.107  57 65
i 1 195.146 0.375  50 81
i 2 195.437 0.092  57 64
i 3 195.437 0.326  45 74
i 2 195.728 0.102  57 67
i 1 195.728 0.345  50 74
i 2 196.019 0.103  57 64
i 3 196.019 0.329  45 76
i 2 196.311 0.114  57 63
i 1 196.311 0.362  50 81
i 2 196.602 0.11   57 63
i 3 196.602 0.32   45 78
i 2 196.893 0.103  57 64
i 1 196.893 0.342  50 85
i 2 197.184 0.114  57 63
i 3 197.184 0.312  45 78
i 2 197.476 0.098  57 65
i 1 197.476 0.174  50 101
i 3 197.476 0.312  57 70
i 3 197.767 0.036  45 81
i 2 197.767 0.09   57 70
i 1 197.767 0.144  50 85
i 1 198.058 0.02   50 101
i 2 198.058 0.02   57 60
i 5 198.058 0.066  88 67
i 5 198.058 0.066  93 75
i 2 198.058 0.067  57 65
i 1 198.058 0.255  50 81
i 4 198.058 4.653  76 69
i 4 198.058 36.695 69 75
i 5 198.204 0.076  88 68
i 5 198.204 0.089  93 76
i 2 198.349 0.097  57 59
i 3 198.349 0.277  45 72
i 5 198.495 0.066  88 67
i 5 198.495 0.067  93 79
i 5 198.641 0.078  88 69
i 5 198.641 0.085  93 77
i 2 198.641 0.119  57 56
i 1 198.641 0.34   50 70
i 5 198.932 0.064  88 67
i 5 198.932 0.073  93 75
i 2 198.932 0.109  57 59
i 3 198.932 0.329  45 69
i 5 199.223 0.066  88 69
i 5 199.223 0.069  93 81
i 2 199.223 0.133  57 58
i 1 199.223 0.35   50 74
i 5 199.369 0.068  88 66
i 5 199.369 0.079  93 75
i 2 199.514 0.115  57 59
i 3 199.514 0.352  45 68
i 5 199.66  0.058  88 69
i 5 199.66  0.061  93 81
i 5 199.806 0.062  88 69
i 5 199.806 0.076  93 76
i 2 199.806 0.129  57 60
i 1 199.806 0.322  50 74
i 2 200.097 0.109  57 60
i 3 200.097 0.353  45 72
i 5 200.388 0.058  88 66
i 5 200.388 0.068  93 74
i 2 200.388 0.12   57 65
i 1 200.388 0.351  50 72
i 5 200.534 0.062  88 71
i 5 200.534 0.074  93 77
i 2 200.68  0.108  57 60
i 3 200.68  0.317  45 70
i 5 200.825 0.058  88 72
i 5 200.825 0.058  93 85
i 5 200.971 0.067  88 68
i 5 200.971 0.073  93 79
i 2 200.971 0.112  57 65
i 1 200.971 0.336  50 74
i 5 201.262 0.061  88 73
i 5 201.262 0.066  93 83
i 2 201.262 0.1    57 62
i 3 201.262 0.312  45 74
i 5 201.553 0.05   88 70
i 5 201.553 0.063  93 85
i 2 201.553 0.106  57 63
i 1 201.553 0.37   50 72
i 5 201.699 0.058  88 69
i 5 201.699 0.072  93 77
i 2 201.845 0.103  57 62
i 3 201.845 0.285  45 78
i 5 201.99  0.051  88 68
i 5 201.99  0.066  93 81
i 5 202.136 0.063  88 72
i 5 202.136 0.076  93 78
i 2 202.136 0.112  57 64
i 3 202.136 0.292  57 71
i 1 202.136 0.351  50 76
i 2 202.427 0.1    57 62
i 3 202.427 0.306  45 78
i 5 202.718 0.059  88 69
i 5 202.718 0.062  93 78
i 2 202.718 0.091  57 62
i 1 202.718 0.352  50 76
i 4 202.718 4.688  77 65
i 5 202.864 0.068  88 68
i 5 202.864 0.076  93 75
i 2 203.01  0.093  57 62
i 3 203.01  0.347  45 72
i 5 203.155 0.052  88 69
i 5 203.155 0.059  93 81
i 5 203.301 0.066  88 71
i 5 203.301 0.075  93 77
i 2 203.301 0.102  57 64
i 1 203.301 0.352  50 78
i 5 203.592 0.057  88 70
i 5 203.592 0.064  93 81
i 2 203.592 0.091  57 62
i 3 203.592 0.339  45 74
i 5 203.883 0.057  88 72
i 5 203.883 0.061  93 81
i 2 203.883 0.093  57 63
i 1 203.883 0.347  50 78
i 5 204.029 0.063  88 71
i 5 204.029 0.069  93 75
i 2 204.175 0.097  57 62
i 3 204.175 0.325  45 74
i 5 204.32  0.045  88 69
i 5 204.32  0.058  93 81
i 5 204.466 0.064  88 73
i 5 204.466 0.074  93 85
i 2 204.466 0.107  57 65
i 1 204.466 0.375  50 81
i 2 204.757 0.092  57 64
i 3 204.757 0.326  45 74
i 5 205.048 0.059  88 69
i 5 205.048 0.062  93 78
i 2 205.048 0.102  57 67
i 1 205.048 0.345  50 74
i 5 205.194 0.068  88 68
i 5 205.194 0.076  93 75
i 2 205.34  0.103  57 64
i 3 205.34  0.329  45 76
i 5 205.485 0.052  88 69
i 5 205.485 0.059  93 81
i 5 205.631 0.066  88 71
i 5 205.631 0.075  93 77
i 2 205.631 0.114  57 63
i 1 205.631 0.362  50 81
i 5 205.922 0.057  88 70
i 5 205.922 0.064  93 81
i 2 205.922 0.11   57 63
i 3 205.922 0.32   45 78
i 5 206.213 0.057  88 72
i 5 206.213 0.061  93 81
i 2 206.213 0.103  57 64
i 1 206.213 0.342  50 85
i 5 206.359 0.063  88 71
i 5 206.359 0.069  93 75
i 2 206.505 0.114  57 63
i 3 206.505 0.312  45 78
i 5 206.65  0.045  88 69
i 5 206.65  0.058  93 81
i 5 206.796 0.064  88 73
i 5 206.796 0.074  93 85
i 2 206.796 0.098  57 65
i 1 206.796 0.174  50 101
i 3 206.796 0.312  57 70
i 3 207.087 0.036  45 81
i 2 207.087 0.09   57 70
i 1 207.087 0.144  50 85
i 1 207.379 0.02   50 101
i 2 207.379 0.02   57 60
i 5 207.379 0.066  88 67
i 5 207.379 0.066  93 75
i 2 207.379 0.067  57 65
i 1 207.379 0.255  50 81
i 4 207.379 4.644  76 59
i 5 207.524 0.076  88 68
i 5 207.524 0.089  93 76
i 2 207.67  0.097  57 59
i 3 207.67  0.277  45 72
i 5 207.815 0.066  88 67
i 5 207.815 0.067  93 79
i 5 207.961 0.078  88 69
i 5 207.961 0.085  93 77
i 2 207.961 0.119  57 56
i 1 207.961 0.34   50 70
i 5 208.252 0.064  88 67
i 5 208.252 0.073  93 75
i 2 208.252 0.109  57 59
i 3 208.252 0.329  45 69
i 5 208.544 0.066  88 69
i 5 208.544 0.069  93 81
i 2 208.544 0.133  57 58
i 1 208.544 0.35   50 74
i 5 208.689 0.068  88 66
i 5 208.689 0.079  93 75
i 2 208.835 0.115  57 59
i 3 208.835 0.352  45 68
i 5 208.98  0.058  88 69
i 5 208.98  0.061  93 81
i 5 209.126 0.062  88 69
i 5 209.126 0.076  93 76
i 2 209.126 0.129  57 60
i 1 209.126 0.322  50 74
i 2 209.417 0.109  57 60
i 3 209.417 0.353  45 72
i 5 209.709 0.058  88 66
i 5 209.709 0.068  93 74
i 2 209.709 0.12   57 65
i 1 209.709 0.351  50 72
i 5 209.854 0.062  88 71
i 5 209.854 0.074  93 77
i 2 210     0.108  57 60
i 3 210     0.317  45 70
i 5 210.146 0.058  88 72
i 5 210.146 0.058  93 85
i 5 210.291 0.067  88 68
i 5 210.291 0.073  93 79
i 2 210.291 0.112  57 65
i 1 210.291 0.336  50 74
i 5 210.582 0.061  88 73
i 5 210.582 0.066  93 83
i 2 210.582 0.1    57 62
i 3 210.582 0.312  45 74
i 5 210.874 0.05   88 70
i 5 210.874 0.063  93 85
i 2 210.874 0.106  57 63
i 1 210.874 0.37   50 72
i 5 211.019 0.058  88 69
i 5 211.019 0.072  93 77
i 2 211.165 0.103  57 62
i 3 211.165 0.285  45 78
i 5 211.311 0.051  88 68
i 5 211.311 0.066  93 81
i 5 211.456 0.063  88 72
i 5 211.456 0.076  93 78
i 2 211.456 0.112  57 64
i 3 211.456 0.292  57 71
i 1 211.456 0.351  50 76
i 2 211.747 0.1    57 62
i 3 211.747 0.306  45 78
i 5 212.039 0.059  88 69
i 5 212.039 0.062  93 78
i 2 212.039 0.091  57 62
i 1 212.039 0.352  50 76
i 4 212.039 4.694  81 68
i 4 212.039 22.763 72 69
i 5 212.184 0.068  88 68
i 5 212.184 0.076  93 75
i 2 212.33  0.093  57 62
i 3 212.33  0.347  45 72
i 5 212.476 0.052  88 69
i 5 212.476 0.059  93 81
i 5 212.621 0.066  88 71
i 5 212.621 0.075  93 77
i 2 212.621 0.102  57 64
i 1 212.621 0.352  50 78
i 5 212.913 0.057  88 70
i 5 212.913 0.064  93 81
i 2 212.913 0.091  57 62
i 3 212.913 0.339  45 74
i 5 213.204 0.057  88 72
i 5 213.204 0.061  93 81
i 2 213.204 0.093  57 63
i 1 213.204 0.347  50 78
i 5 213.349 0.063  88 71
i 5 213.349 0.069  93 75
i 2 213.495 0.097  57 62
i 3 213.495 0.325  45 74
i 5 213.641 0.045  88 69
i 5 213.641 0.058  93 81
i 5 213.786 0.064  88 73
i 5 213.786 0.074  93 85
i 2 213.786 0.107  57 65
i 1 213.786 0.375  50 81
i 2 214.078 0.092  57 64
i 3 214.078 0.326  45 74
i 5 214.369 0.059  88 69
i 5 214.369 0.062  93 78
i 2 214.369 0.102  57 67
i 1 214.369 0.345  50 74
i 5 214.514 0.068  88 68
i 5 214.514 0.076  93 75
i 2 214.66  0.103  57 64
i 3 214.66  0.329  45 76
i 5 214.806 0.052  88 69
i 5 214.806 0.059  93 81
i 5 214.951 0.066  88 71
i 5 214.951 0.075  93 77
i 2 214.951 0.114  57 63
i 1 214.951 0.362  50 81
i 5 215.243 0.057  88 70
i 5 215.243 0.064  93 81
i 2 215.243 0.11   57 63
i 3 215.243 0.32   45 78
i 5 215.534 0.057  88 72
i 5 215.534 0.061  93 81
i 2 215.534 0.103  57 64
i 1 215.534 0.342  50 85
i 5 215.68  0.063  88 71
i 5 215.68  0.069  93 75
i 2 215.825 0.114  57 63
i 3 215.825 0.312  45 78
i 5 215.971 0.045  88 69
i 5 215.971 0.058  93 81
i 5 216.116 0.064  88 73
i 5 216.116 0.074  93 85
i 2 216.116 0.098  57 65
i 1 216.116 0.174  50 101
i 3 216.116 0.312  57 70
i 3 216.408 0.036  45 81
i 2 216.408 0.09   57 70
i 1 216.408 0.144  50 85
i 1 216.699 0.02   50 101
i 2 216.699 0.02   57 60
i 2 216.699 0.067  57 65
i 1 216.699 0.255  50 81
i 4 216.699 4.677  76 90
i 2 216.99  0.097  57 59
i 3 216.99  0.277  45 72
i 2 217.281 0.119  57 56
i 1 217.281 0.34   50 70
i 2 217.573 0.109  57 59
i 3 217.573 0.329  45 69
i 2 217.864 0.133  57 58
i 1 217.864 0.35   50 74
i 2 218.155 0.115  57 59
i 3 218.155 0.352  45 68
i 2 218.446 0.129  57 60
i 1 218.446 0.322  50 74
i 2 218.738 0.109  57 60
i 3 218.738 0.353  45 72
i 2 219.029 0.12   57 65
i 1 219.029 0.351  50 72
i 2 219.32  0.108  57 60
i 3 219.32  0.317  45 70
i 2 219.612 0.112  57 65
i 1 219.612 0.336  50 74
i 2 219.903 0.1    57 62
i 3 219.903 0.312  45 74
i 2 220.194 0.106  57 63
i 1 220.194 0.37   50 72
i 2 220.485 0.103  57 62
i 3 220.485 0.285  45 78
i 2 220.777 0.112  57 64
i 3 220.777 0.292  57 71
i 1 220.777 0.351  50 76
i 2 221.068 0.1    57 62
i 3 221.068 0.306  45 78
i 2 221.359 0.091  57 62
i 1 221.359 0.352  50 76
i 4 221.359 4.712  77 81
i 2 221.65  0.093  57 62
i 3 221.65  0.347  45 72
i 2 221.942 0.102  57 64
i 1 221.942 0.352  50 78
i 2 222.233 0.091  57 62
i 3 222.233 0.339  45 74
i 2 222.524 0.093  57 63
i 1 222.524 0.347  50 78
i 2 222.815 0.097  57 62
i 3 222.815 0.325  45 74
i 2 223.107 0.107  57 65
i 1 223.107 0.375  50 81
i 2 223.398 0.092  57 64
i 3 223.398 0.326  45 74
i 2 223.689 0.102  57 67
i 1 223.689 0.345  50 74
i 2 223.98  0.103  57 64
i 3 223.98  0.329  45 76
i 2 224.272 0.114  57 63
i 1 224.272 0.362  50 81
i 2 224.563 0.11   57 63
i 3 224.563 0.32   45 78
i 2 224.854 0.103  57 64
i 1 224.854 0.342  50 85
i 2 225.146 0.114  57 63
i 3 225.146 0.312  45 78
i 2 225.437 0.098  57 65
i 1 225.437 0.174  50 101
i 3 225.437 0.312  57 70
i 3 225.728 0.036  45 81
i 2 225.728 0.09   57 70
i 1 225.728 0.144  50 85
i 1 226.019 0.02   50 101
i 2 226.019 0.02   57 60
i 2 226.019 0.067  57 65
i 1 226.019 0.255  50 81
i 4 226.019 4.734  76 67
i 2 226.311 0.097  57 59
i 3 226.311 0.277  45 72
i 2 226.602 0.119  57 56
i 1 226.602 0.34   50 70
i 2 226.893 0.109  57 59
i 3 226.893 0.329  45 69
i 2 227.184 0.133  57 58
i 1 227.184 0.35   50 74
i 2 227.476 0.115  57 59
i 3 227.476 0.352  45 68
i 2 227.767 0.129  57 60
i 1 227.767 0.322  50 74
i 2 228.058 0.109  57 60
i 3 228.058 0.353  45 72
i 2 228.349 0.12   57 65
i 1 228.349 0.351  50 72
i 2 228.641 0.108  57 60
i 3 228.641 0.317  45 70
i 2 228.932 0.112  57 65
i 1 228.932 0.336  50 74
i 2 229.223 0.1    57 62
i 3 229.223 0.312  45 74
i 2 229.514 0.106  57 63
i 1 229.514 0.37   50 72
i 2 229.806 0.103  57 62
i 3 229.806 0.285  45 78
i 2 230.097 0.112  57 64
i 3 230.097 0.292  57 71
i 1 230.097 0.351  50 76
i 2 230.388 0.1    57 62
i 3 230.388 0.306  45 78
i 2 230.68  0.091  57 62
i 1 230.68  0.352  50 76
i 4 230.68  4.096  81 85
i 2 230.971 0.093  57 62
i 3 230.971 0.347  45 72
i 2 231.262 0.102  57 64
i 1 231.262 0.352  50 78
i 2 231.553 0.091  57 62
i 3 231.553 0.339  45 74
i 2 231.845 0.093  57 63
i 1 231.845 0.347  50 78
i 2 232.136 0.097  57 62
i 3 232.136 0.325  45 74
i 2 232.427 0.107  57 65
i 1 232.427 0.375  50 81
i 2 232.718 0.092  57 64
i 3 232.718 0.326  45 74
i 2 233.01  0.102  57 67
i 1 233.01  0.345  50 74
i 2 233.301 0.103  57 64
i 3 233.301 0.329  45 76
i 2 233.592 0.114  57 63
i 1 233.592 0.362  50 81
i 2 233.883 0.11   57 63
i 3 233.883 0.32   45 78
i 2 234.175 0.103  57 64
i 1 234.175 0.291  50 85
i 1 234.466 0.051  50 101
i 2 234.466 0.114  57 63
i 3 234.466 0.312  45 78
i 2 234.757 0.098  57 65
i 1 234.757 0.286  50 64
i 3 234.757 0.312  57 70
i 3 235.048 0.036  45 81
i 2 235.048 0.09   57 70
i 1 235.048 0.144  50 85
i 1 235.34  0.02   50 101
i 1 235.34  0.255  50 81
i 4 235.34  4.653  76 69
i 4 235.34  36.695 69 75
i 4 240     4.688  77 65
i 4 244.66  4.644  76 59
i 4 249.32  4.694  81 68
i 4 249.32  22.763 72 69
i 4 253.98  4.677  76 90
i 2 253.98  17.131 45 81
i 4 253.98  17.294 45 78
i 4 258.641 4.712  77 81
i 4 263.301 4.734  76 67
i 4 267.961 4.096  81 85
i 1 271.456 0.064  47 81
i 1 271.602 0.069  47 74
i 1 271.747 0.061  47 74
i 1 271.893 0.064  47 76
i 1 272.039 0.061  47 74
i 1 272.184 0.068  47 78
i 1 272.33  0.058  47 81
i 1 272.476 0.058  47 81
i 1 272.621 0.02   50 101
i 2 272.621 0.02   57 60
i 5 272.621 0.052  88 72
i 5 272.621 0.061  93 85
i 2 272.621 0.067  57 65
i 1 272.621 0.255  50 81
i 4 272.621 4.653  76 69
i 4 272.621 36.695 69 75
i 5 272.767 0.079  88 74
i 5 272.767 0.084  93 81
i 2 272.912 0.097  57 59
i 3 272.912 0.277  45 72
i 5 273.058 0.058  88 74
i 5 273.058 0.062  93 85
i 5 273.204 0.075  88 69
i 5 273.204 0.078  93 75
i 2 273.204 0.119  57 56
i 1 273.204 0.34   50 70
i 5 273.495 0.066  88 78
i 5 273.495 0.073  93 101
i 2 273.495 0.109  57 59
i 3 273.495 0.329  45 69
i 5 273.786 0.067  88 78
i 5 273.786 0.07   93 85
i 2 273.786 0.133  57 58
i 1 273.786 0.35   50 74
i 5 273.932 0.069  88 75
i 5 273.932 0.079  93 79
i 2 274.078 0.115  57 59
i 3 274.078 0.352  45 68
i 5 274.223 0.062  88 76
i 5 274.223 0.062  93 85
i 5 274.369 0.069  88 75
i 5 274.369 0.079  93 83
i 2 274.369 0.129  57 60
i 1 274.369 0.322  50 74
i 2 274.66  0.109  57 60
i 3 274.66  0.353  45 72
i 5 274.951 0.061  88 78
i 5 274.951 0.066  93 90
i 2 274.951 0.12   57 65
i 1 274.951 0.351  50 72
i 5 275.097 0.066  88 77
i 5 275.097 0.08   93 83
i 2 275.243 0.108  57 60
i 3 275.243 0.317  45 70
i 5 275.388 0.061  88 81
i 5 275.388 0.062  93 101
i 5 275.534 0.069  88 76
i 5 275.534 0.07   93 85
i 2 275.534 0.112  57 65
i 1 275.534 0.336  50 74
i 5 275.825 0.064  88 90
i 5 275.825 0.068  93 101
i 2 275.825 0.1    57 62
i 3 275.825 0.312  45 74
i 5 276.116 0.059  88 85
i 5 276.116 0.067  93 101
i 2 276.116 0.106  57 63
i 1 276.116 0.37   50 72
i 5 276.262 0.067  88 79
i 5 276.262 0.072  93 87
i 2 276.408 0.103  57 62
i 3 276.408 0.285  45 78
i 5 276.553 0.056  88 81
i 5 276.553 0.062  93 90
i 5 276.699 0.075  88 79
i 5 276.699 0.08   93 90
i 2 276.699 0.112  57 64
i 3 276.699 0.292  57 71
i 1 276.699 0.351  50 76
i 2 276.99  0.1    57 62
i 3 276.99  0.306  45 78
i 5 277.281 0.07   88 76
i 5 277.281 0.072  93 85
i 2 277.281 0.091  57 62
i 1 277.281 0.352  50 76
i 4 277.281 4.688  77 65
i 5 277.427 0.069  88 75
i 5 277.427 0.073  93 79
i 2 277.573 0.093  57 62
i 3 277.573 0.347  45 72
i 5 277.718 0.069  88 77
i 5 277.718 0.069  93 90
i 5 277.864 0.069  93 78
i 5 277.864 0.07   88 72
i 2 277.864 0.102  57 64
i 1 277.864 0.352  50 78
i 5 278.155 0.064  88 83
i 5 278.155 0.07   93 101
i 2 278.155 0.091  57 62
i 3 278.155 0.339  45 74
i 5 278.446 0.061  88 78
i 5 278.446 0.068  93 101
i 2 278.446 0.093  57 63
i 1 278.446 0.347  50 78
i 5 278.592 0.064  88 79
i 5 278.592 0.068  93 83
i 2 278.738 0.097  57 62
i 3 278.738 0.325  45 74
i 5 278.883 0.055  88 78
i 5 278.883 0.059  93 90
i 5 279.029 0.074  88 77
i 5 279.029 0.076  93 79
i 2 279.029 0.107  57 65
i 1 279.029 0.375  50 81
i 2 279.32  0.092  57 64
i 3 279.32  0.326  45 74
i 5 279.612 0.067  88 76
i 5 279.612 0.076  93 85
i 2 279.612 0.102  57 67
i 1 279.612 0.345  50 74
i 5 279.757 0.067  88 73
i 5 279.757 0.073  93 75
i 2 279.903 0.103  57 64
i 3 279.903 0.329  45 76
i 5 280.048 0.059  88 76
i 5 280.048 0.068  93 90
i 5 280.194 0.07   88 77
i 5 280.194 0.072  93 79
i 2 280.194 0.114  57 63
i 1 280.194 0.362  50 81
i 5 280.485 0.078  93 85
i 5 280.485 0.079  88 81
i 2 280.485 0.11   57 63
i 3 280.485 0.32   45 78
i 5 280.777 0.062  88 83
i 5 280.777 0.069  93 87
i 2 280.777 0.103  57 64
i 1 280.777 0.342  50 85
i 5 280.922 0.062  88 77
i 5 280.922 0.064  93 83
i 2 281.068 0.114  57 63
i 3 281.068 0.312  45 78
i 5 281.213 0.059  88 78
i 5 281.213 0.067  93 90
i 5 281.359 0.073  88 76
i 5 281.359 0.078  93 81
i 2 281.359 0.098  57 65
i 1 281.359 0.174  50 101
i 3 281.359 0.312  57 70
i 3 281.65  0.036  45 81
i 2 281.65  0.09   57 70
i 1 281.65  0.144  50 85
i 1 281.942 0.02   50 101
i 2 281.942 0.02   57 60
i 5 281.942 0.064  88 85
i 2 281.942 0.067  57 65
i 5 281.942 0.068  93 90
i 1 281.942 0.255  50 81
i 4 281.942 4.644  76 59
i 5 282.087 0.067  88 78
i 5 282.087 0.081  93 85
i 2 282.233 0.097  57 59
i 3 282.233 0.277  45 72
i 5 282.379 0.061  88 76
i 5 282.379 0.067  93 85
i 5 282.524 0.074  88 77
i 5 282.524 0.079  93 83
i 2 282.524 0.119  57 56
i 1 282.524 0.34   50 70
i 5 282.815 0.068  88 79
i 5 282.815 0.07   93 87
i 2 282.815 0.109  57 59
i 3 282.815 0.329  45 69
i 5 283.107 0.064  88 83
i 5 283.107 0.069  93 87
i 2 283.107 0.133  57 58
i 1 283.107 0.35   50 74
i 5 283.252 0.068  88 81
i 5 283.252 0.075  93 85
i 2 283.398 0.115  57 59
i 3 283.398 0.352  45 68
i 5 283.544 0.063  88 78
i 5 283.544 0.073  93 90
i 5 283.689 0.069  88 77
i 5 283.689 0.074  93 79
i 2 283.689 0.129  57 60
i 1 283.689 0.322  50 74
i 2 283.98  0.109  57 60
i 3 283.98  0.353  45 72
i 5 284.272 0.062  88 85
i 5 284.272 0.064  93 101
i 2 284.272 0.12   57 65
i 1 284.272 0.351  50 72
i 5 284.417 0.062  88 75
i 5 284.417 0.067  93 79
i 2 284.563 0.108  57 60
i 3 284.563 0.317  45 70
i 5 284.709 0.055  88 78
i 5 284.709 0.066  93 101
i 5 284.854 0.067  88 73
i 5 284.854 0.076  93 77
i 2 284.854 0.112  57 65
i 1 284.854 0.336  50 74
i 5 285.145 0.061  88 78
i 5 285.145 0.07   93 90
i 2 285.145 0.1    57 62
i 3 285.145 0.312  45 74
i 5 285.437 0.059  88 81
i 5 285.437 0.07   93 90
i 2 285.437 0.106  57 63
i 1 285.437 0.37   50 72
i 5 285.582 0.068  88 79
i 5 285.582 0.069  93 83
i 2 285.728 0.103  57 62
i 3 285.728 0.285  45 78
i 5 285.874 0.059  88 76
i 5 285.874 0.074  93 90
i 5 286.019 0.068  88 77
i 5 286.019 0.076  93 83
i 2 286.019 0.112  57 64
i 3 286.019 0.292  57 71
i 1 286.019 0.351  50 76
i 2 286.311 0.1    57 62
i 3 286.311 0.306  45 78
i 5 286.602 0.066  88 81
i 5 286.602 0.069  93 101
i 2 286.602 0.091  57 62
i 1 286.602 0.352  50 76
i 4 286.602 4.694  81 68
i 4 286.602 22.763 72 69
i 5 286.747 0.073  88 73
i 5 286.747 0.079  93 77
i 2 286.893 0.093  57 62
i 3 286.893 0.347  45 72
i 5 287.039 0.061  88 83
i 5 287.039 0.073  93 87
i 5 287.184 0.064  88 75
i 5 287.184 0.084  93 79
i 2 287.184 0.102  57 64
i 1 287.184 0.352  50 78
i 5 287.476 0.061  88 83
i 5 287.476 0.067  93 90
i 2 287.476 0.091  57 62
i 3 287.476 0.339  45 74
i 5 287.767 0.055  88 78
i 5 287.767 0.072  93 90
i 2 287.767 0.093  57 63
i 1 287.767 0.347  50 78
i 5 287.912 0.062  88 78
i 5 287.912 0.068  93 85
i 2 288.058 0.097  57 62
i 3 288.058 0.325  45 74
i 5 288.204 0.063  88 79
i 5 288.204 0.064  93 101
i 5 288.349 0.064  88 77
i 5 288.349 0.068  93 83
i 2 288.349 0.107  57 65
i 1 288.349 0.375  50 81
i 2 288.641 0.092  57 64
i 3 288.641 0.326  45 74
i 5 288.932 0.067  88 85
i 5 288.932 0.069  93 113
i 2 288.932 0.102  57 67
i 1 288.932 0.345  50 74
i 5 289.078 0.062  88 75
i 5 289.078 0.072  93 79
i 2 289.223 0.103  57 64
i 3 289.223 0.329  45 76
i 5 289.369 0.062  88 81
i 5 289.369 0.067  93 90
i 5 289.514 0.073  88 78
i 5 289.514 0.073  93 85
i 2 289.514 0.114  57 63
i 1 289.514 0.362  50 81
i 5 289.806 0.066  88 85
i 5 289.806 0.068  93 101
i 2 289.806 0.11   57 63
i 3 289.806 0.32   45 78
i 5 290.097 0.057  88 81
i 5 290.097 0.07   93 101
i 2 290.097 0.103  57 64
i 1 290.097 0.342  50 85
i 5 290.243 0.063  88 77
i 5 290.243 0.069  93 87
i 2 290.388 0.114  57 63
i 3 290.388 0.312  45 78
i 5 290.534 0.058  88 78
i 5 290.534 0.068  93 90
i 5 290.679 0.062  88 83
i 5 290.679 0.063  93 87
i 2 290.679 0.098  57 65
i 1 290.679 0.174  50 101
i 3 290.679 0.312  57 70
i 3 290.971 0.036  45 81
i 2 290.971 0.09   57 70
i 1 290.971 0.144  50 85
i 1 291.262 0.02   50 101
i 2 291.262 0.02   57 60
i 5 291.262 0.052  88 72
i 5 291.262 0.061  93 85
i 2 291.262 0.067  57 65
i 1 291.262 0.255  50 81
i 4 291.262 4.677  76 90
i 4 291.262 17.294 45 78
i 5 291.408 0.079  88 74
i 5 291.408 0.084  93 81
i 2 291.553 0.097  57 59
i 3 291.553 0.277  45 72
i 5 291.699 0.058  88 74
i 5 291.699 0.062  93 85
i 5 291.845 0.075  88 69
i 5 291.845 0.078  93 75
i 2 291.845 0.119  57 56
i 1 291.845 0.34   50 70
i 5 292.136 0.066  88 78
i 5 292.136 0.073  93 101
i 2 292.136 0.109  57 59
i 3 292.136 0.329  45 69
i 5 292.427 0.067  88 78
i 5 292.427 0.07   93 85
i 2 292.427 0.133  57 58
i 1 292.427 0.35   50 74
i 5 292.573 0.069  88 75
i 5 292.573 0.079  93 79
i 2 292.718 0.115  57 59
i 3 292.718 0.352  45 68
i 5 292.864 0.062  88 76
i 5 292.864 0.062  93 85
i 5 293.01  0.069  88 75
i 5 293.01  0.079  93 83
i 2 293.01  0.129  57 60
i 1 293.01  0.322  50 74
i 2 293.301 0.109  57 60
i 3 293.301 0.353  45 72
i 5 293.592 0.061  88 78
i 5 293.592 0.066  93 90
i 2 293.592 0.12   57 65
i 1 293.592 0.351  50 72
i 5 293.738 0.066  88 77
i 5 293.738 0.08   93 83
i 2 293.883 0.108  57 60
i 3 293.883 0.317  45 70
i 5 294.029 0.061  88 81
i 5 294.029 0.062  93 101
i 5 294.175 0.069  88 76
i 5 294.175 0.07   93 85
i 2 294.175 0.112  57 65
i 1 294.175 0.336  50 74
i 5 294.466 0.064  88 90
i 5 294.466 0.068  93 101
i 2 294.466 0.1    57 62
i 3 294.466 0.312  45 74
i 5 294.757 0.059  88 85
i 5 294.757 0.067  93 101
i 2 294.757 0.106  57 63
i 1 294.757 0.37   50 72
i 5 294.903 0.067  88 79
i 5 294.903 0.072  93 87
i 2 295.048 0.103  57 62
i 3 295.048 0.285  45 78
i 5 295.194 0.056  88 81
i 5 295.194 0.062  93 90
i 5 295.34  0.075  88 79
i 5 295.34  0.08   93 90
i 2 295.34  0.112  57 64
i 3 295.34  0.292  57 71
i 1 295.34  0.351  50 76
i 2 295.631 0.1    57 62
i 3 295.631 0.306  45 78
i 5 295.922 0.07   88 76
i 5 295.922 0.072  93 85
i 2 295.922 0.091  57 62
i 1 295.922 0.352  50 76
i 4 295.922 4.712  77 81
i 5 296.068 0.069  88 75
i 5 296.068 0.073  93 79
i 2 296.213 0.093  57 62
i 3 296.213 0.347  45 72
i 5 296.359 0.069  88 77
i 5 296.359 0.069  93 90
i 5 296.505 0.069  93 78
i 5 296.505 0.07   88 72
i 2 296.505 0.102  57 64
i 1 296.505 0.352  50 78
i 5 296.796 0.064  88 83
i 5 296.796 0.07   93 101
i 2 296.796 0.091  57 62
i 3 296.796 0.339  45 74
i 5 297.087 0.061  88 78
i 5 297.087 0.068  93 101
i 2 297.087 0.093  57 63
i 1 297.087 0.347  50 78
i 5 297.233 0.064  88 79
i 5 297.233 0.068  93 83
i 2 297.379 0.097  57 62
i 3 297.379 0.325  45 74
i 5 297.524 0.055  88 78
i 5 297.524 0.059  93 90
i 5 297.67  0.074  88 77
i 5 297.67  0.076  93 79
i 2 297.67  0.107  57 65
i 1 297.67  0.375  50 81
i 2 297.961 0.092  57 64
i 3 297.961 0.326  45 74
i 5 298.252 0.067  88 76
i 5 298.252 0.076  93 85
i 2 298.252 0.102  57 67
i 1 298.252 0.345  50 74
i 5 298.398 0.067  88 73
i 5 298.398 0.073  93 75
i 2 298.544 0.103  57 64
i 3 298.544 0.329  45 76
i 5 298.689 0.059  88 76
i 5 298.689 0.068  93 90
i 5 298.835 0.07   88 77
i 5 298.835 0.072  93 79
i 2 298.835 0.114  57 63
i 1 298.835 0.362  50 81
i 5 299.126 0.078  93 85
i 5 299.126 0.079  88 81
i 2 299.126 0.11   57 63
i 3 299.126 0.32   45 78
i 5 299.417 0.062  88 83
i 5 299.417 0.069  93 87
i 2 299.417 0.103  57 64
i 1 299.417 0.342  50 85
i 5 299.563 0.062  88 77
i 5 299.563 0.064  93 83
i 2 299.709 0.114  57 63
i 3 299.709 0.312  45 78
i 5 299.854 0.059  88 78
i 5 299.854 0.067  93 90
i 5 300     0.073  88 76
i 5 300     0.078  93 81
i 2 300     0.098  57 65
i 1 300     0.174  50 101
i 3 300     0.312  57 70
i 3 300.291 0.036  45 81
i 2 300.291 0.09   57 70
i 1 300.291 0.144  50 85
i 1 300.582 0.02   50 101
i 2 300.582 0.02   57 60
i 5 300.582 0.064  88 85
i 2 300.582 0.067  57 65
i 5 300.582 0.068  93 90
i 1 300.582 0.255  50 81
i 4 300.582 4.734  76 67
i 5 300.728 0.067  88 78
i 5 300.728 0.081  93 85
i 2 300.874 0.097  57 59
i 3 300.874 0.277  45 72
i 5 301.019 0.061  88 76
i 5 301.019 0.067  93 85
i 5 301.165 0.074  88 77
i 5 301.165 0.079  93 83
i 2 301.165 0.119  57 56
i 1 301.165 0.34   50 70
i 5 301.456 0.068  88 79
i 5 301.456 0.07   93 87
i 2 301.456 0.109  57 59
i 3 301.456 0.329  45 69
i 5 301.747 0.064  88 83
i 5 301.747 0.069  93 87
i 2 301.747 0.133  57 58
i 1 301.747 0.35   50 74
i 5 301.893 0.068  88 81
i 5 301.893 0.075  93 85
i 2 302.039 0.115  57 59
i 3 302.039 0.352  45 68
i 5 302.184 0.063  88 78
i 5 302.184 0.073  93 90
i 5 302.33  0.069  88 77
i 5 302.33  0.074  93 79
i 2 302.33  0.129  57 60
i 1 302.33  0.322  50 74
i 2 302.621 0.109  57 60
i 3 302.621 0.353  45 72
i 5 302.912 0.062  88 85
i 5 302.912 0.064  93 101
i 2 302.912 0.12   57 65
i 1 302.912 0.351  50 72
i 5 303.058 0.062  88 75
i 5 303.058 0.067  93 79
i 2 303.204 0.108  57 60
i 3 303.204 0.317  45 70
i 5 303.349 0.055  88 78
i 5 303.349 0.066  93 101
i 5 303.495 0.067  88 73
i 5 303.495 0.076  93 77
i 2 303.495 0.112  57 65
i 1 303.495 0.336  50 74
i 5 303.786 0.061  88 78
i 5 303.786 0.07   93 90
i 2 303.786 0.1    57 62
i 3 303.786 0.312  45 74
i 5 304.078 0.059  88 81
i 5 304.078 0.07   93 90
i 2 304.078 0.106  57 63
i 1 304.078 0.37   50 72
i 5 304.223 0.068  88 79
i 5 304.223 0.069  93 83
i 2 304.369 0.103  57 62
i 3 304.369 0.285  45 78
i 5 304.514 0.059  88 76
i 5 304.514 0.074  93 90
i 5 304.66  0.068  88 77
i 5 304.66  0.076  93 83
i 2 304.66  0.112  57 64
i 3 304.66  0.292  57 71
i 1 304.66  0.351  50 76
i 2 304.951 0.1    57 62
i 3 304.951 0.306  45 78
i 5 305.243 0.066  88 81
i 5 305.243 0.069  93 101
i 2 305.243 0.091  57 62
i 1 305.243 0.352  50 76
i 4 305.243 4.096  81 85
i 5 305.388 0.073  88 73
i 5 305.388 0.079  93 77
i 2 305.534 0.093  57 62
i 3 305.534 0.347  45 72
i 5 305.679 0.061  88 83
i 5 305.679 0.073  93 87
i 5 305.825 0.064  88 75
i 5 305.825 0.084  93 79
i 2 305.825 0.102  57 64
i 1 305.825 0.352  50 78
i 5 306.116 0.061  88 83
i 5 306.116 0.067  93 90
i 2 306.116 0.091  57 62
i 3 306.116 0.339  45 74
i 5 306.408 0.055  88 78
i 5 306.408 0.072  93 90
i 2 306.408 0.093  57 63
i 1 306.408 0.347  50 78
i 5 306.553 0.062  88 78
i 5 306.553 0.068  93 85
i 2 306.699 0.097  57 62
i 3 306.699 0.325  45 74
i 5 306.845 0.063  88 79
i 5 306.845 0.064  93 101
i 5 306.99  0.064  88 77
i 5 306.99  0.068  93 83
i 2 306.99  0.107  57 65
i 1 306.99  0.375  50 81
i 2 307.281 0.092  57 64
i 3 307.281 0.326  45 74
i 5 307.573 0.067  88 85
i 5 307.573 0.069  93 113
i 2 307.573 0.102  57 67
i 1 307.573 0.345  50 74
i 5 307.718 0.062  88 75
i 5 307.718 0.072  93 79
i 2 307.864 0.103  57 64
i 3 307.864 0.329  45 76
i 5 308.01  0.062  88 81
i 5 308.01  0.067  93 90
i 5 308.155 0.073  88 78
i 5 308.155 0.073  93 85
i 2 308.155 0.114  57 63
i 1 308.155 0.362  50 81
i 5 308.446 0.066  88 85
i 5 308.446 0.068  93 101
i 2 308.446 0.11   57 63
i 3 308.446 0.32   45 78
i 5 308.738 0.057  88 81
i 5 308.738 0.07   93 101
i 2 308.738 0.103  57 64
i 1 308.738 0.342  50 85
i 5 308.883 0.063  88 77
i 5 308.883 0.069  93 87
i 2 309.029 0.114  57 63
i 3 309.029 0.312  45 78
i 5 309.175 0.058  88 78
i 5 309.175 0.068  93 90
i 5 309.32  0.062  88 83
i 5 309.32  0.063  93 87
i 2 309.32  0.098  57 65
i 1 309.32  0.174  50 101
i 3 309.32  0.312  57 70
i 3 309.612 0.036  45 81
i 2 309.612 0.09   57 70
i 1 309.612 0.144  50 85
i 1 309.903 0.02   50 101
i 5 309.903 0.066  88 67
i 5 309.903 0.066  93 75
i 5 309.903 0.067  76 101
i 1 309.903 0.255  50 81
i 2 309.903 0.419  57 78
i 4 309.903 53.882 57 66
i 5 310.048 0.069  76 85
i 5 310.048 0.076  88 68
i 5 310.048 0.089  93 76
i 5 310.34  0.066  88 67
i 5 310.34  0.067  93 79
i 5 310.34  0.076  76 90
i 2 310.34  0.087  57 85
i 5 310.485 0.078  88 69
i 5 310.485 0.08   69 101
i 5 310.485 0.085  93 77
i 1 310.485 0.34   50 70
i 2 310.777 0.061  57 101
i 5 310.777 0.064  88 67
i 5 310.777 0.073  93 75
i 3 310.777 0.079  81 76
i 5 310.777 0.08   69 81
i 5 311.068 0.061  76 85
i 5 311.068 0.066  88 69
i 5 311.068 0.069  93 81
i 3 311.068 0.078  81 76
i 2 311.068 0.244  57 126
i 1 311.068 0.35   50 74
i 5 311.213 0.066  76 85
i 5 311.213 0.068  88 66
i 5 311.213 0.079  93 75
i 5 311.505 0.058  88 69
i 5 311.505 0.061  93 81
i 5 311.505 0.063  76 85
i 2 311.505 0.083  57 81
i 3 311.505 0.092  81 85
i 5 311.65  0.062  88 69
i 5 311.65  0.076  93 76
i 5 311.65  0.087  79 101
i 1 311.65  0.322  50 74
i 3 311.796 0.05   81 76
i 3 311.796 0.07   79 85
i 2 311.942 0.058  57 113
i 3 311.942 0.093  81 78
i 5 312.233 0.058  88 66
i 5 312.233 0.058  76 79
i 5 312.233 0.068  93 74
i 2 312.233 0.28   57 113
i 1 312.233 0.351  50 72
i 5 312.378 0.056  76 79
i 5 312.378 0.062  88 71
i 5 312.378 0.074  93 77
i 5 312.67  0.058  88 72
i 5 312.67  0.058  93 85
i 5 312.67  0.064  76 85
i 2 312.67  0.085  57 90
i 5 312.815 0.067  88 68
i 5 312.815 0.073  93 79
i 5 312.815 0.083  69 90
i 1 312.815 0.336  50 74
i 5 313.107 0.061  88 73
i 5 313.107 0.066  93 83
i 2 313.107 0.08   57 126
i 3 313.107 0.08   81 78
i 5 313.107 0.093  69 90
i 5 313.398 0.05   88 70
i 5 313.398 0.063  93 85
i 5 313.398 0.064  76 85
i 2 313.398 0.069  57 113
i 3 313.398 0.089  81 78
i 1 313.398 0.37   50 72
i 5 313.544 0.058  88 69
i 5 313.544 0.072  93 77
i 5 313.544 0.08   76 85
i 2 313.689 0.073  57 113
i 5 313.835 0.051  88 68
i 5 313.835 0.064  76 85
i 5 313.835 0.066  93 81
i 3 313.835 0.086  81 85
i 5 313.98  0.063  88 72
i 2 313.98  0.072  57 101
i 5 313.98  0.076  93 78
i 5 313.98  0.102  79 101
i 1 313.98  0.351  50 76
i 3 314.126 0.07   79 78
i 2 314.272 0.068  57 113
i 3 314.272 0.089  81 85
i 5 314.563 0.059  88 69
i 5 314.563 0.062  93 78
i 5 314.563 0.062  76 85
i 2 314.563 0.306  57 113
i 1 314.563 0.352  50 76
i 5 314.709 0.068  88 68
i 5 314.709 0.076  93 75
i 5 314.709 0.084  76 81
i 5 315     0.052  88 69
i 5 315     0.059  93 81
i 5 315     0.066  76 90
i 2 315     0.08   57 101
i 5 315.145 0.066  88 71
i 5 315.145 0.075  93 77
i 5 315.145 0.108  69 76
i 1 315.145 0.352  50 78
i 5 315.437 0.057  88 70
i 5 315.437 0.064  93 81
i 3 315.437 0.074  81 81
i 2 315.437 0.078  57 113
i 5 315.437 0.087  69 72
i 5 315.728 0.057  88 72
i 5 315.728 0.061  93 81
i 5 315.728 0.063  76 85
i 2 315.728 0.079  57 113
i 3 315.728 0.084  81 85
i 1 315.728 0.347  50 78
i 5 315.874 0.063  88 71
i 5 315.874 0.069  93 75
i 5 315.874 0.076  76 81
i 2 316.019 0.072  57 113
i 5 316.165 0.045  88 69
i 5 316.165 0.058  93 81
i 5 316.165 0.075  76 85
i 3 316.165 0.086  81 85
i 5 316.311 0.064  88 73
i 5 316.311 0.074  93 85
i 2 316.311 0.078  57 113
i 5 316.311 0.092  79 101
i 1 316.311 0.375  50 81
i 3 316.456 0.074  79 78
i 2 316.602 0.059  57 113
i 3 316.602 0.09   81 81
i 5 316.893 0.05   89 68
i 5 316.893 0.053  96 75
i 2 316.893 0.3    57 126
i 1 316.893 0.345  50 74
i 5 317.039 0.064  89 68
i 5 317.039 0.072  96 75
i 5 317.33  0.052  96 90
i 5 317.33  0.058  89 73
i 2 317.33  0.083  57 113
i 5 317.476 0.068  89 70
i 5 317.476 0.07   96 81
i 1 317.476 0.362  50 81
i 5 317.767 0.063  96 87
i 5 317.767 0.067  89 73
i 2 317.767 0.07   57 113
i 3 317.767 0.076  81 85
i 5 318.058 0.063  89 72
i 5 318.058 0.068  96 85
i 2 318.058 0.075  57 113
i 3 318.058 0.081  81 85
i 1 318.058 0.342  50 85
i 5 318.204 0.061  89 69
i 5 318.204 0.069  96 83
i 2 318.349 0.078  57 101
i 5 318.495 0.053  89 71
i 5 318.495 0.053  96 85
i 3 318.495 0.083  81 85
i 5 318.641 0.063  89 77
i 5 318.641 0.066  96 83
i 2 318.641 0.073  57 113
i 1 318.641 0.174  50 101
i 3 318.786 0.066  79 78
i 2 318.932 0.072  57 113
i 3 318.932 0.095  81 90
i 1 318.932 0.144  50 85
i 1 319.223 0.02   50 101
i 5 319.223 0.066  88 67
i 5 319.223 0.066  93 75
i 5 319.223 0.067  76 101
i 1 319.223 0.255  50 81
i 2 319.223 0.375  57 113
i 5 319.369 0.069  76 85
i 5 319.369 0.076  88 68
i 5 319.369 0.089  93 76
i 5 319.66  0.066  88 67
i 5 319.66  0.067  93 79
i 2 319.66  0.074  57 101
i 5 319.66  0.076  76 90
i 5 319.806 0.078  88 69
i 5 319.806 0.08   69 101
i 5 319.806 0.085  93 77
i 1 319.806 0.34   50 70
i 5 320.097 0.064  88 67
i 2 320.097 0.069  57 101
i 5 320.097 0.073  93 75
i 3 320.097 0.079  81 76
i 5 320.097 0.08   69 81
i 5 320.388 0.061  76 85
i 5 320.388 0.066  88 69
i 2 320.388 0.068  57 101
i 5 320.388 0.069  93 81
i 3 320.388 0.078  81 76
i 1 320.388 0.35   50 74
i 5 320.534 0.066  76 85
i 5 320.534 0.068  88 66
i 5 320.534 0.079  93 75
i 2 320.679 0.067  57 113
i 5 320.825 0.058  88 69
i 5 320.825 0.061  93 81
i 5 320.825 0.063  76 85
i 3 320.825 0.092  81 85
i 5 320.971 0.062  88 69
i 2 320.971 0.073  57 113
i 5 320.971 0.076  93 76
i 5 320.971 0.087  79 101
i 1 320.971 0.322  50 74
i 3 321.116 0.05   81 76
i 3 321.116 0.07   79 85
i 2 321.262 0.066  57 101
i 3 321.262 0.093  81 78
i 5 321.553 0.058  88 66
i 5 321.553 0.058  76 79
i 5 321.553 0.068  93 74
i 1 321.553 0.351  50 72
i 2 321.553 0.353  57 113
i 5 321.699 0.056  76 79
i 5 321.699 0.062  88 71
i 5 321.699 0.074  93 77
i 5 321.99  0.058  88 72
i 5 321.99  0.058  93 85
i 5 321.99  0.064  76 85
i 2 321.99  0.079  57 81
i 5 322.136 0.067  88 68
i 5 322.136 0.073  93 79
i 5 322.136 0.083  69 90
i 1 322.136 0.336  50 74
i 5 322.427 0.061  88 73
i 5 322.427 0.066  93 83
i 2 322.427 0.069  57 101
i 3 322.427 0.08   81 78
i 5 322.427 0.093  69 90
i 5 322.718 0.05   88 70
i 5 322.718 0.063  93 85
i 5 322.718 0.064  76 85
i 2 322.718 0.068  57 101
i 3 322.718 0.089  81 78
i 1 322.718 0.37   50 72
i 5 322.864 0.058  88 69
i 5 322.864 0.072  93 77
i 5 322.864 0.08   76 85
i 2 323.01  0.058  57 90
i 5 323.155 0.051  88 68
i 5 323.155 0.064  76 85
i 5 323.155 0.066  93 81
i 3 323.155 0.086  81 85
i 5 323.301 0.063  88 72
i 2 323.301 0.067  57 113
i 5 323.301 0.076  93 78
i 5 323.301 0.102  79 101
i 1 323.301 0.351  50 76
i 3 323.446 0.07   79 78
i 2 323.592 0.057  57 101
i 3 323.592 0.089  81 85
i 5 323.883 0.059  88 69
i 5 323.883 0.062  93 78
i 5 323.883 0.062  76 85
i 1 323.883 0.352  50 76
i 2 323.883 0.353  57 101
i 5 324.029 0.068  88 68
i 5 324.029 0.076  93 75
i 5 324.029 0.084  76 81
i 5 324.32  0.052  88 69
i 5 324.32  0.059  93 81
i 5 324.32  0.066  76 90
i 2 324.32  0.069  57 85
i 5 324.466 0.066  88 71
i 5 324.466 0.075  93 77
i 5 324.466 0.108  69 76
i 1 324.466 0.352  50 78
i 5 324.757 0.057  88 70
i 5 324.757 0.064  93 81
i 2 324.757 0.067  57 90
i 3 324.757 0.074  81 81
i 5 324.757 0.087  69 72
i 5 325.048 0.057  88 72
i 5 325.048 0.061  93 81
i 5 325.048 0.063  76 85
i 2 325.048 0.07   57 113
i 3 325.048 0.084  81 85
i 1 325.048 0.347  50 78
i 5 325.194 0.063  88 71
i 5 325.194 0.069  93 75
i 5 325.194 0.076  76 81
i 2 325.34  0.058  57 90
i 5 325.485 0.045  88 69
i 5 325.485 0.058  93 81
i 5 325.485 0.075  76 85
i 3 325.485 0.086  81 85
i 5 325.631 0.064  88 73
i 2 325.631 0.068  57 101
i 5 325.631 0.074  93 85
i 5 325.631 0.092  79 101
i 1 325.631 0.375  50 81
i 3 325.777 0.074  79 78
i 2 325.922 0.058  57 101
i 3 325.922 0.09   81 81
i 5 326.213 0.05   89 68
i 5 326.213 0.053  96 75
i 2 326.213 0.331  57 113
i 1 326.213 0.345  50 74
i 5 326.359 0.064  89 68
i 5 326.359 0.072  96 75
i 5 326.65  0.052  96 90
i 5 326.65  0.058  89 73
i 2 326.65  0.07   57 90
i 5 326.796 0.068  89 70
i 5 326.796 0.07   96 81
i 1 326.796 0.362  50 81
i 5 327.087 0.063  96 87
i 5 327.087 0.067  89 73
i 2 327.087 0.068  57 101
i 3 327.087 0.076  81 85
i 5 327.378 0.063  89 72
i 2 327.378 0.067  57 113
i 5 327.378 0.068  96 85
i 3 327.378 0.081  81 85
i 1 327.378 0.342  50 85
i 5 327.524 0.061  89 69
i 5 327.524 0.069  96 83
i 2 327.67  0.062  57 101
i 5 327.815 0.053  89 71
i 5 327.815 0.053  96 85
i 3 327.815 0.083  81 85
i 5 327.961 0.063  89 77
i 5 327.961 0.066  96 83
i 2 327.961 0.073  57 101
i 1 327.961 0.174  50 101
i 3 328.107 0.066  79 78
i 2 328.252 0.066  57 101
i 3 328.252 0.095  81 90
i 1 328.252 0.144  50 85
i 1 328.544 0.02   50 101
i 5 328.544 0.066  88 67
i 5 328.544 0.066  93 75
i 5 328.544 0.067  76 101
i 1 328.544 0.255  50 81
i 2 328.544 0.351  57 101
i 5 328.689 0.069  76 85
i 5 328.689 0.076  88 68
i 5 328.689 0.089  93 76
i 5 328.98  0.066  88 67
i 5 328.98  0.067  93 79
i 5 328.98  0.076  76 90
i 2 328.98  0.078  57 85
i 5 329.126 0.078  88 69
i 5 329.126 0.08   69 101
i 5 329.126 0.085  93 77
i 1 329.126 0.34   50 70
i 5 329.417 0.064  88 67
i 5 329.417 0.073  93 75
i 2 329.417 0.076  57 101
i 3 329.417 0.079  81 76
i 5 329.417 0.08   69 81
i 5 329.709 0.061  76 85
i 5 329.709 0.066  88 69
i 5 329.709 0.069  93 81
i 2 329.709 0.074  57 113
i 3 329.709 0.078  81 76
i 1 329.709 0.35   50 74
i 5 329.854 0.066  76 85
i 5 329.854 0.068  88 66
i 5 329.854 0.079  93 75
i 2 330     0.072  57 101
i 5 330.145 0.058  88 69
i 5 330.145 0.061  93 81
i 5 330.145 0.063  76 85
i 3 330.145 0.092  81 85
i 5 330.291 0.062  88 69
i 5 330.291 0.076  93 76
i 2 330.291 0.079  57 90
i 5 330.291 0.087  79 101
i 1 330.291 0.322  50 74
i 3 330.437 0.05   81 76
i 3 330.437 0.07   79 85
i 2 330.582 0.076  57 85
i 3 330.582 0.093  81 78
i 5 330.874 0.058  88 66
i 5 330.874 0.058  76 79
i 5 330.874 0.068  93 74
i 2 330.874 0.313  57 101
i 1 330.874 0.351  50 72
i 5 331.019 0.056  76 79
i 5 331.019 0.062  88 71
i 5 331.019 0.074  93 77
i 5 331.311 0.058  88 72
i 5 331.311 0.058  93 85
i 5 331.311 0.064  76 85
i 2 331.311 0.101  57 85
i 5 331.456 0.067  88 68
i 5 331.456 0.073  93 79
i 5 331.456 0.083  69 90
i 1 331.456 0.336  50 74
i 5 331.747 0.061  88 73
i 5 331.747 0.066  93 83
i 3 331.747 0.08   81 78
i 5 331.747 0.093  69 90
i 2 331.747 0.095  57 90
i 5 332.039 0.05   88 70
i 5 332.039 0.063  93 85
i 5 332.039 0.064  76 85
i 3 332.039 0.089  81 78
i 2 332.039 0.095  57 90
i 1 332.039 0.37   50 72
i 5 332.184 0.058  88 69
i 5 332.184 0.072  93 77
i 5 332.184 0.08   76 85
i 2 332.33  0.075  57 78
i 5 332.476 0.051  88 68
i 5 332.476 0.064  76 85
i 5 332.476 0.066  93 81
i 3 332.476 0.086  81 85
i 5 332.621 0.063  88 72
i 5 332.621 0.076  93 78
i 2 332.621 0.095  57 90
i 5 332.621 0.102  79 101
i 1 332.621 0.351  50 76
i 3 332.767 0.07   79 78
i 2 332.912 0.08   57 81
i 3 332.912 0.089  81 85
i 5 333.204 0.059  88 69
i 5 333.204 0.062  93 78
i 5 333.204 0.062  76 85
i 1 333.204 0.352  50 76
i 2 333.204 0.381  57 90
i 5 333.349 0.068  88 68
i 5 333.349 0.076  93 75
i 5 333.349 0.084  76 81
i 5 333.641 0.052  88 69
i 5 333.641 0.059  93 81
i 5 333.641 0.066  76 90
i 2 333.641 0.079  57 78
i 5 333.786 0.066  88 71
i 5 333.786 0.075  93 77
i 5 333.786 0.108  69 76
i 1 333.786 0.352  50 78
i 5 334.078 0.057  88 70
i 5 334.078 0.064  93 81
i 2 334.078 0.073  57 90
i 3 334.078 0.074  81 81
i 5 334.078 0.087  69 72
i 5 334.369 0.057  88 72
i 5 334.369 0.061  93 81
i 5 334.369 0.063  76 85
i 2 334.369 0.08   57 90
i 3 334.369 0.084  81 85
i 1 334.369 0.347  50 78
i 5 334.514 0.063  88 71
i 5 334.514 0.069  93 75
i 5 334.514 0.076  76 81
i 2 334.66  0.074  57 90
i 5 334.806 0.045  88 69
i 5 334.806 0.058  93 81
i 5 334.806 0.075  76 85
i 3 334.806 0.086  81 85
i 5 334.951 0.064  88 73
i 5 334.951 0.074  93 85
i 2 334.951 0.087  57 101
i 5 334.951 0.092  79 101
i 1 334.951 0.375  50 81
i 3 335.097 0.074  79 78
i 2 335.243 0.074  57 90
i 3 335.243 0.09   81 81
i 5 335.534 0.05   89 68
i 5 335.534 0.053  96 75
i 1 335.534 0.345  50 74
i 2 335.534 0.382  57 113
i 5 335.679 0.064  89 68
i 5 335.679 0.072  96 75
i 5 335.971 0.052  96 90
i 5 335.971 0.058  89 73
i 2 335.971 0.08   57 76
i 5 336.116 0.068  89 70
i 5 336.116 0.07   96 81
i 1 336.116 0.362  50 81
i 5 336.408 0.063  96 87
i 5 336.408 0.067  89 73
i 2 336.408 0.073  57 101
i 3 336.408 0.076  81 85
i 5 336.699 0.063  89 72
i 5 336.699 0.068  96 85
i 2 336.699 0.079  57 101
i 3 336.699 0.081  81 85
i 1 336.699 0.342  50 85
i 5 336.845 0.061  89 69
i 5 336.845 0.069  96 83
i 2 336.99  0.079  57 90
i 5 337.136 0.053  89 71
i 5 337.136 0.053  96 85
i 3 337.136 0.083  81 85
i 5 337.281 0.063  89 77
i 5 337.281 0.066  96 83
i 2 337.281 0.079  57 101
i 1 337.281 0.174  50 101
i 3 337.427 0.066  79 78
i 2 337.573 0.084  57 101
i 3 337.573 0.095  81 90
i 1 337.573 0.144  50 85
i 1 337.864 0.02   50 101
i 5 337.864 0.066  88 67
i 5 337.864 0.066  93 75
i 5 337.864 0.067  76 101
i 1 337.864 0.255  50 81
i 2 337.864 0.335  57 113
i 5 338.01  0.069  76 85
i 5 338.01  0.076  88 68
i 5 338.01  0.089  93 76
i 5 338.301 0.066  88 67
i 5 338.301 0.067  93 79
i 5 338.301 0.076  76 90
i 2 338.301 0.085  57 81
i 5 338.446 0.078  88 69
i 5 338.446 0.08   69 101
i 5 338.446 0.085  93 77
i 1 338.446 0.34   50 70
i 5 338.738 0.064  88 67
i 2 338.738 0.073  57 85
i 5 338.738 0.073  93 75
i 3 338.738 0.079  81 76
i 5 338.738 0.08   69 81
i 5 339.029 0.061  76 85
i 5 339.029 0.066  88 69
i 5 339.029 0.069  93 81
i 2 339.029 0.078  57 101
i 3 339.029 0.078  81 76
i 1 339.029 0.35   50 74
i 5 339.175 0.066  76 85
i 5 339.175 0.068  88 66
i 5 339.175 0.079  93 75
i 2 339.32  0.073  57 101
i 5 339.466 0.058  88 69
i 5 339.466 0.061  93 81
i 5 339.466 0.063  76 85
i 3 339.466 0.092  81 85
i 5 339.611 0.062  88 69
i 5 339.611 0.076  93 76
i 2 339.611 0.086  57 113
i 5 339.611 0.087  79 101
i 1 339.611 0.322  50 74
i 3 339.757 0.05   81 76
i 3 339.757 0.07   79 85
i 2 339.903 0.074  57 101
i 3 339.903 0.093  81 78
i 5 340.194 0.058  88 66
i 5 340.194 0.058  76 79
i 5 340.194 0.068  93 74
i 1 340.194 0.351  50 72
i 2 340.194 0.377  57 101
i 5 340.34  0.056  76 79
i 5 340.34  0.062  88 71
i 5 340.34  0.074  93 77
i 5 340.631 0.058  88 72
i 5 340.631 0.058  93 85
i 5 340.631 0.064  76 85
i 2 340.631 0.08   57 85
i 5 340.777 0.067  88 68
i 5 340.777 0.073  93 79
i 5 340.777 0.083  69 90
i 1 340.777 0.336  50 74
i 5 341.068 0.061  88 73
i 5 341.068 0.066  93 83
i 2 341.068 0.076  57 90
i 3 341.068 0.08   81 78
i 5 341.068 0.093  69 90
i 5 341.359 0.05   88 70
i 5 341.359 0.063  93 85
i 5 341.359 0.064  76 85
i 2 341.359 0.074  57 101
i 3 341.359 0.089  81 78
i 1 341.359 0.37   50 72
i 5 341.505 0.058  88 69
i 5 341.505 0.072  93 77
i 5 341.505 0.08   76 85
i 2 341.65  0.068  57 101
i 5 341.796 0.051  88 68
i 5 341.796 0.064  76 85
i 5 341.796 0.066  93 81
i 3 341.796 0.086  81 85
i 5 341.942 0.063  88 72
i 2 341.942 0.066  57 101
i 5 341.942 0.076  93 78
i 5 341.942 0.102  79 101
i 1 341.942 0.351  50 76
i 3 342.087 0.07   79 78
i 2 342.233 0.064  57 101
i 3 342.233 0.089  81 85
i 5 342.524 0.059  88 69
i 5 342.524 0.062  93 78
i 5 342.524 0.062  76 85
i 1 342.524 0.352  50 76
i 2 342.524 0.363  57 113
i 5 342.67  0.068  88 68
i 5 342.67  0.076  93 75
i 5 342.67  0.084  76 81
i 5 342.961 0.052  88 69
i 5 342.961 0.059  93 81
i 5 342.961 0.066  76 90
i 2 342.961 0.07   57 90
i 5 343.107 0.066  88 71
i 5 343.107 0.075  93 77
i 5 343.107 0.108  69 76
i 1 343.107 0.352  50 78
i 5 343.398 0.057  88 70
i 5 343.398 0.064  93 81
i 2 343.398 0.072  57 90
i 3 343.398 0.074  81 81
i 5 343.398 0.087  69 72
i 5 343.689 0.057  88 72
i 5 343.689 0.061  93 81
i 5 343.689 0.063  76 85
i 2 343.689 0.078  57 101
i 3 343.689 0.084  81 85
i 1 343.689 0.347  50 78
i 5 343.835 0.063  88 71
i 5 343.835 0.069  93 75
i 5 343.835 0.076  76 81
i 2 343.98  0.08   57 101
i 5 344.126 0.045  88 69
i 5 344.126 0.058  93 81
i 5 344.126 0.075  76 85
i 3 344.126 0.086  81 85
i 5 344.272 0.064  88 73
i 2 344.272 0.072  57 101
i 5 344.272 0.074  93 85
i 5 344.272 0.092  79 101
i 1 344.272 0.375  50 81
i 3 344.417 0.074  79 78
i 2 344.563 0.068  57 101
i 3 344.563 0.09   81 81
i 5 344.854 0.05   89 68
i 5 344.854 0.053  96 75
i 1 344.854 0.345  50 74
i 2 344.854 0.377  57 113
i 5 345     0.064  89 68
i 5 345     0.072  96 75
i 5 345.291 0.052  96 90
i 5 345.291 0.058  89 73
i 2 345.291 0.074  57 81
i 5 345.437 0.068  89 70
i 5 345.437 0.07   96 81
i 1 345.437 0.362  50 81
i 2 345.582 0.08   57 101
i 5 345.728 0.063  96 87
i 5 345.728 0.067  89 73
i 3 345.728 0.076  81 85
i 5 346.019 0.063  89 72
i 5 346.019 0.068  96 85
i 2 346.019 0.076  57 101
i 3 346.019 0.081  81 85
i 1 346.019 0.342  50 85
i 5 346.165 0.061  89 69
i 5 346.165 0.069  96 83
i 2 346.311 0.073  57 101
i 5 346.456 0.053  89 71
i 5 346.456 0.053  96 85
i 3 346.456 0.083  81 85
i 5 346.602 0.063  89 77
i 5 346.602 0.066  96 83
i 2 346.602 0.075  57 101
i 1 346.602 0.174  50 101
i 3 346.747 0.066  79 78
i 2 346.893 0.084  57 113
i 3 346.893 0.095  81 90
i 1 346.893 0.144  50 85
i 1 347.184 0.02   50 101
i 1 347.184 0.255  50 81
i 2 347.184 0.419  57 78
i 2 347.621 0.087  57 85
i 1 347.767 0.34   50 70
i 2 348.058 0.061  57 101
i 3 348.058 0.079  81 76
i 3 348.349 0.078  81 76
i 2 348.349 0.244  57 126
i 1 348.349 0.35   50 74
i 2 348.786 0.083  57 81
i 3 348.786 0.092  81 85
i 1 348.932 0.322  50 74
i 3 349.078 0.05   81 76
i 3 349.078 0.07   79 85
i 2 349.223 0.058  57 113
i 3 349.223 0.093  81 78
i 2 349.514 0.28   57 113
i 1 349.514 0.351  50 72
i 2 349.951 0.085  57 90
i 1 350.097 0.336  50 74
i 2 350.388 0.08   57 126
i 3 350.388 0.08   81 78
i 2 350.679 0.069  57 113
i 3 350.679 0.089  81 78
i 1 350.679 0.37   50 72
i 2 350.971 0.073  57 113
i 3 351.116 0.086  81 85
i 2 351.262 0.072  57 101
i 1 351.262 0.351  50 76
i 3 351.408 0.07   79 78
i 2 351.553 0.068  57 113
i 3 351.553 0.089  81 85
i 2 351.844 0.306  57 113
i 1 351.844 0.352  50 76
i 2 352.281 0.08   57 101
i 1 352.427 0.352  50 78
i 3 352.718 0.074  81 81
i 2 352.718 0.078  57 113
i 2 353.01  0.079  57 113
i 3 353.01  0.084  81 85
i 1 353.01  0.347  50 78
i 2 353.301 0.072  57 113
i 3 353.446 0.086  81 85
i 2 353.592 0.078  57 113
i 1 353.592 0.375  50 81
i 3 353.738 0.074  79 78
i 2 353.883 0.059  57 113
i 3 353.883 0.09   81 81
i 2 354.175 0.3    57 126
i 1 354.175 0.345  50 74
i 2 354.611 0.083  57 113
i 1 354.757 0.362  50 81
i 2 355.048 0.07   57 113
i 3 355.048 0.076  81 85
i 2 355.34  0.075  57 113
i 3 355.34  0.081  81 85
i 1 355.34  0.342  50 85
i 2 355.631 0.078  57 101
i 3 355.777 0.083  81 85
i 2 355.922 0.073  57 113
i 1 355.922 0.174  50 101
i 3 356.068 0.066  79 78
i 2 356.213 0.072  57 113
i 3 356.213 0.095  81 90
i 1 356.213 0.144  50 85
i 1 356.505 0.02   50 101
i 1 356.505 0.255  50 81
i 2 356.505 0.375  57 113
i 2 356.942 0.074  57 101
i 1 357.087 0.34   50 70
i 2 357.378 0.069  57 101
i 3 357.378 0.079  81 76
i 2 357.67  0.068  57 101
i 3 357.67  0.078  81 76
i 1 357.67  0.35   50 74
i 2 357.961 0.067  57 113
i 3 358.107 0.092  81 85
i 2 358.252 0.073  57 113
i 1 358.252 0.322  50 74
i 3 358.398 0.05   81 76
i 3 358.398 0.07   79 85
i 2 358.544 0.066  57 101
i 3 358.544 0.093  81 78
i 1 358.835 0.351  50 72
i 2 358.835 0.353  57 113
i 2 359.272 0.079  57 81
i 1 359.417 0.336  50 74
i 2 359.709 0.069  57 101
i 3 359.709 0.08   81 78
i 2 360     0.068  57 101
i 3 360     0.089  81 78
i 1 360     0.37   50 72
i 2 360.291 0.058  57 90
i 3 360.437 0.086  81 85
i 2 360.582 0.067  57 113
i 1 360.582 0.351  50 76
i 3 360.728 0.07   79 78
i 2 360.874 0.057  57 101
i 3 360.874 0.089  81 85
i 1 361.165 0.352  50 76
i 2 361.165 0.353  57 101
i 2 361.602 0.069  57 85
i 1 361.747 0.352  50 78
i 2 362.039 0.067  57 90
i 3 362.039 0.074  81 81
i 2 362.33  0.07   57 113
i 3 362.33  0.084  81 85
i 1 362.33  0.347  50 78
i 2 362.621 0.058  57 90
i 3 362.767 0.086  81 85
i 2 362.912 0.068  57 101
i 1 362.912 0.375  50 81
i 3 363.058 0.074  79 78
i 2 363.204 0.058  57 101
i 3 363.204 0.09   81 81
i 2 363.495 0.331  57 113
i 1 363.495 0.345  50 74
i 2 363.932 0.07   57 90
i 1 364.078 0.362  50 81
i 2 364.369 0.068  57 101
i 3 364.369 0.076  81 85
i 2 364.66  0.067  57 113
i 3 364.66  0.081  81 85
i 1 364.66  0.342  50 85
i 2 364.951 0.062  57 101
i 3 365.097 0.083  81 85
i 2 365.243 0.073  57 101
i 1 365.243 0.174  50 101
i 3 365.388 0.066  79 78
i 2 365.534 0.066  57 101
i 3 365.534 0.095  81 90
i 1 365.534 0.144  50 85
i 1 365.825 0.02   50 101
i 1 365.825 0.255  50 81
i 2 365.825 0.351  57 101
i 2 366.262 0.078  57 85
i 1 366.408 0.34   50 70
i 2 366.699 0.076  57 101
i 3 366.699 0.079  81 76
i 2 366.99  0.074  57 113
i 3 366.99  0.078  81 76
i 1 366.99  0.35   50 74
i 2 367.281 0.072  57 101
i 3 367.427 0.092  81 85
i 2 367.573 0.079  57 90
i 1 367.573 0.322  50 74
i 3 367.718 0.05   81 76
i 3 367.718 0.07   79 85
i 2 367.864 0.076  57 85
i 3 367.864 0.093  81 78
i 2 368.155 0.313  57 101
i 1 368.155 0.351  50 72
i 2 368.592 0.101  57 85
i 1 368.738 0.336  50 74
i 3 369.029 0.08   81 78
i 2 369.029 0.095  57 90
i 3 369.32  0.089  81 78
i 2 369.32  0.095  57 90
i 1 369.32  0.37   50 72
i 2 369.611 0.075  57 78
i 3 369.757 0.086  81 85
i 2 369.903 0.095  57 90
i 1 369.903 0.351  50 76
i 3 370.048 0.07   79 78
i 2 370.194 0.08   57 81
i 3 370.194 0.089  81 85
i 1 370.485 0.352  50 76
i 2 370.485 0.381  57 90
i 2 370.922 0.079  57 78
i 1 371.068 0.352  50 78
i 2 371.359 0.073  57 90
i 3 371.359 0.074  81 81
i 2 371.65  0.08   57 90
i 3 371.65  0.084  81 85
i 1 371.65  0.347  50 78
i 2 371.942 0.074  57 90
i 3 372.087 0.086  81 85
i 2 372.233 0.087  57 101
i 1 372.233 0.375  50 81
i 3 372.378 0.074  79 78
i 2 372.524 0.074  57 90
i 3 372.524 0.09   81 81
i 1 372.815 0.345  50 74
i 2 372.815 0.382  57 113
i 2 373.252 0.08   57 76
i 1 373.398 0.362  50 81
i 2 373.689 0.073  57 101
i 3 373.689 0.076  81 85
i 2 373.98  0.079  57 101
i 3 373.98  0.081  81 85
i 1 373.98  0.342  50 85
i 2 374.272 0.079  57 90
i 3 374.417 0.083  81 85
i 2 374.563 0.079  57 101
i 1 374.563 0.174  50 101
i 3 374.709 0.066  79 78
i 2 374.854 0.084  57 101
i 3 374.854 0.095  81 90
i 1 374.854 0.144  50 85
i 1 375.145 0.02   50 101
i 1 375.145 0.255  50 81
i 2 375.145 0.335  57 113
i 2 375.582 0.085  57 81
i 1 375.728 0.34   50 70
i 2 376.019 0.073  57 85
i 3 376.019 0.079  81 76
i 2 376.311 0.078  57 101
i 3 376.311 0.078  81 76
i 1 376.311 0.35   50 74
i 2 376.602 0.073  57 101
i 3 376.747 0.092  81 85
i 2 376.893 0.086  57 113
i 1 376.893 0.322  50 74
i 3 377.039 0.05   81 76
i 3 377.039 0.07   79 85
i 2 377.184 0.074  57 101
i 3 377.184 0.093  81 78
i 1 377.476 0.351  50 72
i 2 377.476 0.377  57 101
i 2 377.912 0.08   57 85
i 1 378.058 0.336  50 74
i 2 378.349 0.076  57 90
i 3 378.349 0.08   81 78
i 2 378.641 0.074  57 101
i 3 378.641 0.089  81 78
i 1 378.641 0.37   50 72
i 2 378.932 0.068  57 101
i 3 379.077 0.086  81 85
i 2 379.223 0.066  57 101
i 1 379.223 0.351  50 76
i 3 379.369 0.07   79 78
i 2 379.514 0.064  57 101
i 3 379.514 0.089  81 85
i 1 379.806 0.352  50 76
i 2 379.806 0.363  57 113
i 2 380.243 0.07   57 90
i 1 380.388 0.352  50 78
i 2 380.679 0.072  57 90
i 3 380.679 0.074  81 81
i 2 380.971 0.078  57 101
i 3 380.971 0.084  81 85
i 1 380.971 0.347  50 78
i 2 381.262 0.08   57 101
i 3 381.408 0.086  81 85
i 2 381.553 0.072  57 101
i 1 381.553 0.375  50 81
i 3 381.699 0.074  79 78
i 2 381.844 0.068  57 101
i 3 381.844 0.09   81 81
i 1 382.136 0.345  50 74
i 2 382.136 0.377  57 113
i 2 382.573 0.074  57 81
i 1 382.718 0.362  50 81
i 2 382.864 0.08   57 101
i 3 383.01  0.076  81 85
i 2 383.301 0.076  57 101
i 3 383.301 0.081  81 85
i 1 383.301 0.342  50 85
i 2 383.592 0.073  57 101
i 3 383.738 0.083  81 85
i 2 383.883 0.075  57 101
i 1 383.883 0.174  50 101
i 3 384.029 0.066  79 78
i 2 384.175 0.084  57 113
i 3 384.175 0.095  81 90
i 1 384.175 0.144  50 85
i 1 384.466 0.02   50 101
i 5 384.466 0.066  88 67
i 5 384.466 0.066  93 75
i 1 384.466 0.255  50 81
i 2 384.466 0.419  57 78
i 5 384.611 0.076  88 68
i 5 384.611 0.089  93 76
i 5 384.757 0.124  81 69
i 5 384.903 0.066  88 67
i 5 384.903 0.067  93 79
i 2 384.903 0.087  57 85
i 5 385.048 0.078  88 69
i 5 385.048 0.085  93 77
i 1 385.048 0.34   50 70
i 2 385.34  0.061  57 101
i 5 385.34  0.064  88 67
i 5 385.34  0.073  93 75
i 5 385.34  0.133  81 70
i 5 385.631 0.066  88 69
i 5 385.631 0.069  93 81
i 2 385.631 0.244  57 126
i 1 385.631 0.35   50 74
i 5 385.777 0.068  88 66
i 5 385.777 0.079  93 75
i 5 385.922 0.123  81 69
i 5 386.068 0.058  88 69
i 5 386.068 0.061  93 81
i 2 386.068 0.083  57 81
i 5 386.213 0.062  88 69
i 5 386.213 0.076  93 76
i 1 386.213 0.322  50 74
i 2 386.505 0.058  57 113
i 5 386.505 0.108  81 67
i 5 386.796 0.058  88 66
i 5 386.796 0.068  93 74
i 2 386.796 0.28   57 113
i 1 386.796 0.351  50 72
i 5 386.942 0.062  88 71
i 5 386.942 0.074  93 77
i 5 387.087 0.136  81 70
i 5 387.233 0.058  88 72
i 5 387.233 0.058  93 85
i 2 387.233 0.085  57 90
i 5 387.378 0.067  88 68
i 5 387.378 0.073  93 79
i 1 387.378 0.336  50 74
i 5 387.67  0.061  88 73
i 5 387.67  0.066  93 83
i 2 387.67  0.08   57 126
i 5 387.67  0.123  81 70
i 5 387.961 0.05   88 70
i 5 387.961 0.063  93 85
i 2 387.961 0.069  57 113
i 1 387.961 0.37   50 72
i 5 388.107 0.058  88 69
i 5 388.107 0.072  93 77
i 2 388.252 0.073  57 113
i 5 388.252 0.133  81 69
i 5 388.398 0.051  88 68
i 5 388.398 0.066  93 81
i 5 388.544 0.063  88 72
i 2 388.544 0.072  57 101
i 5 388.544 0.076  93 78
i 1 388.544 0.351  50 76
i 2 388.835 0.068  57 113
i 5 388.835 0.133  81 69
i 5 389.126 0.059  88 69
i 5 389.126 0.062  93 78
i 2 389.126 0.306  57 113
i 1 389.126 0.352  50 76
i 5 389.272 0.068  88 68
i 5 389.272 0.076  93 75
i 5 389.417 0.15   81 68
i 5 389.563 0.052  88 69
i 5 389.563 0.059  93 81
i 2 389.563 0.08   57 101
i 5 389.709 0.066  88 71
i 5 389.709 0.075  93 77
i 1 389.709 0.352  50 78
i 5 390     0.057  88 70
i 5 390     0.064  93 81
i 2 390     0.078  57 113
i 5 390     0.131  81 68
i 5 390.291 0.057  88 72
i 5 390.291 0.061  93 81
i 2 390.291 0.079  57 113
i 1 390.291 0.347  50 78
i 5 390.437 0.063  88 71
i 5 390.437 0.069  93 75
i 2 390.582 0.072  57 113
i 5 390.582 0.136  81 68
i 5 390.728 0.045  88 69
i 5 390.728 0.058  93 81
i 5 390.874 0.064  88 73
i 5 390.874 0.074  93 85
i 2 390.874 0.078  57 113
i 1 390.874 0.375  50 81
i 2 391.165 0.059  57 113
i 5 391.165 0.137  81 67
i 5 391.456 0.05   89 68
i 5 391.456 0.053  96 75
i 2 391.456 0.3    57 126
i 1 391.456 0.345  50 74
i 5 391.602 0.064  89 68
i 5 391.602 0.072  96 75
i 5 391.747 0.131  81 68
i 5 391.893 0.052  96 90
i 5 391.893 0.058  89 73
i 2 391.893 0.083  57 113
i 5 392.039 0.068  89 70
i 5 392.039 0.07   96 81
i 1 392.039 0.362  50 81
i 5 392.33  0.063  96 87
i 5 392.33  0.067  89 73
i 2 392.33  0.07   57 113
i 5 392.33  0.137  81 67
i 5 392.621 0.063  89 72
i 5 392.621 0.068  96 85
i 2 392.621 0.075  57 113
i 1 392.621 0.342  50 85
i 5 392.767 0.061  89 69
i 5 392.767 0.069  96 83
i 2 392.912 0.078  57 101
i 5 392.912 0.153  81 68
i 5 393.058 0.053  89 71
i 5 393.058 0.053  96 85
i 5 393.204 0.063  89 77
i 5 393.204 0.066  96 83
i 2 393.204 0.073  57 113
i 1 393.204 0.174  50 101
i 2 393.495 0.072  57 113
i 5 393.495 0.112  81 68
i 1 393.495 0.144  50 85
i 1 393.786 0.02   50 101
i 5 393.786 0.066  88 67
i 5 393.786 0.066  93 75
i 1 393.786 0.255  50 81
i 2 393.786 0.375  57 113
i 4 393.786 111.209     57 72
i 4 393.786 111.209     69 74
i 5 393.932 0.076  88 68
i 5 393.932 0.089  93 76
i 5 394.077 0.124  81 69
i 3 394.077 0.277  45 72
i 5 394.223 0.066  88 67
i 5 394.223 0.067  93 79
i 2 394.223 0.074  57 101
i 5 394.369 0.078  88 69
i 5 394.369 0.085  93 77
i 1 394.369 0.34   50 70
i 5 394.66  0.064  88 67
i 2 394.66  0.069  57 101
i 5 394.66  0.073  93 75
i 5 394.66  0.133  81 70
i 3 394.66  0.329  45 69
i 5 394.951 0.066  88 69
i 2 394.951 0.068  57 101
i 5 394.951 0.069  93 81
i 1 394.951 0.35   50 74
i 5 395.097 0.068  88 66
i 5 395.097 0.079  93 75
i 2 395.243 0.067  57 113
i 5 395.243 0.123  81 69
i 3 395.243 0.352  45 68
i 5 395.388 0.058  88 69
i 5 395.388 0.061  93 81
i 5 395.534 0.062  88 69
i 2 395.534 0.073  57 113
i 5 395.534 0.076  93 76
i 1 395.534 0.322  50 74
i 2 395.825 0.066  57 101
i 5 395.825 0.108  81 67
i 3 395.825 0.353  45 72
i 5 396.116 0.058  88 66
i 5 396.116 0.068  93 74
i 1 396.116 0.351  50 72
i 2 396.116 0.353  57 113
i 5 396.262 0.062  88 71
i 5 396.262 0.074  93 77
i 5 396.408 0.136  81 70
i 3 396.408 0.317  45 70
i 5 396.553 0.058  88 72
i 5 396.553 0.058  93 85
i 2 396.553 0.079  57 81
i 5 396.699 0.067  88 68
i 5 396.699 0.073  93 79
i 1 396.699 0.336  50 74
i 5 396.99  0.061  88 73
i 5 396.99  0.066  93 83
i 2 396.99  0.069  57 101
i 5 396.99  0.123  81 70
i 3 396.99  0.312  45 74
i 5 397.281 0.05   88 70
i 5 397.281 0.063  93 85
i 2 397.281 0.068  57 101
i 1 397.281 0.37   50 72
i 5 397.427 0.058  88 69
i 5 397.427 0.072  93 77
i 2 397.573 0.058  57 90
i 5 397.573 0.133  81 69
i 3 397.573 0.285  45 78
i 5 397.718 0.051  88 68
i 5 397.718 0.066  93 81
i 5 397.864 0.063  88 72
i 2 397.864 0.067  57 113
i 5 397.864 0.076  93 78
i 3 397.864 0.292  57 71
i 1 397.864 0.351  50 76
i 2 398.155 0.057  57 101
i 5 398.155 0.133  81 69
i 3 398.155 0.306  45 78
i 5 398.446 0.059  88 69
i 5 398.446 0.062  93 78
i 1 398.446 0.352  50 76
i 2 398.446 0.353  57 101
i 5 398.592 0.068  88 68
i 5 398.592 0.076  93 75
i 5 398.738 0.15   81 68
i 3 398.738 0.347  45 72
i 5 398.883 0.052  88 69
i 5 398.883 0.059  93 81
i 2 398.883 0.069  57 85
i 5 399.029 0.066  88 71
i 5 399.029 0.075  93 77
i 1 399.029 0.352  50 78
i 5 399.32  0.057  88 70
i 5 399.32  0.064  93 81
i 2 399.32  0.067  57 90
i 5 399.32  0.131  81 68
i 3 399.32  0.339  45 74
i 5 399.611 0.057  88 72
i 5 399.611 0.061  93 81
i 2 399.611 0.07   57 113
i 1 399.611 0.347  50 78
i 5 399.757 0.063  88 71
i 5 399.757 0.069  93 75
i 2 399.903 0.058  57 90
i 5 399.903 0.136  81 68
i 3 399.903 0.325  45 74
i 5 400.048 0.045  88 69
i 5 400.048 0.058  93 81
i 5 400.194 0.064  88 73
i 2 400.194 0.068  57 101
i 5 400.194 0.074  93 85
i 1 400.194 0.375  50 81
i 2 400.485 0.058  57 101
i 5 400.485 0.137  81 67
i 3 400.485 0.326  45 74
i 5 400.777 0.05   89 68
i 5 400.777 0.053  96 75
i 2 400.777 0.331  57 113
i 1 400.777 0.345  50 74
i 5 400.922 0.064  89 68
i 5 400.922 0.072  96 75
i 5 401.068 0.131  81 68
i 3 401.068 0.329  45 76
i 5 401.213 0.052  96 90
i 5 401.213 0.058  89 73
i 2 401.213 0.07   57 90
i 5 401.359 0.068  89 70
i 5 401.359 0.07   96 81
i 1 401.359 0.362  50 81
i 5 401.65  0.063  96 87
i 5 401.65  0.067  89 73
i 2 401.65  0.068  57 101
i 5 401.65  0.137  81 67
i 3 401.65  0.32   45 78
i 5 401.942 0.063  89 72
i 2 401.942 0.067  57 113
i 5 401.942 0.068  96 85
i 1 401.942 0.342  50 85
i 5 402.087 0.061  89 69
i 5 402.087 0.069  96 83
i 2 402.233 0.062  57 101
i 5 402.233 0.153  81 68
i 3 402.233 0.312  45 78
i 5 402.378 0.053  89 71
i 5 402.378 0.053  96 85
i 5 402.524 0.063  89 77
i 5 402.524 0.066  96 83
i 2 402.524 0.073  57 101
i 1 402.524 0.174  50 101
i 3 402.524 0.312  57 70
i 3 402.815 0.036  45 81
i 2 402.815 0.066  57 101
i 5 402.815 0.112  81 68
i 1 402.815 0.144  50 85
i 1 403.107 0.02   50 101
i 5 403.107 0.066  88 67
i 5 403.107 0.066  93 75
i 1 403.107 0.255  50 81
i 2 403.107 0.351  57 101
i 5 403.252 0.076  88 68
i 5 403.252 0.089  93 76
i 5 403.398 0.124  81 69
i 3 403.398 0.277  45 72
i 5 403.544 0.066  88 67
i 5 403.544 0.067  93 79
i 2 403.544 0.078  57 85
i 5 403.689 0.078  88 69
i 5 403.689 0.085  93 77
i 1 403.689 0.34   50 70
i 5 403.98  0.064  88 67
i 5 403.98  0.073  93 75
i 2 403.98  0.076  57 101
i 5 403.98  0.133  81 70
i 3 403.98  0.329  45 69
i 5 404.272 0.066  88 69
i 5 404.272 0.069  93 81
i 2 404.272 0.074  57 113
i 1 404.272 0.35   50 74
i 5 404.417 0.068  88 66
i 5 404.417 0.079  93 75
i 2 404.563 0.072  57 101
i 5 404.563 0.123  81 69
i 3 404.563 0.352  45 68
i 5 404.709 0.058  88 69
i 5 404.709 0.061  93 81
i 5 404.854 0.062  88 69
i 5 404.854 0.076  93 76
i 2 404.854 0.079  57 90
i 1 404.854 0.322  50 74
i 2 405.145 0.076  57 85
i 5 405.145 0.108  81 67
i 3 405.145 0.353  45 72
i 5 405.437 0.058  88 66
i 5 405.437 0.068  93 74
i 2 405.437 0.313  57 101
i 1 405.437 0.351  50 72
i 5 405.582 0.062  88 71
i 5 405.582 0.074  93 77
i 5 405.728 0.136  81 70
i 3 405.728 0.317  45 70
i 5 405.874 0.058  88 72
i 5 405.874 0.058  93 85
i 2 405.874 0.101  57 85
i 5 406.019 0.067  88 68
i 5 406.019 0.073  93 79
i 1 406.019 0.336  50 74
i 5 406.31  0.061  88 73
i 5 406.31  0.066  93 83
i 2 406.31  0.095  57 90
i 5 406.31  0.123  81 70
i 3 406.31  0.312  45 74
i 5 406.602 0.05   88 70
i 5 406.602 0.063  93 85
i 2 406.602 0.095  57 90
i 1 406.602 0.37   50 72
i 5 406.747 0.058  88 69
i 5 406.747 0.072  93 77
i 2 406.893 0.075  57 78
i 5 406.893 0.133  81 69
i 3 406.893 0.285  45 78
i 5 407.039 0.051  88 68
i 5 407.039 0.066  93 81
i 5 407.184 0.063  88 72
i 5 407.184 0.076  93 78
i 2 407.184 0.095  57 90
i 3 407.184 0.292  57 71
i 1 407.184 0.351  50 76
i 2 407.476 0.08   57 81
i 5 407.476 0.133  81 69
i 3 407.476 0.306  45 78
i 5 407.767 0.059  88 69
i 5 407.767 0.062  93 78
i 1 407.767 0.352  50 76
i 2 407.767 0.381  57 90
i 5 407.912 0.068  88 68
i 5 407.912 0.076  93 75
i 5 408.058 0.15   81 68
i 3 408.058 0.347  45 72
i 5 408.204 0.052  88 69
i 5 408.204 0.059  93 81
i 2 408.204 0.079  57 78
i 5 408.349 0.066  88 71
i 5 408.349 0.075  93 77
i 1 408.349 0.352  50 78
i 5 408.641 0.057  88 70
i 5 408.641 0.064  93 81
i 2 408.641 0.073  57 90
i 5 408.641 0.131  81 68
i 3 408.641 0.339  45 74
i 5 408.932 0.057  88 72
i 5 408.932 0.061  93 81
i 2 408.932 0.08   57 90
i 1 408.932 0.347  50 78
i 5 409.077 0.063  88 71
i 5 409.077 0.069  93 75
i 2 409.223 0.074  57 90
i 5 409.223 0.136  81 68
i 3 409.223 0.325  45 74
i 5 409.369 0.045  88 69
i 5 409.369 0.058  93 81
i 5 409.514 0.064  88 73
i 5 409.514 0.074  93 85
i 2 409.514 0.087  57 101
i 1 409.514 0.375  50 81
i 2 409.806 0.074  57 90
i 5 409.806 0.137  81 67
i 3 409.806 0.326  45 74
i 5 410.097 0.05   89 68
i 5 410.097 0.053  96 75
i 1 410.097 0.345  50 74
i 2 410.097 0.382  57 113
i 5 410.243 0.064  89 68
i 5 410.243 0.072  96 75
i 5 410.388 0.131  81 68
i 3 410.388 0.329  45 76
i 5 410.534 0.052  96 90
i 5 410.534 0.058  89 73
i 2 410.534 0.08   57 76
i 5 410.679 0.068  89 70
i 5 410.679 0.07   96 81
i 1 410.679 0.362  50 81
i 5 410.971 0.063  96 87
i 5 410.971 0.067  89 73
i 2 410.971 0.073  57 101
i 5 410.971 0.137  81 67
i 3 410.971 0.32   45 78
i 5 411.262 0.063  89 72
i 5 411.262 0.068  96 85
i 2 411.262 0.079  57 101
i 1 411.262 0.342  50 85
i 5 411.408 0.061  89 69
i 5 411.408 0.069  96 83
i 2 411.553 0.079  57 90
i 5 411.553 0.153  81 68
i 3 411.553 0.312  45 78
i 5 411.699 0.053  89 71
i 5 411.699 0.053  96 85
i 5 411.844 0.063  89 77
i 5 411.844 0.066  96 83
i 2 411.844 0.079  57 101
i 1 411.844 0.174  50 101
i 3 411.844 0.312  57 70
i 3 412.136 0.036  45 81
i 2 412.136 0.084  57 101
i 5 412.136 0.112  81 68
i 1 412.136 0.144  50 85
i 1 412.427 0.02   50 101
i 5 412.427 0.066  88 67
i 5 412.427 0.066  93 75
i 1 412.427 0.255  50 81
i 2 412.427 0.335  57 113
i 5 412.573 0.076  88 68
i 5 412.573 0.089  93 76
i 5 412.718 0.124  81 69
i 3 412.718 0.277  45 72
i 5 412.864 0.066  88 67
i 5 412.864 0.067  93 79
i 2 412.864 0.085  57 81
i 5 413.01  0.078  88 69
i 5 413.01  0.085  93 77
i 1 413.01  0.34   50 70
i 5 413.301 0.064  88 67
i 2 413.301 0.073  57 85
i 5 413.301 0.073  93 75
i 5 413.301 0.133  81 70
i 3 413.301 0.329  45 69
i 5 413.592 0.066  88 69
i 5 413.592 0.069  93 81
i 2 413.592 0.078  57 101
i 1 413.592 0.35   50 74
i 5 413.738 0.068  88 66
i 5 413.738 0.079  93 75
i 2 413.883 0.073  57 101
i 5 413.883 0.123  81 69
i 3 413.883 0.352  45 68
i 5 414.029 0.058  88 69
i 5 414.029 0.061  93 81
i 5 414.175 0.062  88 69
i 5 414.175 0.076  93 76
i 2 414.175 0.086  57 113
i 1 414.175 0.322  50 74
i 2 414.466 0.074  57 101
i 5 414.466 0.108  81 67
i 3 414.466 0.353  45 72
i 5 414.757 0.058  88 66
i 5 414.757 0.068  93 74
i 1 414.757 0.351  50 72
i 2 414.757 0.377  57 101
i 5 414.903 0.062  88 71
i 5 414.903 0.074  93 77
i 5 415.048 0.136  81 70
i 3 415.048 0.317  45 70
i 5 415.194 0.058  88 72
i 5 415.194 0.058  93 85
i 2 415.194 0.08   57 85
i 5 415.34  0.067  88 68
i 5 415.34  0.073  93 79
i 1 415.34  0.336  50 74
i 5 415.631 0.061  88 73
i 5 415.631 0.066  93 83
i 2 415.631 0.076  57 90
i 5 415.631 0.123  81 70
i 3 415.631 0.312  45 74
i 5 415.922 0.05   88 70
i 5 415.922 0.063  93 85
i 2 415.922 0.074  57 101
i 1 415.922 0.37   50 72
i 5 416.068 0.058  88 69
i 5 416.068 0.072  93 77
i 2 416.213 0.068  57 101
i 5 416.213 0.133  81 69
i 3 416.213 0.285  45 78
i 5 416.359 0.051  88 68
i 5 416.359 0.066  93 81
i 5 416.505 0.063  88 72
i 2 416.505 0.066  57 101
i 5 416.505 0.076  93 78
i 3 416.505 0.292  57 71
i 1 416.505 0.351  50 76
i 2 416.796 0.064  57 101
i 5 416.796 0.133  81 69
i 3 416.796 0.306  45 78
i 5 417.087 0.059  88 69
i 5 417.087 0.062  93 78
i 1 417.087 0.352  50 76
i 2 417.087 0.363  57 113
i 5 417.233 0.068  88 68
i 5 417.233 0.076  93 75
i 5 417.378 0.15   81 68
i 3 417.378 0.347  45 72
i 5 417.524 0.052  88 69
i 5 417.524 0.059  93 81
i 2 417.524 0.07   57 90
i 5 417.67  0.066  88 71
i 5 417.67  0.075  93 77
i 1 417.67  0.352  50 78
i 5 417.961 0.057  88 70
i 5 417.961 0.064  93 81
i 2 417.961 0.072  57 90
i 5 417.961 0.131  81 68
i 3 417.961 0.339  45 74
i 5 418.252 0.057  88 72
i 5 418.252 0.061  93 81
i 2 418.252 0.078  57 101
i 1 418.252 0.347  50 78
i 5 418.398 0.063  88 71
i 5 418.398 0.069  93 75
i 2 418.543 0.08   57 101
i 5 418.543 0.136  81 68
i 3 418.543 0.325  45 74
i 5 418.689 0.045  88 69
i 5 418.689 0.058  93 81
i 5 418.835 0.064  88 73
i 2 418.835 0.072  57 101
i 5 418.835 0.074  93 85
i 1 418.835 0.375  50 81
i 2 419.126 0.068  57 101
i 5 419.126 0.137  81 67
i 3 419.126 0.326  45 74
i 5 419.417 0.05   89 68
i 5 419.417 0.053  96 75
i 1 419.417 0.345  50 74
i 2 419.417 0.377  57 113
i 5 419.563 0.064  89 68
i 5 419.563 0.072  96 75
i 5 419.709 0.131  81 68
i 3 419.709 0.329  45 76
i 5 419.854 0.052  96 90
i 5 419.854 0.058  89 73
i 2 419.854 0.074  57 81
i 5 420     0.068  89 70
i 5 420     0.07   96 81
i 1 420     0.362  50 81
i 2 420.145 0.08   57 101
i 5 420.291 0.063  96 87
i 5 420.291 0.067  89 73
i 5 420.291 0.137  81 67
i 3 420.291 0.32   45 78
i 5 420.582 0.063  89 72
i 5 420.582 0.068  96 85
i 2 420.582 0.076  57 101
i 1 420.582 0.342  50 85
i 5 420.728 0.061  89 69
i 5 420.728 0.069  96 83
i 2 420.874 0.073  57 101
i 5 420.874 0.153  81 68
i 3 420.874 0.312  45 78
i 5 421.019 0.053  89 71
i 5 421.019 0.053  96 85
i 5 421.165 0.063  89 77
i 5 421.165 0.066  96 83
i 2 421.165 0.075  57 101
i 1 421.165 0.174  50 101
i 3 421.165 0.312  57 70
i 3 421.456 0.036  45 81
i 2 421.456 0.084  57 113
i 5 421.456 0.112  81 68
i 1 421.456 0.144  50 85
i 1 421.747 0.02   50 101
i 5 421.747 0.066  88 67
i 5 421.747 0.066  93 75
i 1 421.747 0.255  50 81
i 2 421.747 0.419  57 78
i 5 421.893 0.076  88 68
i 5 421.893 0.089  93 76
i 3 422.039 0.277  45 72
i 5 422.184 0.066  88 67
i 5 422.184 0.067  93 79
i 2 422.184 0.087  57 85
i 5 422.33  0.078  88 69
i 5 422.33  0.085  93 77
i 1 422.33  0.34   50 70
i 2 422.621 0.061  57 101
i 5 422.621 0.064  88 67
i 5 422.621 0.073  93 75
i 3 422.621 0.329  45 69
i 5 422.912 0.066  88 69
i 5 422.912 0.069  93 81
i 2 422.912 0.244  57 126
i 1 422.912 0.35   50 74
i 5 423.058 0.068  88 66
i 5 423.058 0.079  93 75
i 3 423.204 0.352  45 68
i 5 423.349 0.058  88 69
i 5 423.349 0.061  93 81
i 2 423.349 0.083  57 81
i 5 423.495 0.062  88 69
i 5 423.495 0.076  93 76
i 1 423.495 0.322  50 74
i 2 423.786 0.058  57 113
i 3 423.786 0.353  45 72
i 5 424.077 0.058  88 66
i 5 424.077 0.068  93 74
i 2 424.077 0.28   57 113
i 1 424.077 0.351  50 72
i 5 424.223 0.062  88 71
i 5 424.223 0.074  93 77
i 3 424.369 0.317  45 70
i 5 424.514 0.058  88 72
i 5 424.514 0.058  93 85
i 2 424.514 0.085  57 90
i 5 424.66  0.067  88 68
i 5 424.66  0.073  93 79
i 1 424.66  0.336  50 74
i 5 424.951 0.061  88 73
i 5 424.951 0.066  93 83
i 2 424.951 0.08   57 126
i 3 424.951 0.312  45 74
i 5 425.243 0.05   88 70
i 5 425.243 0.063  93 85
i 2 425.243 0.069  57 113
i 1 425.243 0.37   50 72
i 5 425.388 0.058  88 69
i 5 425.388 0.072  93 77
i 2 425.534 0.073  57 113
i 3 425.534 0.285  45 78
i 5 425.679 0.051  88 68
i 5 425.679 0.066  93 81
i 5 425.825 0.063  88 72
i 2 425.825 0.072  57 101
i 5 425.825 0.076  93 78
i 3 425.825 0.292  57 71
i 1 425.825 0.351  50 76
i 2 426.116 0.068  57 113
i 3 426.116 0.306  45 78
i 5 426.408 0.059  88 69
i 5 426.408 0.062  93 78
i 2 426.408 0.306  57 113
i 1 426.408 0.352  50 76
i 5 426.553 0.068  88 68
i 5 426.553 0.076  93 75
i 3 426.699 0.347  45 72
i 5 426.844 0.052  88 69
i 5 426.844 0.059  93 81
i 2 426.844 0.08   57 101
i 5 426.99  0.066  88 71
i 5 426.99  0.075  93 77
i 1 426.99  0.352  50 78
i 5 427.281 0.057  88 70
i 5 427.281 0.064  93 81
i 2 427.281 0.078  57 113
i 3 427.281 0.339  45 74
i 5 427.573 0.057  88 72
i 5 427.573 0.061  93 81
i 2 427.573 0.079  57 113
i 1 427.573 0.347  50 78
i 5 427.718 0.063  88 71
i 5 427.718 0.069  93 75
i 2 427.864 0.072  57 113
i 3 427.864 0.325  45 74
i 5 428.01  0.045  88 69
i 5 428.01  0.058  93 81
i 5 428.155 0.064  88 73
i 5 428.155 0.074  93 85
i 2 428.155 0.078  57 113
i 1 428.155 0.375  50 81
i 2 428.446 0.059  57 113
i 3 428.446 0.326  45 74
i 5 428.738 0.05   89 68
i 5 428.738 0.053  96 75
i 2 428.738 0.3    57 126
i 1 428.738 0.345  50 74
i 5 428.883 0.064  89 68
i 5 428.883 0.072  96 75
i 3 429.029 0.329  45 76
i 5 429.175 0.052  96 90
i 5 429.175 0.058  89 73
i 2 429.175 0.083  57 113
i 5 429.32  0.068  89 70
i 5 429.32  0.07   96 81
i 1 429.32  0.362  50 81
i 5 429.611 0.063  96 87
i 5 429.611 0.067  89 73
i 2 429.611 0.07   57 113
i 3 429.611 0.32   45 78
i 5 429.903 0.063  89 72
i 5 429.903 0.068  96 85
i 2 429.903 0.075  57 113
i 1 429.903 0.342  50 85
i 5 430.048 0.061  89 69
i 5 430.048 0.069  96 83
i 2 430.194 0.078  57 101
i 3 430.194 0.312  45 78
i 5 430.34  0.053  89 71
i 5 430.34  0.053  96 85
i 5 430.485 0.063  89 77
i 5 430.485 0.066  96 83
i 2 430.485 0.073  57 113
i 1 430.485 0.174  50 101
i 3 430.485 0.312  57 70
i 3 430.776 0.036  45 81
i 2 430.776 0.072  57 113
i 1 430.776 0.144  50 85
i 1 431.068 0.02   50 101
i 5 431.068 0.066  88 67
i 5 431.068 0.066  93 75
i 1 431.068 0.255  50 81
i 2 431.068 0.375  57 113
i 5 431.213 0.076  88 68
i 5 431.213 0.089  93 76
i 3 431.359 0.277  45 72
i 5 431.505 0.066  88 67
i 5 431.505 0.067  93 79
i 2 431.505 0.074  57 101
i 5 431.65  0.078  88 69
i 5 431.65  0.085  93 77
i 1 431.65  0.34   50 70
i 5 431.942 0.064  88 67
i 2 431.942 0.069  57 101
i 5 431.942 0.073  93 75
i 3 431.942 0.329  45 69
i 5 432.233 0.066  88 69
i 2 432.233 0.068  57 101
i 5 432.233 0.069  93 81
i 1 432.233 0.35   50 74
i 5 432.378 0.068  88 66
i 5 432.378 0.079  93 75
i 2 432.524 0.067  57 113
i 3 432.524 0.352  45 68
i 5 432.67  0.058  88 69
i 5 432.67  0.061  93 81
i 5 432.815 0.062  88 69
i 2 432.815 0.073  57 113
i 5 432.815 0.076  93 76
i 1 432.815 0.322  50 74
i 2 433.107 0.066  57 101
i 3 433.107 0.353  45 72
i 5 433.398 0.058  88 66
i 5 433.398 0.068  93 74
i 1 433.398 0.351  50 72
i 2 433.398 0.353  57 113
i 5 433.543 0.062  88 71
i 5 433.543 0.074  93 77
i 3 433.689 0.317  45 70
i 5 433.835 0.058  88 72
i 5 433.835 0.058  93 85
i 2 433.835 0.079  57 81
i 5 433.98  0.067  88 68
i 5 433.98  0.073  93 79
i 1 433.98  0.336  50 74
i 5 434.272 0.061  88 73
i 5 434.272 0.066  93 83
i 2 434.272 0.069  57 101
i 3 434.272 0.312  45 74
i 5 434.563 0.05   88 70
i 5 434.563 0.063  93 85
i 2 434.563 0.068  57 101
i 1 434.563 0.37   50 72
i 5 434.709 0.058  88 69
i 5 434.709 0.072  93 77
i 2 434.854 0.058  57 90
i 3 434.854 0.285  45 78
i 5 435     0.051  88 68
i 5 435     0.066  93 81
i 5 435.145 0.063  88 72
i 2 435.145 0.067  57 113
i 5 435.145 0.076  93 78
i 3 435.145 0.292  57 71
i 1 435.145 0.351  50 76
i 2 435.437 0.057  57 101
i 3 435.437 0.306  45 78
i 5 435.728 0.059  88 69
i 5 435.728 0.062  93 78
i 1 435.728 0.352  50 76
i 2 435.728 0.353  57 101
i 5 435.874 0.068  88 68
i 5 435.874 0.076  93 75
i 3 436.019 0.347  45 72
i 5 436.165 0.052  88 69
i 5 436.165 0.059  93 81
i 2 436.165 0.069  57 85
i 5 436.31  0.066  88 71
i 5 436.31  0.075  93 77
i 1 436.31  0.352  50 78
i 5 436.602 0.057  88 70
i 5 436.602 0.064  93 81
i 2 436.602 0.067  57 90
i 3 436.602 0.339  45 74
i 5 436.893 0.057  88 72
i 5 436.893 0.061  93 81
i 2 436.893 0.07   57 113
i 1 436.893 0.347  50 78
i 5 437.039 0.063  88 71
i 5 437.039 0.069  93 75
i 2 437.184 0.058  57 90
i 3 437.184 0.325  45 74
i 5 437.33  0.045  88 69
i 5 437.33  0.058  93 81
i 5 437.476 0.064  88 73
i 2 437.476 0.068  57 101
i 5 437.476 0.074  93 85
i 1 437.476 0.375  50 81
i 2 437.767 0.058  57 101
i 3 437.767 0.326  45 74
i 5 438.058 0.05   89 68
i 5 438.058 0.053  96 75
i 2 438.058 0.331  57 113
i 1 438.058 0.345  50 74
i 5 438.204 0.064  89 68
i 5 438.204 0.072  96 75
i 3 438.349 0.329  45 76
i 5 438.495 0.052  96 90
i 5 438.495 0.058  89 73
i 2 438.495 0.07   57 90
i 5 438.641 0.068  89 70
i 5 438.641 0.07   96 81
i 1 438.641 0.362  50 81
i 5 438.932 0.063  96 87
i 5 438.932 0.067  89 73
i 2 438.932 0.068  57 101
i 3 438.932 0.32   45 78
i 5 439.223 0.063  89 72
i 2 439.223 0.067  57 113
i 5 439.223 0.068  96 85
i 1 439.223 0.342  50 85
i 5 439.369 0.061  89 69
i 5 439.369 0.069  96 83
i 2 439.514 0.062  57 101
i 3 439.514 0.312  45 78
i 5 439.66  0.053  89 71
i 5 439.66  0.053  96 85
i 5 439.806 0.063  89 77
i 5 439.806 0.066  96 83
i 2 439.806 0.073  57 101
i 1 439.806 0.174  50 101
i 3 439.806 0.312  57 70
i 3 440.097 0.036  45 81
i 2 440.097 0.066  57 101
i 1 440.097 0.144  50 85
i 1 440.388 0.02   50 101
i 5 440.388 0.066  88 67
i 5 440.388 0.066  93 75
i 1 440.388 0.255  50 81
i 2 440.388 0.351  57 101
i 5 440.534 0.076  88 68
i 5 440.534 0.089  93 76
i 3 440.679 0.277  45 72
i 5 440.825 0.066  88 67
i 5 440.825 0.067  93 79
i 2 440.825 0.078  57 85
i 5 440.971 0.078  88 69
i 5 440.971 0.085  93 77
i 1 440.971 0.34   50 70
i 5 441.262 0.064  88 67
i 5 441.262 0.073  93 75
i 2 441.262 0.076  57 101
i 3 441.262 0.329  45 69
i 5 441.553 0.066  88 69
i 5 441.553 0.069  93 81
i 2 441.553 0.074  57 113
i 1 441.553 0.35   50 74
i 5 441.699 0.068  88 66
i 5 441.699 0.079  93 75
i 2 441.844 0.072  57 101
i 3 441.844 0.352  45 68
i 5 441.99  0.058  88 69
i 5 441.99  0.061  93 81
i 5 442.136 0.062  88 69
i 5 442.136 0.076  93 76
i 2 442.136 0.079  57 90
i 1 442.136 0.322  50 74
i 2 442.427 0.076  57 85
i 3 442.427 0.353  45 72
i 5 442.718 0.058  88 66
i 5 442.718 0.068  93 74
i 2 442.718 0.313  57 101
i 1 442.718 0.351  50 72
i 5 442.864 0.062  88 71
i 5 442.864 0.074  93 77
i 3 443.01  0.317  45 70
i 5 443.155 0.058  88 72
i 5 443.155 0.058  93 85
i 2 443.155 0.101  57 85
i 5 443.301 0.067  88 68
i 5 443.301 0.073  93 79
i 1 443.301 0.336  50 74
i 5 443.592 0.061  88 73
i 5 443.592 0.066  93 83
i 2 443.592 0.095  57 90
i 3 443.592 0.312  45 74
i 5 443.883 0.05   88 70
i 5 443.883 0.063  93 85
i 2 443.883 0.095  57 90
i 1 443.883 0.37   50 72
i 5 444.029 0.058  88 69
i 5 444.029 0.072  93 77
i 2 444.175 0.075  57 78
i 3 444.175 0.285  45 78
i 5 444.32  0.051  88 68
i 5 444.32  0.066  93 81
i 5 444.466 0.063  88 72
i 5 444.466 0.076  93 78
i 2 444.466 0.095  57 90
i 3 444.466 0.292  57 71
i 1 444.466 0.351  50 76
i 2 444.757 0.08   57 81
i 3 444.757 0.306  45 78
i 5 445.048 0.059  88 69
i 5 445.048 0.062  93 78
i 1 445.048 0.352  50 76
i 2 445.048 0.381  57 90
i 5 445.194 0.068  88 68
i 5 445.194 0.076  93 75
i 3 445.34  0.347  45 72
i 5 445.485 0.052  88 69
i 5 445.485 0.059  93 81
i 2 445.485 0.079  57 78
i 5 445.631 0.066  88 71
i 5 445.631 0.075  93 77
i 1 445.631 0.352  50 78
i 5 445.922 0.057  88 70
i 5 445.922 0.064  93 81
i 2 445.922 0.073  57 90
i 3 445.922 0.339  45 74
i 5 446.213 0.057  88 72
i 5 446.213 0.061  93 81
i 2 446.213 0.08   57 90
i 1 446.213 0.347  50 78
i 5 446.359 0.063  88 71
i 5 446.359 0.069  93 75
i 2 446.505 0.074  57 90
i 3 446.505 0.325  45 74
i 5 446.65  0.045  88 69
i 5 446.65  0.058  93 81
i 5 446.796 0.064  88 73
i 5 446.796 0.074  93 85
i 2 446.796 0.087  57 101
i 1 446.796 0.375  50 81
i 2 447.087 0.074  57 90
i 3 447.087 0.326  45 74
i 5 447.378 0.05   89 68
i 5 447.378 0.053  96 75
i 1 447.378 0.345  50 74
i 2 447.378 0.382  57 113
i 5 447.524 0.064  89 68
i 5 447.524 0.072  96 75
i 3 447.67  0.329  45 76
i 5 447.815 0.052  96 90
i 5 447.815 0.058  89 73
i 2 447.815 0.08   57 76
i 5 447.961 0.068  89 70
i 5 447.961 0.07   96 81
i 1 447.961 0.362  50 81
i 5 448.252 0.063  96 87
i 5 448.252 0.067  89 73
i 2 448.252 0.073  57 101
i 3 448.252 0.32   45 78
i 5 448.543 0.063  89 72
i 5 448.543 0.068  96 85
i 2 448.543 0.079  57 101
i 1 448.543 0.342  50 85
i 5 448.689 0.061  89 69
i 5 448.689 0.069  96 83
i 2 448.835 0.079  57 90
i 3 448.835 0.312  45 78
i 5 448.98  0.053  89 71
i 5 448.98  0.053  96 85
i 5 449.126 0.063  89 77
i 5 449.126 0.066  96 83
i 2 449.126 0.079  57 101
i 1 449.126 0.174  50 101
i 3 449.126 0.312  57 70
i 3 449.417 0.036  45 81
i 2 449.417 0.084  57 101
i 1 449.417 0.144  50 85
i 1 449.709 0.02   50 101
i 5 449.709 0.066  88 67
i 5 449.709 0.066  93 75
i 1 449.709 0.255  50 81
i 2 449.709 0.335  57 113
i 5 449.854 0.076  88 68
i 5 449.854 0.089  93 76
i 3 450     0.277  45 72
i 5 450.145 0.066  88 67
i 5 450.145 0.067  93 79
i 2 450.145 0.085  57 81
i 5 450.291 0.078  88 69
i 5 450.291 0.085  93 77
i 1 450.291 0.34   50 70
i 5 450.582 0.064  88 67
i 2 450.582 0.073  57 85
i 5 450.582 0.073  93 75
i 3 450.582 0.329  45 69
i 5 450.874 0.066  88 69
i 5 450.874 0.069  93 81
i 2 450.874 0.078  57 101
i 1 450.874 0.35   50 74
i 5 451.019 0.068  88 66
i 5 451.019 0.079  93 75
i 2 451.165 0.073  57 101
i 3 451.165 0.352  45 68
i 5 451.31  0.058  88 69
i 5 451.31  0.061  93 81
i 5 451.456 0.062  88 69
i 5 451.456 0.076  93 76
i 2 451.456 0.086  57 113
i 1 451.456 0.322  50 74
i 2 451.747 0.074  57 101
i 3 451.747 0.353  45 72
i 5 452.039 0.058  88 66
i 5 452.039 0.068  93 74
i 1 452.039 0.351  50 72
i 2 452.039 0.377  57 101
i 5 452.184 0.062  88 71
i 5 452.184 0.074  93 77
i 3 452.33  0.317  45 70
i 5 452.476 0.058  88 72
i 5 452.476 0.058  93 85
i 2 452.476 0.08   57 85
i 5 452.621 0.067  88 68
i 5 452.621 0.073  93 79
i 1 452.621 0.336  50 74
i 5 452.912 0.061  88 73
i 5 452.912 0.066  93 83
i 2 452.912 0.076  57 90
i 3 452.912 0.312  45 74
i 5 453.204 0.05   88 70
i 5 453.204 0.063  93 85
i 2 453.204 0.074  57 101
i 1 453.204 0.37   50 72
i 5 453.349 0.058  88 69
i 5 453.349 0.072  93 77
i 2 453.495 0.068  57 101
i 3 453.495 0.285  45 78
i 5 453.641 0.051  88 68
i 5 453.641 0.066  93 81
i 5 453.786 0.063  88 72
i 2 453.786 0.066  57 101
i 5 453.786 0.076  93 78
i 3 453.786 0.292  57 71
i 1 453.786 0.351  50 76
i 2 454.077 0.064  57 101
i 3 454.077 0.306  45 78
i 5 454.369 0.059  88 69
i 5 454.369 0.062  93 78
i 1 454.369 0.352  50 76
i 2 454.369 0.363  57 113
i 5 454.514 0.068  88 68
i 5 454.514 0.076  93 75
i 3 454.66  0.347  45 72
i 5 454.806 0.052  88 69
i 5 454.806 0.059  93 81
i 2 454.806 0.07   57 90
i 5 454.951 0.066  88 71
i 5 454.951 0.075  93 77
i 1 454.951 0.352  50 78
i 5 455.243 0.057  88 70
i 5 455.243 0.064  93 81
i 2 455.243 0.072  57 90
i 3 455.243 0.339  45 74
i 5 455.534 0.057  88 72
i 5 455.534 0.061  93 81
i 2 455.534 0.078  57 101
i 1 455.534 0.347  50 78
i 5 455.679 0.063  88 71
i 5 455.679 0.069  93 75
i 2 455.825 0.08   57 101
i 3 455.825 0.325  45 74
i 5 455.971 0.045  88 69
i 5 455.971 0.058  93 81
i 5 456.116 0.064  88 73
i 2 456.116 0.072  57 101
i 5 456.116 0.074  93 85
i 1 456.116 0.375  50 81
i 2 456.408 0.068  57 101
i 3 456.408 0.326  45 74
i 5 456.699 0.05   89 68
i 5 456.699 0.053  96 75
i 1 456.699 0.345  50 74
i 2 456.699 0.377  57 113
i 5 456.844 0.064  89 68
i 5 456.844 0.072  96 75
i 3 456.99  0.329  45 76
i 5 457.136 0.052  96 90
i 5 457.136 0.058  89 73
i 2 457.136 0.074  57 81
i 5 457.281 0.068  89 70
i 5 457.281 0.07   96 81
i 1 457.281 0.362  50 81
i 2 457.427 0.08   57 101
i 5 457.573 0.063  96 87
i 5 457.573 0.067  89 73
i 3 457.573 0.32   45 78
i 5 457.864 0.063  89 72
i 5 457.864 0.068  96 85
i 2 457.864 0.076  57 101
i 1 457.864 0.342  50 85
i 5 458.009 0.061  89 69
i 5 458.009 0.069  96 83
i 2 458.155 0.073  57 101
i 3 458.155 0.312  45 78
i 5 458.301 0.053  89 71
i 5 458.301 0.053  96 85
i 5 458.446 0.063  89 77
i 5 458.446 0.066  96 83
i 2 458.446 0.075  57 101
i 1 458.446 0.174  50 101
i 3 458.446 0.312  57 70
i 3 458.738 0.036  45 81
i 2 458.738 0.084  57 113
i 1 458.738 0.144  50 85
i 1 459.029 0.02   50 101
i 5 459.029 0.066  88 67
i 5 459.029 0.066  93 75
i 1 459.029 0.255  50 81
i 2 459.029 0.419  57 78
i 5 459.175 0.076  88 68
i 5 459.175 0.089  93 76
i 5 459.32  0.124  81 69
i 3 459.32  0.277  45 72
i 5 459.466 0.066  88 67
i 5 459.466 0.067  93 79
i 2 459.466 0.087  57 85
i 5 459.611 0.078  88 69
i 5 459.611 0.085  93 77
i 1 459.611 0.34   50 70
i 2 459.903 0.061  57 101
i 5 459.903 0.064  88 67
i 5 459.903 0.073  93 75
i 5 459.903 0.133  81 70
i 3 459.903 0.329  45 69
i 5 460.194 0.066  88 69
i 5 460.194 0.069  93 81
i 2 460.194 0.244  57 126
i 1 460.194 0.35   50 74
i 5 460.34  0.068  88 66
i 5 460.34  0.079  93 75
i 5 460.485 0.123  81 69
i 3 460.485 0.352  45 68
i 5 460.631 0.058  88 69
i 5 460.631 0.061  93 81
i 2 460.631 0.083  57 81
i 5 460.776 0.062  88 69
i 5 460.776 0.076  93 76
i 1 460.776 0.322  50 74
i 2 461.068 0.058  57 113
i 5 461.068 0.108  81 67
i 3 461.068 0.353  45 72
i 5 461.359 0.058  88 66
i 5 461.359 0.068  93 74
i 2 461.359 0.28   57 113
i 1 461.359 0.351  50 72
i 5 461.505 0.062  88 71
i 5 461.505 0.074  93 77
i 5 461.65  0.136  81 70
i 3 461.65  0.317  45 70
i 5 461.796 0.058  88 72
i 5 461.796 0.058  93 85
i 2 461.796 0.085  57 90
i 5 461.942 0.067  88 68
i 5 461.942 0.073  93 79
i 1 461.942 0.336  50 74
i 5 462.233 0.061  88 73
i 5 462.233 0.066  93 83
i 2 462.233 0.08   57 126
i 5 462.233 0.123  81 70
i 3 462.233 0.312  45 74
i 5 462.524 0.05   88 70
i 5 462.524 0.063  93 85
i 2 462.524 0.069  57 113
i 1 462.524 0.37   50 72
i 5 462.67  0.058  88 69
i 5 462.67  0.072  93 77
i 2 462.815 0.073  57 113
i 5 462.815 0.133  81 69
i 3 462.815 0.285  45 78
i 5 462.961 0.051  88 68
i 5 462.961 0.066  93 81
i 5 463.107 0.063  88 72
i 2 463.107 0.072  57 101
i 5 463.107 0.076  93 78
i 3 463.107 0.292  57 71
i 1 463.107 0.351  50 76
i 2 463.398 0.068  57 113
i 5 463.398 0.133  81 69
i 3 463.398 0.306  45 78
i 5 463.689 0.059  88 69
i 5 463.689 0.062  93 78
i 2 463.689 0.306  57 113
i 1 463.689 0.352  50 76
i 5 463.835 0.068  88 68
i 5 463.835 0.076  93 75
i 5 463.98  0.15   81 68
i 3 463.98  0.347  45 72
i 5 464.126 0.052  88 69
i 5 464.126 0.059  93 81
i 2 464.126 0.08   57 101
i 5 464.272 0.066  88 71
i 5 464.272 0.075  93 77
i 1 464.272 0.352  50 78
i 5 464.563 0.057  88 70
i 5 464.563 0.064  93 81
i 2 464.563 0.078  57 113
i 5 464.563 0.131  81 68
i 3 464.563 0.339  45 74
i 5 464.854 0.057  88 72
i 5 464.854 0.061  93 81
i 2 464.854 0.079  57 113
i 1 464.854 0.347  50 78
i 5 465     0.063  88 71
i 5 465     0.069  93 75
i 2 465.145 0.072  57 113
i 5 465.145 0.136  81 68
i 3 465.145 0.325  45 74
i 5 465.291 0.045  88 69
i 5 465.291 0.058  93 81
i 5 465.437 0.064  88 73
i 5 465.437 0.074  93 85
i 2 465.437 0.078  57 113
i 1 465.437 0.375  50 81
i 2 465.728 0.059  57 113
i 5 465.728 0.137  81 67
i 3 465.728 0.326  45 74
i 5 466.019 0.05   89 68
i 5 466.019 0.053  96 75
i 2 466.019 0.3    57 126
i 1 466.019 0.345  50 74
i 5 466.165 0.064  89 68
i 5 466.165 0.072  96 75
i 5 466.31  0.131  81 68
i 3 466.31  0.329  45 76
i 5 466.456 0.052  96 90
i 5 466.456 0.058  89 73
i 2 466.456 0.083  57 113
i 5 466.602 0.068  89 70
i 5 466.602 0.07   96 81
i 1 466.602 0.362  50 81
i 5 466.893 0.063  96 87
i 5 466.893 0.067  89 73
i 2 466.893 0.07   57 113
i 5 466.893 0.137  81 67
i 3 466.893 0.32   45 78
i 5 467.184 0.063  89 72
i 5 467.184 0.068  96 85
i 2 467.184 0.075  57 113
i 1 467.184 0.342  50 85
i 5 467.33  0.061  89 69
i 5 467.33  0.069  96 83
i 2 467.476 0.078  57 101
i 5 467.476 0.153  81 68
i 3 467.476 0.312  45 78
i 5 467.621 0.053  89 71
i 5 467.621 0.053  96 85
i 5 467.767 0.063  89 77
i 5 467.767 0.066  96 83
i 2 467.767 0.073  57 113
i 1 467.767 0.174  50 101
i 3 467.767 0.312  57 70
i 3 468.058 0.036  45 81
i 2 468.058 0.072  57 113
i 5 468.058 0.112  81 68
i 1 468.058 0.144  50 85
i 1 468.349 0.02   50 101
i 5 468.349 0.066  88 67
i 5 468.349 0.066  93 75
i 1 468.349 0.255  50 81
i 2 468.349 0.375  57 113
i 5 468.495 0.076  88 68
i 5 468.495 0.089  93 76
i 5 468.641 0.124  81 69
i 3 468.641 0.277  45 72
i 5 468.786 0.066  88 67
i 5 468.786 0.067  93 79
i 2 468.786 0.074  57 101
i 5 468.932 0.078  88 69
i 5 468.932 0.085  93 77
i 1 468.932 0.34   50 70
i 5 469.223 0.064  88 67
i 2 469.223 0.069  57 101
i 5 469.223 0.073  93 75
i 5 469.223 0.133  81 70
i 3 469.223 0.329  45 69
i 5 469.514 0.066  88 69
i 2 469.514 0.068  57 101
i 5 469.514 0.069  93 81
i 1 469.514 0.35   50 74
i 5 469.66  0.068  88 66
i 5 469.66  0.079  93 75
i 2 469.806 0.067  57 113
i 5 469.806 0.123  81 69
i 3 469.806 0.352  45 68
i 5 469.951 0.058  88 69
i 5 469.951 0.061  93 81
i 5 470.097 0.062  88 69
i 2 470.097 0.073  57 113
i 5 470.097 0.076  93 76
i 1 470.097 0.322  50 74
i 2 470.388 0.066  57 101
i 5 470.388 0.108  81 67
i 3 470.388 0.353  45 72
i 5 470.679 0.058  88 66
i 5 470.679 0.068  93 74
i 1 470.679 0.351  50 72
i 2 470.679 0.353  57 113
i 5 470.825 0.062  88 71
i 5 470.825 0.074  93 77
i 5 470.971 0.136  81 70
i 3 470.971 0.317  45 70
i 5 471.116 0.058  88 72
i 5 471.116 0.058  93 85
i 2 471.116 0.079  57 81
i 5 471.262 0.067  88 68
i 5 471.262 0.073  93 79
i 1 471.262 0.336  50 74
i 5 471.553 0.061  88 73
i 5 471.553 0.066  93 83
i 2 471.553 0.069  57 101
i 5 471.553 0.123  81 70
i 3 471.553 0.312  45 74
i 5 471.844 0.05   88 70
i 5 471.844 0.063  93 85
i 2 471.844 0.068  57 101
i 1 471.844 0.37   50 72
i 5 471.99  0.058  88 69
i 5 471.99  0.072  93 77
i 2 472.136 0.058  57 90
i 5 472.136 0.133  81 69
i 3 472.136 0.285  45 78
i 5 472.281 0.051  88 68
i 5 472.281 0.066  93 81
i 5 472.427 0.063  88 72
i 2 472.427 0.067  57 113
i 5 472.427 0.076  93 78
i 3 472.427 0.292  57 71
i 1 472.427 0.351  50 76
i 2 472.718 0.057  57 101
i 5 472.718 0.133  81 69
i 3 472.718 0.306  45 78
i 5 473.009 0.059  88 69
i 5 473.009 0.062  93 78
i 1 473.009 0.352  50 76
i 2 473.009 0.353  57 101
i 5 473.155 0.068  88 68
i 5 473.155 0.076  93 75
i 5 473.301 0.15   81 68
i 3 473.301 0.347  45 72
i 5 473.446 0.052  88 69
i 5 473.446 0.059  93 81
i 2 473.446 0.069  57 85
i 5 473.592 0.066  88 71
i 5 473.592 0.075  93 77
i 1 473.592 0.352  50 78
i 5 473.883 0.057  88 70
i 5 473.883 0.064  93 81
i 2 473.883 0.067  57 90
i 5 473.883 0.131  81 68
i 3 473.883 0.339  45 74
i 5 474.175 0.057  88 72
i 5 474.175 0.061  93 81
i 2 474.175 0.07   57 113
i 1 474.175 0.347  50 78
i 5 474.32  0.063  88 71
i 5 474.32  0.069  93 75
i 2 474.466 0.058  57 90
i 5 474.466 0.136  81 68
i 3 474.466 0.325  45 74
i 5 474.611 0.045  88 69
i 5 474.611 0.058  93 81
i 5 474.757 0.064  88 73
i 2 474.757 0.068  57 101
i 5 474.757 0.074  93 85
i 1 474.757 0.375  50 81
i 2 475.048 0.058  57 101
i 5 475.048 0.137  81 67
i 3 475.048 0.326  45 74
i 5 475.34  0.05   89 68
i 5 475.34  0.053  96 75
i 2 475.34  0.331  57 113
i 1 475.34  0.345  50 74
i 5 475.485 0.064  89 68
i 5 475.485 0.072  96 75
i 5 475.631 0.131  81 68
i 3 475.631 0.329  45 76
i 5 475.776 0.052  96 90
i 5 475.776 0.058  89 73
i 2 475.776 0.07   57 90
i 5 475.922 0.068  89 70
i 5 475.922 0.07   96 81
i 1 475.922 0.362  50 81
i 5 476.213 0.063  96 87
i 5 476.213 0.067  89 73
i 2 476.213 0.068  57 101
i 5 476.213 0.137  81 67
i 3 476.213 0.32   45 78
i 5 476.505 0.063  89 72
i 2 476.505 0.067  57 113
i 5 476.505 0.068  96 85
i 1 476.505 0.342  50 85
i 5 476.65  0.061  89 69
i 5 476.65  0.069  96 83
i 2 476.796 0.062  57 101
i 5 476.796 0.153  81 68
i 3 476.796 0.312  45 78
i 5 476.942 0.053  89 71
i 5 476.942 0.053  96 85
i 5 477.087 0.063  89 77
i 5 477.087 0.066  96 83
i 2 477.087 0.073  57 101
i 1 477.087 0.174  50 101
i 3 477.087 0.312  57 70
i 3 477.378 0.036  45 81
i 2 477.378 0.066  57 101
i 5 477.378 0.112  81 68
i 1 477.378 0.144  50 85
i 1 477.67  0.02   50 101
i 5 477.67  0.066  88 67
i 5 477.67  0.066  93 75
i 1 477.67  0.255  50 81
i 2 477.67  0.351  57 101
i 5 477.815 0.076  88 68
i 5 477.815 0.089  93 76
i 5 477.961 0.124  81 69
i 3 477.961 0.277  45 72
i 5 478.107 0.066  88 67
i 5 478.107 0.067  93 79
i 2 478.107 0.078  57 85
i 5 478.252 0.078  88 69
i 5 478.252 0.085  93 77
i 1 478.252 0.34   50 70
i 5 478.543 0.064  88 67
i 5 478.543 0.073  93 75
i 2 478.543 0.076  57 101
i 5 478.543 0.133  81 70
i 3 478.543 0.329  45 69
i 5 478.835 0.066  88 69
i 5 478.835 0.069  93 81
i 2 478.835 0.074  57 113
i 1 478.835 0.35   50 74
i 5 478.98  0.068  88 66
i 5 478.98  0.079  93 75
i 2 479.126 0.072  57 101
i 5 479.126 0.123  81 69
i 3 479.126 0.352  45 68
i 5 479.272 0.058  88 69
i 5 479.272 0.061  93 81
i 5 479.417 0.062  88 69
i 5 479.417 0.076  93 76
i 2 479.417 0.079  57 90
i 1 479.417 0.322  50 74
i 2 479.709 0.076  57 85
i 5 479.709 0.108  81 67
i 3 479.709 0.353  45 72
i 5 480     0.058  88 66
i 5 480     0.068  93 74
i 2 480     0.313  57 101
i 1 480     0.351  50 72
i 5 480.145 0.062  88 71
i 5 480.145 0.074  93 77
i 5 480.291 0.136  81 70
i 3 480.291 0.317  45 70
i 5 480.437 0.058  88 72
i 5 480.437 0.058  93 85
i 2 480.437 0.101  57 85
i 5 480.582 0.067  88 68
i 5 480.582 0.073  93 79
i 1 480.582 0.336  50 74
i 5 480.874 0.061  88 73
i 5 480.874 0.066  93 83
i 2 480.874 0.095  57 90
i 5 480.874 0.123  81 70
i 3 480.874 0.312  45 74
i 5 481.165 0.05   88 70
i 5 481.165 0.063  93 85
i 2 481.165 0.095  57 90
i 1 481.165 0.37   50 72
i 5 481.31  0.058  88 69
i 5 481.31  0.072  93 77
i 2 481.456 0.075  57 78
i 5 481.456 0.133  81 69
i 3 481.456 0.285  45 78
i 5 481.602 0.051  88 68
i 5 481.602 0.066  93 81
i 5 481.747 0.063  88 72
i 5 481.747 0.076  93 78
i 2 481.747 0.095  57 90
i 3 481.747 0.292  57 71
i 1 481.747 0.351  50 76
i 2 482.039 0.08   57 81
i 5 482.039 0.133  81 69
i 3 482.039 0.306  45 78
i 5 482.33  0.059  88 69
i 5 482.33  0.062  93 78
i 1 482.33  0.352  50 76
i 2 482.33  0.381  57 90
i 5 482.476 0.068  88 68
i 5 482.476 0.076  93 75
i 5 482.621 0.15   81 68
i 3 482.621 0.347  45 72
i 5 482.767 0.052  88 69
i 5 482.767 0.059  93 81
i 2 482.767 0.079  57 78
i 5 482.912 0.066  88 71
i 5 482.912 0.075  93 77
i 1 482.912 0.352  50 78
i 5 483.204 0.057  88 70
i 5 483.204 0.064  93 81
i 2 483.204 0.073  57 90
i 5 483.204 0.131  81 68
i 3 483.204 0.339  45 74
i 5 483.495 0.057  88 72
i 5 483.495 0.061  93 81
i 2 483.495 0.08   57 90
i 1 483.495 0.347  50 78
i 5 483.641 0.063  88 71
i 5 483.641 0.069  93 75
i 2 483.786 0.074  57 90
i 5 483.786 0.136  81 68
i 3 483.786 0.325  45 74
i 5 483.932 0.045  88 69
i 5 483.932 0.058  93 81
i 5 484.077 0.064  88 73
i 5 484.077 0.074  93 85
i 2 484.077 0.087  57 101
i 1 484.077 0.375  50 81
i 2 484.369 0.074  57 90
i 5 484.369 0.137  81 67
i 3 484.369 0.326  45 74
i 5 484.66  0.05   89 68
i 5 484.66  0.053  96 75
i 1 484.66  0.345  50 74
i 2 484.66  0.382  57 113
i 5 484.806 0.064  89 68
i 5 484.806 0.072  96 75
i 5 484.951 0.131  81 68
i 3 484.951 0.329  45 76
i 5 485.097 0.052  96 90
i 5 485.097 0.058  89 73
i 2 485.097 0.08   57 76
i 5 485.242 0.068  89 70
i 5 485.242 0.07   96 81
i 1 485.242 0.362  50 81
i 5 485.534 0.063  96 87
i 5 485.534 0.067  89 73
i 2 485.534 0.073  57 101
i 5 485.534 0.137  81 67
i 3 485.534 0.32   45 78
i 5 485.825 0.063  89 72
i 5 485.825 0.068  96 85
i 2 485.825 0.079  57 101
i 1 485.825 0.342  50 85
i 5 485.971 0.061  89 69
i 5 485.971 0.069  96 83
i 2 486.116 0.079  57 90
i 5 486.116 0.153  81 68
i 3 486.116 0.312  45 78
i 5 486.262 0.053  89 71
i 5 486.262 0.053  96 85
i 5 486.408 0.063  89 77
i 5 486.408 0.066  96 83
i 2 486.408 0.079  57 101
i 1 486.408 0.174  50 101
i 3 486.408 0.312  57 70
i 3 486.699 0.036  45 81
i 2 486.699 0.084  57 101
i 5 486.699 0.112  81 68
i 1 486.699 0.144  50 85
i 1 486.99  0.02   50 101
i 5 486.99  0.066  88 67
i 5 486.99  0.066  93 75
i 1 486.99  0.255  50 81
i 2 486.99  0.335  57 113
i 5 487.136 0.076  88 68
i 5 487.136 0.089  93 76
i 5 487.281 0.124  81 69
i 3 487.281 0.277  45 72
i 5 487.427 0.066  88 67
i 5 487.427 0.067  93 79
i 2 487.427 0.085  57 81
i 5 487.573 0.078  88 69
i 5 487.573 0.085  93 77
i 1 487.573 0.34   50 70
i 5 487.864 0.064  88 67
i 2 487.864 0.073  57 85
i 5 487.864 0.073  93 75
i 5 487.864 0.133  81 70
i 3 487.864 0.329  45 69
i 5 488.155 0.066  88 69
i 5 488.155 0.069  93 81
i 2 488.155 0.078  57 101
i 1 488.155 0.35   50 74
i 5 488.301 0.068  88 66
i 5 488.301 0.079  93 75
i 2 488.446 0.073  57 101
i 5 488.446 0.123  81 69
i 3 488.446 0.352  45 68
i 5 488.592 0.058  88 69
i 5 488.592 0.061  93 81
i 5 488.738 0.062  88 69
i 5 488.738 0.076  93 76
i 2 488.738 0.086  57 113
i 1 488.738 0.322  50 74
i 2 489.029 0.074  57 101
i 5 489.029 0.108  81 67
i 3 489.029 0.353  45 72
i 5 489.32  0.058  88 66
i 5 489.32  0.068  93 74
i 1 489.32  0.351  50 72
i 2 489.32  0.377  57 101
i 5 489.466 0.062  88 71
i 5 489.466 0.074  93 77
i 5 489.611 0.136  81 70
i 3 489.611 0.317  45 70
i 5 489.757 0.058  88 72
i 5 489.757 0.058  93 85
i 2 489.757 0.08   57 85
i 5 489.903 0.067  88 68
i 5 489.903 0.073  93 79
i 1 489.903 0.336  50 74
i 5 490.194 0.061  88 73
i 5 490.194 0.066  93 83
i 2 490.194 0.076  57 90
i 5 490.194 0.123  81 70
i 3 490.194 0.312  45 74
i 5 490.485 0.05   88 70
i 5 490.485 0.063  93 85
i 2 490.485 0.074  57 101
i 1 490.485 0.37   50 72
i 5 490.631 0.058  88 69
i 5 490.631 0.072  93 77
i 2 490.776 0.068  57 101
i 5 490.776 0.133  81 69
i 3 490.776 0.285  45 78
i 5 490.922 0.051  88 68
i 5 490.922 0.066  93 81
i 5 491.068 0.063  88 72
i 2 491.068 0.066  57 101
i 5 491.068 0.076  93 78
i 3 491.068 0.292  57 71
i 1 491.068 0.351  50 76
i 2 491.359 0.064  57 101
i 5 491.359 0.133  81 69
i 3 491.359 0.306  45 78
i 5 491.65  0.059  88 69
i 5 491.65  0.062  93 78
i 1 491.65  0.352  50 76
i 2 491.65  0.363  57 113
i 5 491.796 0.068  88 68
i 5 491.796 0.076  93 75
i 5 491.942 0.15   81 68
i 3 491.942 0.347  45 72
i 5 492.087 0.052  88 69
i 5 492.087 0.059  93 81
i 2 492.087 0.07   57 90
i 5 492.233 0.066  88 71
i 5 492.233 0.075  93 77
i 1 492.233 0.352  50 78
i 5 492.524 0.057  88 70
i 5 492.524 0.064  93 81
i 2 492.524 0.072  57 90
i 5 492.524 0.131  81 68
i 3 492.524 0.339  45 74
i 5 492.815 0.057  88 72
i 5 492.815 0.061  93 81
i 2 492.815 0.078  57 101
i 1 492.815 0.347  50 78
i 5 492.961 0.063  88 71
i 5 492.961 0.069  93 75
i 2 493.107 0.08   57 101
i 5 493.107 0.136  81 68
i 3 493.107 0.325  45 74
i 5 493.252 0.045  88 69
i 5 493.252 0.058  93 81
i 5 493.398 0.064  88 73
i 2 493.398 0.072  57 101
i 5 493.398 0.074  93 85
i 1 493.398 0.375  50 81
i 2 493.689 0.068  57 101
i 5 493.689 0.137  81 67
i 3 493.689 0.326  45 74
i 5 493.98  0.05   89 68
i 5 493.98  0.053  96 75
i 1 493.98  0.345  50 74
i 2 493.98  0.377  57 113
i 5 494.126 0.064  89 68
i 5 494.126 0.072  96 75
i 5 494.272 0.131  81 68
i 3 494.272 0.329  45 76
i 5 494.417 0.052  96 90
i 5 494.417 0.058  89 73
i 2 494.417 0.074  57 81
i 5 494.563 0.068  89 70
i 5 494.563 0.07   96 81
i 1 494.563 0.362  50 81
i 2 494.709 0.08   57 101
i 5 494.854 0.063  96 87
i 5 494.854 0.067  89 73
i 5 494.854 0.137  81 67
i 3 494.854 0.32   45 78
i 5 495.145 0.063  89 72
i 5 495.145 0.068  96 85
i 2 495.145 0.076  57 101
i 1 495.145 0.342  50 85
i 5 495.291 0.061  89 69
i 5 495.291 0.069  96 83
i 2 495.437 0.073  57 101
i 5 495.437 0.153  81 68
i 3 495.437 0.312  45 78
i 5 495.582 0.053  89 71
i 5 495.582 0.053  96 85
i 5 495.728 0.063  89 77
i 5 495.728 0.066  96 83
i 2 495.728 0.075  57 101
i 1 495.728 0.174  50 101
i 3 495.728 0.312  57 70
i 3 496.019 0.036  45 81
i 2 496.019 0.084  57 113
i 5 496.019 0.112  81 68
i 1 496.019 0.144  50 85
i 1 496.31  0.02   50 101
i 1 496.31  0.255  50 81
i 2 496.31  0.419  57 78
i 2 496.747 0.087  57 85
i 1 496.893 0.34   50 70
i 2 497.184 0.061  57 101
i 2 497.475 0.244  57 126
i 1 497.475 0.35   50 74
i 2 497.912 0.083  57 81
i 1 498.058 0.322  50 74
i 2 498.349 0.058  57 113
i 2 498.641 0.28   57 113
i 1 498.641 0.351  50 72
i 2 499.077 0.085  57 90
i 1 499.223 0.336  50 74
i 2 499.514 0.08   57 126
i 2 499.806 0.069  57 113
i 1 499.806 0.37   50 72
i 2 500.097 0.073  57 113
i 2 500.388 0.072  57 101
i 1 500.388 0.351  50 76
i 2 500.679 0.068  57 113
i 2 500.971 0.306  57 113
i 1 500.971 0.352  50 76
i 2 501.408 0.08   57 101
i 1 501.553 0.352  50 78
i 2 501.844 0.078  57 113
i 2 502.136 0.079  57 113
i 1 502.136 0.347  50 78
i 2 502.427 0.072  57 113
i 2 502.718 0.078  57 113
i 1 502.718 0.375  50 81
i 2 503.009 0.059  57 113
i 2 503.301 0.3    57 126
i 1 503.301 0.345  50 74
i 2 503.738 0.083  57 113
i 1 503.883 0.362  50 81
i 2 504.175 0.07   57 113
i 2 504.466 0.075  57 113
i 1 504.466 0.342  50 85
i 2 504.757 0.078  57 101
i 2 505.048 0.073  57 113
i 1 505.048 0.174  50 101
i 2 505.34  0.072  57 113
i 2 505.631 0.02   57 113
i 2 505.631 0.375  57 78
i 2 506.068 0.087  57 85
i 2 506.505 0.061  57 101
i 2 506.796 0.244  57 126
i 2 507.233 0.083  57 81
i 2 507.67  0.058  57 113
i 2 507.961 0.28   57 113
i 2 508.398 0.085  57 90
i 2 508.835 0.08   57 126
i 2 509.126 0.069  57 113
i 2 509.417 0.073  57 113
i 2 509.709 0.072  57 101
i 2 510     0.068  57 113
i 2 510.291 0.306  57 113
i 2 510.728 0.08   57 101
i 2 511.165 0.078  57 113
i 2 511.456 0.079  57 113
i 2 511.747 0.072  57 113
i 2 512.039 0.078  57 113
i 2 512.33  0.059  57 113
i 2 512.621 0.3    57 126
i 2 513.058 0.083  57 113
i 2 513.495 0.07   57 113
i 2 513.786 0.075  57 113
i 2 514.077 0.078  57 101
i 2 514.369 0.073  57 113
i 2 514.66  0.072  57 113
i 2 514.951 0.375  57 113
i 2 515.388 0.074  57 101
i 2 515.825 0.069  57 101
i 2 516.116 0.068  57 101
i 2 516.408 0.067  57 113
i 2 516.699 0.073  57 113
i 2 516.99  0.066  57 101
i 2 517.281 0.353  57 113
i 2 517.718 0.079  57 81
i 2 518.155 0.069  57 101
i 2 518.446 0.068  57 101
i 2 518.738 0.058  57 90
i 2 519.029 0.067  57 113
i 2 519.32  0.057  57 101
i 2 519.611 0.353  57 101
i 2 520.048 0.069  57 85
i 2 520.485 0.067  57 90
i 2 520.776 0.07   57 113
i 2 521.068 0.058  57 90
i 2 521.359 0.068  57 101
i 2 521.65  0.058  57 101
i 2 521.942 0.331  57 113
i 2 522.378 0.07   57 90
i 2 522.815 0.068  57 101
</CsScore>
</CsoundSynthesizer>
