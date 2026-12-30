<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-spare-luxury.csd: Spare Luxury One
; Robin Whittle. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; SL_ONE.ORC   Spare Luxury One
; Together with SL_ONE.SCO, this produces a 7 minute 40 sec contemplative
; binarual stereo sound massage. It sounds fine over speakers or headphones.
; For a text only description of the binaural model used in this piece,
; see the doco which is at the end of the SL_ONE.SCO file.
; Unfortunately Csound spits the dummy if I include doco of that length in
; the .ORC file.
; The code is reasonably self explanatory when this overview is understood.
; Based on Spare Luxury 19    20 April 1995
; On the IBM, I use the following command line to execute these files.
; cs -W -R -d -m7 -oSL_ONE.wav -H e:\cs\SL_ONE.orc e:\cs\SL_ONE.sco
; It should display a line for each second of sound it produces.
; Each second could take 90 seconds or so on a 486DX33.  This takes around
; 11 hours to complete, generating an 83 Megabyte 44.1 KHz stereo
; SL_ONE.WAV file.
; If I want to stop it, I hold Ctrl and press Pause (Break).  The next time it
; puts out a one second report line, it terminates.
; Then I use the Windows 3.1 Media player (In the Accessories group) to
; play it.  Alternatively I use the DOS play program which came with the
; 16 bit stereo sound card. Under DOS or Windows, sound card volume controls
; are a pain, so I took direct feeds from the 16 Bit DAC chip (via capacitors)
; and now I don't need to worry about setting the pesky analog mixer or about
; the noise and distortion it generates.
; Initialisation of orchestra
; Tests show that with a single instrument of
; 1, 50, 90 95 and 100, a 486DX33 (running
; CS.EXE 386 635,390 bytes 13-11-94)
; takes 11.0 seconds to make a second of
; audio in the A cycles, and 60.3 seconds
; for the K cycles if ksmps = 1.
; This is a 5.5:1 K to A CPU load ratio.
; ksmps = 7 seems to be a good compromise
; this keeps the K rate high for fine spacing
; and doppler without grain or whilstles.
; The CPU time is 1 + (5.5/7) compared to a
; very low CPU rate.
; Use low sample rate first to determine
; output scaling requirements.

; Initalise global variables:

gidelmax  init      0.3         ; Maximum delay time for all delays.

gal       init      0           ; Left and right head mix accumulators.
gar       init      0           ;

gkhx      init      0           ; X location of head
gkhy      init      0           ; Y location of head
gkha      init      0           ; Angle of rotation of head 0 - 2pi ACW.

gkhxl     init      0           ; X position of left ear
gkhyl     init      0           ; Y position of left ear
gkhxr     init      0           ; X position of right ear
gkhyr     init      0           ; Y position of right ear
gkhxf     init      0           ; X position of front reference point.
gkhyf     init      0           ; Y position of front reference point.
gkhxb     init      0           ; X position of rear reference point.
gkhyb     init      0           ; Y position of rear reference point.

; Initialise 16 global audio mixing global
; variables - gvars.
; Outputs of Major 7th chords
ga0       init      0
ga1       init      0
ga2       init      0
ga3       init      0
; Outputs of flangers
ga4       init      0
ga5       init      0
ga6       init      0
ga7       init      0

ga8       init      0
ga9       init      0
ga10      init      0
ga11      init      0
ga12      init      0
ga13      init      0
ga14      init      0
ga15      init      0

; Details of tables provided by score.
; All waveform tables are -1 to +1
; Table  1 = 2048 sine
; Table  2 = 16 step "Casio" waveform A Broad spectrum
; Table  3 = 16 step "Casio" waveform B Sine like
; Table  4 = 16 step "Casio" waveform C Narrow pulse
; Table 50 = 1024 step linear for rise of envlpx EG

; Instrument 1  Can't get linenr to hold on - tried 0.00001, .01 and .1.
; Now trying envlpx
; An interpolated table waveform instrument.
; Output to one of four gvars ga0 - ga4.
; Parm     3   Duration
; 4   Frequency cps
; 5   Volume
; 6   Table number
; 7   Output channel 0 to 7
; 8   Rise time - linear
; 9   Decay time after note off
; 10   Tremelo period seconds = 1/frequency
; 11   Tremelo depth eg. 0.2 gives .8 to 1.2 volume
          instr     1           ;
a1        oscili    p5, p4, p6  ; Basic oscillator.
; EG with exponential decay.

kenv      envlpx    1, p8, p3, p9, 50, 1, 0.006

klfo      oscil     p11, 1/p10, 1 ; Tremolo depth and frequency, sine table.
; Now to decide where the output will go to.
          if p7 == 0 goto out0  ;
          if p7 == 1 goto out1  ;
          if p7 == 2 goto out2  ;
          if p7 == 3 goto out3  ;
          if p7 == 4 goto out4  ;
          if p7 == 5 goto out5  ;
          if p7 == 6 goto out6  ;
          if p7 == 7 goto out7  ;

out0:
ga0       =         ga0 + (a1 * (kenv * (1 + klfo) ) )
          goto done

out1:
ga1       =         ga1 + (a1 * (kenv * (1 + klfo) ) )
          goto done

out2:
ga2       =         ga2 + (a1 * (kenv * (1 + klfo) ) )
          goto done

out3:
ga3       =         ga3 + (a1 * (kenv * (1 + klfo) ) )
          goto done

out4:
ga4       =         ga4 + (a1 * (kenv * (1 + klfo) ) )
          goto done

out5:
ga5       =         ga5 + (a1 * (kenv * (1 + klfo) ) )
          goto done

out6:
ga6       =         ga6 + (a1 * (kenv * (1 + klfo) ) )
          goto done

out7:
ga7       =         ga7 + (a1 * (kenv * (1 + klfo) ) )

done:
k1        =         0           ; Dummy - compiler crashes if the label has no
; code to keep it company.

          endin

; Instrument 50 Flanger for inputs ga0-3 output = ga4-7
; Modified to get rid of minimum delay stuff.
; Parm     4   Delay time Max = 0.1 sec
; 5   Mix level 1 = purely delayed
; 6   Feedback ratio > 1 = feedback
; 7   Period of sine LFO cps
; 8   Deviation from delay time eg. 0.2 => 0.8 to 1.2
; 9   Input channel ga0 to ga3
; 10   Output channel ga4 to ga7

          instr     50

adum      delayr    0.1         ; Maximum delay - don't use output.

; Make an LFO table 1 = sine
; With the range of the parameter 8.
klfo      oscili    p8, 1/p7, 1

; Get input sound.
          if p9 == 3 goto in3   ;
          if p9 == 2 goto in2   ;
          if p9 == 1 goto in1   ;

in0:
a1        =         ga0
          goto done1

in1:
a1        =         ga1
          goto done1

in2:
a1        =         ga2
          goto done1

in3:
a1        =         ga3

; Get variable delay sound

done1:
a2        deltapi   p4 * (1 + klfo)

; Mix output into specified ga4 to ga7.
          if p10 == 7 goto out7 ;
          if p10 == 6 goto out6 ;
          if p10 == 5 goto out5 ;

out4:
ga4       =         ga4 + (a1 * (1 - p5) ) + (a2 * p5)
          goto done2

out5:
ga5       =         ga5 + (a1 * (1 - p5) ) + (a2 * p5)
          goto done2

out6:
ga6       =         ga6 + (a1 * (1 - p5) ) + (a2 * p5)
          goto done2

out7:
ga7       =         ga7 + (a1 * (1 - p5) ) + (a2 * p5)

; Get input from specifed source ga0 to ga3

done2:
; Write the input signal plus feedback
; value into the delay line.
          delayw    a1 + (a2 * p6)
; End of delay section
          endin

; Instrument 90  Provide X, Y and R for head.
; Also calculate global variables for position of ears and
; reference points.
; parm    3    Duration
; 4    Initial X
; 5    Initial Y
; 6    Initial R 0 to 1 anticlockwise
; 7    Final     X
; 8    Final     Y
; 9    Final     R
; Since this sets global variables, it can be
; used for one period of time to move the head
; to a particular location, and then the values
; will remain until another instance changes
; them.
          instr     90
; Create a 0 to 1 ramp for the duration of the
; instrument's time.
kpath     phasor    1/p3
; Use this to interpolate between starting
; and ending values for X, Y and R.
; kprem = remainder of what is left of path
; towards 1.
kprem     =         1-kpath

gkhx      =         p4 * kprem + p7 * kpath
gkhy      =         p5 * kprem + p8 * kpath
gkhr      =         (p6 * kprem + p9 * kpath) * 6.28318

; Now calculate the X and Y positions of the
; ears and the front and back reference points.
; First calculate the X deviation of the right
; ear from the centre of the head. The
; left deviation will be minus this.
; When the head is pointing straight, this
; will be 0.25.
; We need both sin and cos of the head angle
; twice, but it takes the FPU a long time to
; calculate it, so just do them once and
; assign them to a variable.
kksin     =         sin(gkha)
kkcos     =         cos(gkha)

kdevxr    =         kkcos * 0.25
; Calculate the X location of the left and
; right ears.
gkhxl     =         gkhx - kdevxr
gkhxr     =         gkhx + kdevxr
; Now do likewise for Y.

; Right ear goes plus as angle goes ACW, this
; means that the Y deviation increases.
kdevyr    =         kksin * 0.25

gkhyl     =         gkhy - kdevyr
gkhyr     =         gkhy + kdevyr
; Now do similar for the F and B reference
; points which are 0.209 forward and back of
; central point between the ears.
; 40 degrees from ears. Tan 40 = 0.84
; 0.84 of 0.25 msec is 0.209
; This would result in a maximum delay difference
; between the ears and the F or B points of
; 0.325.

kdevxf    =         kksin * -0.209
; kdevxf goes negative (to the left) as the
; head is rotated ACW.
gkhxf     =         gkhx + kdevxf
gkhxb     =         gkhx - kdevxf
kdevyf    =         kkcos * 0.209

gkhyf     =         gkhy + kdevyf
gkhyb     =         gkhy - kdevyf

          endin

; Instrument 95 Binaural mix system - Robin Whittle 20 April 1995
; See also instrument 90 which locates the head.
; Binaural mix system, uses a gax variable for sound input.
; Does all other location and mix stuff itself.
; Super version with differing axes for extra time delay and
; volume & high frequency gain.
; In addition to the basic binaural time delays, there are
; three sets of directionality cues:
; 1/ The extra time sound takes to go around the head to the
; far ear.
; 2/ Reduced volume when sound is more than 50 degrees of axis
; from the forward pointing 40 degree from left/right axis
; which the ear is assumed to be pointing along.
; (This is not really required for binarual, or not to a
; great degree, it is mainly to enhance the placement when
; listened to on speakers.)
; 3/ Lowered high frequency response for far ear on the same
; axis.
; In the original version of the binaural model, I did these
; using the axis between the ears - there was no forward to
; backwards difference.  Now for each ear, the axis for volume
; and frequency response is 40 degrees forward, and the axis for
; extra time delay is 40 degrees backwards.
; This is because the outer ear points forwards, but is rear of
; the centre of the head.
; In each case the angle is more than would be true of a real
; head, but I am trying to accentuate the naturally weak
; forward to backward cues.
; This involves calculating distances to two extra points,
; tan 40 = 0.84 of an ear distance in front of and
; behind the centre of the head (between the ears).
; The ears are assumed to be 0.25 msec from the centre, so
; we need points 0.209 in front of and behind the centre.
; When the sound is on one of these axes, the maximum delay
; difference could be .3258 msec.
; The X,Y postitions of the two ears and the two reference
; points are already calculated and available as golbal
; variables.
; I don't claim that this approach is unique or optimal, or
; that it does not infringe any software patents.  If you
; have fun with it I would really appreciate a copy of your
; .SCO and .ORC files - to: or to
; .
; parm    3    Duration
; 4    Source - 4, 5, 6 or 7 for ga4 - ga7
; 5    not used
; 6    not used
; 7    not used
; 8    Initial X
; 9    Cyclic    X range
; 10   Cyclic    X time for cosine cycle ACW starting at East
; 11   Cyclic  X - where to start in cycle 0 - 1
; 12   Initial Y
; 13   Cyclic    Y range
; 14   Cyclic    Y time for sine cycle ACW starting at East
; 15   Cyclic  Y - where to start in cycle 0 - 1
; 16   Initial Z
; 17   Cyclic    Z range
; 18   Cyclic    Z time for sine cycle going up from centre point
; 19   Cyclic  Z - where to start in cycle 0 - 1
          instr     95          ;
; Get sound source.
; Select from input ga4 to ga7.
          if p4 == 7 goto in7   ;
          if p4 == 6 goto in6   ;
          if p4 == 5 goto in5   ;
in4:
as        =         ga4
          goto done1

in5:
as        =         ga5
          goto done1

in6:
as        =         ga6
          goto done1

in7:
as        =         ga7

; Code above here generates an audio source
; in local variable as.
; Now we need to generate local variables
; kx, ky and kz for the location of this
; sound source.
; Make an LFO table 1 = sine
; Adjust starting phases so that an input
; parameter of 0 will start both X and Y
; oscillators ready for an anticlockwise
; rotation starting at East (3 o'clock)

done1:
kx        oscili    p9, 1/p10, 1, (p11 + 0.25)
kx        =         kx + p8

ky        oscili    p13, 1/p14, 1, p15
ky        =         ky + p12

kz        oscili    p17, 1/p18, 1, p19
kz        =         kz + p16
; So now we have signal as, at locations
; kx, ky and kz.
; The head is at ghx and ghy, but we use the
; X and Y locations of the ears and the
; reference points which are global
; variables.
; The head's Z location is 0.
; It is pointing at a direction gha, 0 to 2pi,
; but we don't need that here since the
; instrument which placed the head also
; calculated the ear and reference point
; locations.
; X difference in postions between source and
; left ear.  Likewise for other ear and
; reference points, and for Y as well.
kdifxl    =         kx - gkhxl
kdifxr    =         kx - gkhxr

kdifxf    =         kx - gkhxf
kdifxb    =         kx - gkhxb

kdifyl    =         ky - gkhyl
kdifyr    =         ky - gkhyr

kdifyf    =         ky - gkhyf
kdifyb    =         ky - gkhyb
; Now we want to determine the delay times
; from the source to the left and right ears,
; and to the two reference points F and B.
; These are in milliseconds, which is the unit
; of measurement of X, Y and Z.
; The head is at Z = 0.
; Calculate delay times to left and right
; ears.
; We need the Z difference squared for the
; following Pythagoras stuff
kzsq      =         kz * kz

kdell     =         sqrt ( kdifxl * kdifxl + kdifyl * kdifyl + kzsq)
kdelr     =         sqrt ( kdifxr * kdifxr + kdifyr * kdifyr + kzsq)

; Now do likewise for the front point and the
; back.

kdelf     =         sqrt ( kdifxf * kdifxf + kdifyf * kdifyf + kzsq)
kdelb     =         sqrt ( kdifxb * kdifxb + kdifyb * kdifyb + kzsq)
; All these delays are positive values.
; Calculate the delay difference between
; the left ear and the "F" point, for
; the left's extra delay.
; Positive means left is behind the "F" point
; and therefore the sound is coming from
; behind the head = from the right, and must
; have an extra delay added for the left ear
; because of the path around the head.

kdeldiffl =         kdell - kdelf
; Likewise for right ear.
kdeldiffr =         kdelr - kdelf

; Calculate the delay difference between
; the left ear and the "B" point, for
; the left's high frequency gain lobe.
; Positive means left is behind the "B" point
; and therefore the sound is coming from
; behind the head, and must have its high
; frequencies attenuated.
kdeldifbl =         kdell - kdelb
; Likewise for right ear.
kdeldifbr =         kdelr - kdelb

; Establish a delay line with the maximum
; length.  Use a dummy variable to keep
; compiler happy.
adum      delayr    gidelmax    ;
; We write the stuff into it later, and
; get stuff out of it with deltapi.
; Get the delayed sounds.
; Delay time and X, Y, Z coordinates are in
; milliseconds = feet. Deltap is in seconds.
; Simple version:
; aleft    deltapi kdell/1000
; aright deltapi kdelr/1000
; However we want more subtlety.
; Add an additional delay to the furthest
; ear to simulate the longer path around the
; head.  At the most, this is the extra
; travel distance around a quarter of a circle
; compared to its radius  = 1 - pi/2 = .57.
; Since the radius is .25 msec, this is .14
; msec.
; However I will try for a .25 msec extra
; delay to give a stronger effect.
; This only becomes an issue for higher angles
; where the kdeldiffx is above about half
; its maximum.  We want to introduce the
; extra delay smoothly beyond this.
; However, we do not want a sudden increase at
; this point - square the difference beyond
; 0.15 and scale to a .25 max.
; This means that the extra delay starts when
; the source is about 63 degrees from the
; ear -> F axis on the far side of the head,
; and grows rapidly as the angle gets smaller.
; Make the CPU costly calculation of
; delay time happen at the control rate - not
; audio rate.
kdeldifftl =         kdeldiffl - 0.15
kdeldifftr =         kdeldiffr - 0.15
; With a 0.325 range in the difference in
; delay times between ear and F reference
; point, these values could go to +0.14 when
; the ear is behind the head from the sound
; source.
; With .325 range, try for a .25 msec
; extra delay
; .175 * .175 * 8 = .245 msec

; True: False

aleft     deltapi   (kdell + (kdeldifftl < 0 ? 0: (kdeldifftl * kdeldifftl * 8) ) )/ 1000
aright    deltapi   (kdelr + (kdeldifftr < 0 ? 0: (kdeldifftr * kdeldifftr * 8) ) )/ 1000

; Note - starting at a delay difference of
; 0.15 implies an angle of 63.5 degrees from
; the axis, but with little effect at first.
; Write the source into the delay line.
; See the Csound manual on how the deltapi
; lines must be sandwiched between the
; delayr and delayw lines.
          delayw    as
; Originally I assumed a 1/(distance squared)
; volume curve, where a 10 foot (10 msec)
; delay gives an equal volume in the ear
; to the source.
; The following code does this, and adds a
; minimum distance to each ear (for the
; purposes of calculating level only)
; of 0.1 feet.  This also avoids a divide by 0
; when the sound source is exactly at the ear.

; aleft    = aleft  * (100 / (kdell * kdell) + 0.01)
; aright   = aright * (100 / (kdelr * kdelr) + 0.01)

; However, I found that the 1/ distance squared
; is severe - like a sound source in
; empty space with no reverb or floor
; reflection.
; Try to power of 1.5 instead.

aleft     =         aleft  * (100 / (sqrt (kdell * kdell * kdell) ) + 0.01)
aright    =         aright * (100 / (sqrt (kdelr * kdelr * kdelr) ) + 0.01)

; Now to process these delayed sounds for
; the volume and frequency responses of the
; ears.
; First the sound will be subject to a gain
; control based on direction. This will be
; stronger than a real binaural mic would
; pick up, but helps create space when listened
; to on loudspeakers.
; Then a separate volume function will be
; performed on the higher frequencies.
; We assume a 40 degree from L-R axis for these
; effects, based on a B reference point which
; gives a maximum .325 msec difference in
; delay times from each ear to the B point.
; The idea for volume is that +/- 50 degrees
; from this axis, the volume will be normal.
; after that it decreases - down to 0.5 of
; normal when the ear is on the opposite side
; of the head from the sound source.
; The latter case will be with kdeldifbx being
; + .325 msec.
; At the 50 degree from axis point (one of
; which co-incides with straight ahead), the
; delay difference will be sin 40 of this.
; 0.643 of -0.325 = -0.209.
; So only delays above this will reduce the
; volume from 1.0 to 0.5.
; Save a multiplication and make the range
; beyond this (0.54) equal to change in gain.
; True :  False

aleft     =         aleft  * (kdeldifbl < -0.209 ? 1 : 0.791 - kdeldifbl )
aright    =         aright * (kdeldifbr < -0.209 ? 1 : 0.791 - kdeldifbr )

; (For max speed, this could be added to the
; pair of equations above.)
; Make the filters get lower when the
; ear is on the opposite side of the head
; to the sound.
; This lowers the frequency to 60% of the
; usual.
; Scaled for 0.325 difference.

; True: False

kfiltl    =         1 - (kdeldifbl < 0.1 ? 0: ((kdeldifbl - 0.1) * 1.78) )
kfiltr    =         1 - (kdeldifbr < 0.1 ? 0: ((kdeldifbr - 0.1) * 1.78) )

aleftlow  tone      aleft, 3000 * kfiltl
aleftlow  tone      aleftlow, 4500 * kfiltl

arightlow tone      aright, 3000 * kfiltr
arightlow tone      arightlow, 4500 * kfiltr

; Add low frequencies, plus gain adjusted                   ; high freqencies, and accumulate the final
; sound to the global binaural mix variables.
; Make the gain drop off only when the
; kdeldifx is > 0 and also make it come in
; rather slowly by squaring it and scaling it
; appropriately.  Go for gain reduction to
; 0.3, so we want a 0.7 loss when the
; kdeldifbx is 0.325
; True : False
gal       =         gal + aleftlow  +  (aleft  - aleftlow)  * (kdeldifbl < 0 ? 1 : 1 - kdeldifbl * kdeldifbl * 6.6)
gar       =         gar + arightlow +  (aright - arightlow) * (kdeldifbr < 0 ? 1 : 1 - kdeldifbr * kdeldifbr * 6.6)

          endin

; Instrument 98  Debugging replacement for Binaural mix system,
; mixes directly to left and right ears - no binaural stuff
; to speed up debugging of sound sources.
; parm    3    Duration
; 4    Source - 4, 5, 6 or 7 for ga4 - ga7

          instr     98          ;
; Get sound source.
; Select from input ga4 to ga7.
          if p4 == 7 goto in7   ;
          if p4 == 6 goto in6   ;
          if p4 == 5 goto in5   ;
in4:
as        =         ga4
          goto done1

in5:
as        =         ga5
          goto done1

in6:
as        =         ga6
          goto done1

in7:
as        =         ga7

; Code above here generates an audio source
; in local variable as.
; Add to the global binaural mix variables.

done1:
gal       =         gal + as
gar       =         gar + as

          endin

; Instrument 100
; Output instrument to mix gal and gar into a stereo mix.
; Parm     4   Scale factor
; Must be high instrument number so it is
; executed last.
          instr     100

; Do the output mixing with 1 LSB of dither and
; a scaling factor for each channel.

adith     rand      0.5

          outs      (gal * p4 + adith)*0.285, (gar * p4 - adith)*0.285

; Clear global mix variables for next cycle.
gal       =         0
gar       =         0
; Clear gax for next cycle.
ga0       =         0
ga1       =         0
ga2       =         0
ga3       =         0
ga4       =         0
ga5       =         0
ga6       =         0
ga7       =         0
; ga8 =    0
; ga9 =    0
; ga10     =    0
; ga11     =    0
; ga12     =    0
; ga13     =    0
; ga14     =    0
; ga15     =    0

          endin
</CsInstruments>
<CsScore>
;  sl_one.sco   spare luxury one - robin whittle
; See doco at the end of this file which together with sl_one.orc
; Provides an explanation of my binaural model.
; Blind people - search for binarual model overview.
; Originally spare luxury 19 20 april 1995.
; Score modified to make it shorter 7 min 40 sec = 460 sec. it was 8 minutes.
; I had encounted anomalous volume drops at 7 minutes 43.67 seconds, and
; I COULD NOT FIGURE OUT WHY.

; DETAILS OF TABLES PROVIDED BY SCORE.
; ALL WAVEFORM TABLES ARE -1 TO +1
;  TABLE  1 = 2048 SINE
;  table  2 = 16 step "casio" waveform a broad spectrum
;  table  3 = 16 step "casio" waveform b sine like
;  table  4 = 16 step "casio" waveform c narrow pulse
; Table 50 = 1024 step linear for rise of envlpx eg

f 1 0 257 10 1

f 2 0 17 2 0 +.5 -0.2 +1.0 +0.2 -0.4 -0.8 -0.3 -1.0 -0.5 0 +0.4 +0.7 +0.4 +0.2 +0.1 0

f 3 0 17 2 0 +.2 +.3 +0.8 +1.0 +0.8 +0.5 0.2 0 -0.3 -0.5 -0.8 -1.0 -0.9 -0.7 -0.3 0

f 4 0 17 2 0 +1.0 0 0 0 0 0 0 0 -0.3 -0.4 -0.2 -0.1 0 0 0 1

f 50 0 1025 7 0 1024 1

;  Instrument 1  Can't get linenr to hold on - tried 0.00001, .01 and .1.
; Now trying envlpx
; An interpolated table waveform instrument.
; Output to one of four gvars ga0 - ga4.
;  Parm     3   Duration
;      4   Frequency cps
;      5   Volume
;      6   Table number
;      7   Output channel 0 to 3
;      8   Rise time - linear
;      9   Decay time after note off
;     10   Tremelo period seconds = 1/frequency
;     11   Tremelo depth eg. 0.2 gives .8 to 1.2 volume

; Inst     Start     Dur. p4   p5   p6   p7   p8   p9   p10  p11
;               pitch     vol  table     chan attack    decay     tper tdepth
; Major 7th Chords

i 1 0  460 64  10 3 0 320 100 1 0
i 1 10 450 80  8  3 0 320 100 1 0
i 1 20 20 96  8  3 0 320 100 1 0
i 1 30 10 120 8  3 0 320 100 1 0

i 1 0  460 256 .8 2 1 40 150 6.66  0.5
i 1 10 460 320 .8 2 1 20 150 11.11 0.5
i 1 20 20 384 .7 2 1 10 150 10    0.5
i 1 30 10 480 .6 2 1 15 150 8.33  0.5

i 1 20 20 512.3 0.5 2 2 70 60 10 0.9

; Instrument 50 Flanger for inputs ga0-3 output = ga4-7
;  Parm     4   Delay time Max = 0.1 sec
;      5   Mix level 1 = purely delayed
;      6   Feedback ratio > 1 = feedback
;      7   Period of sine LFO cps
;      8   Deviation from delay time eg. 0.2 => 0.8 to 1.2
;      9   Input channel ga0 to ga3
;     10   Output channel ga4 to ga7
; Inst     Start     Dur. p4   p5   p6   p7   p8   p9   p10
;               del  mix  feedb     period    dev  in   out

i 50 0 460 0.03    0.5 0.7  20    0.4  0 4
i 50 0 460 0.0039  0.4 0.5  22.22 0.3  1 5
i 50 0 460 0.03125 0.3 0.97 35    0.03 2 6
i 50 0 460 0.00097 0.4 -0.9 55.55 0.4  3 7

;  Instrument 90  Provide X, Y and R for head.
;  parm    3    Duration
;     4    Initial X
;     5    Initial Y
;     6    Initial R 0 to 2pi anticlockwise
;     7    Final     X
;     8    Final     Y
;     9    Final     R

; Inst     Start     Dur. p4   p5   p6   p7   p8   p9   p10  p11
;               ix   iy   ir   fx   fy   fr

i 90 0 460 0 -40 0 0 40 0

;  Instrument 95  Get a sound, and map it to the head.
;  parm    3    Duration
;     4    gax 4 to 7
;     5    not used
;     6    Table number
;     7    not used
;     8    Initial X
;     9    Cyclic    X range
;     10   Cyclic    X time for sine cycle ACW
;     11   Cyclic  X - where to start in cycle 0 - 1
;     12   Initial Y
;     13   Cyclic    Y range
;     14   Cyclic    Y time for sine cycle ACW
;     15   Cyclic  Y - where to start in cycle 0 - 1
;     16   Initial Z
;     17   Cyclic    Z range
;     18   Cyclic    Z time for sine cycle ACW
;     19   Cyclic  Z - where to start in cycle 0 - 1

; Inst     Start     Dur. p4   p5   p6   p7   p8   p9   p10  p11  p12  p13  p14  p15
;               Source    ..   ..   ..   X    Xr   Xct  Xst  Y    Yr   Yct  Yst  Z    Zr   Zct  Zst

i 95 0 460 4 0 0 0 7  20 20   0 0   20 20   0 24 0 1 0
i 95 0 460 5 0 0 0 -7 10 15.7 0 -10 10 15.7 0 4  0 1 0
i 95 0 460 6 0 0 0 -3 15 37   0 7   15 37   0 3  0 1 0
i 95 0 460 7 0 0 0 7  10 10   0 20  10 10   0 4  0 1 0

; Instrument 100
; Output instrument to mix gal and gar into a stereo mix.
;  Parm     4   Scale factor for final output.

; Inst     Start     Dur. Scale factor

i 100 0 460 .0226

; Dummy f0 lines to cause it to make reports every second.
; Put an 'e' on a separate line for the time when the piece ends.

e

; BINAURAL MODEL OVERVIEW - Robin Whittle 20 April 1995
; Binaural recordings in the physical world involve two microphones on a
; real or dummy head, to record what a person would hear if they were at that
; spot. This creates time delays, volume changes, filtering etc, which
; the human ear and brain uses to determine the locality of sounds.
; When listened to on headphones, the brain can use these cues almost as well
; as it could if the person's head was really there. This gives a feeling of
; being somewhere, with the music surrounding you.
; This Csound code aims to produce satisfying binarual recordings for both
; headphone and speaker playback. This represents a compromise from a pure
; headphone arrangement, where differing volumes in each channel are not
; as pronounced as are required to get good placement with speakers.
; The aim is to make a sensual spacious "recording" system, rather than
; something which is technically accurate. Although I have gone to quite a lot
; of trouble to give a front/back perspective (which is weak even with a
; natural head) the aim has been to minimise the computations involved, so as
; not to bog Csound down too much. I am using a 486DX33, so I a can't afford
; to waste CPU time.
; The Space
; There is an X (left to right, west to east) dimension, a Y (back to front,
; south to north) dimension and a Z (down to up) dimension.
; +Y
;           -X   O   +X
; Y
; Sound sources can be moved around anywhere in these dimensions, and the
; sound source has no directionality.
; The head is always at Z = 0. Its axis is vertical (pointing to +Z) and
; it can be rotated on this axis.
; In keeping with the geometry I learnt at school, a positive rotation is
; anti-clockwise (ACW), but the starting point is where the nose is
; pointing - along the positive Y axis.
; Instrument 90 does this, as well as move the head. The head location and
; the location of the two ears and the two reference points are all global
; control rate variables. A more advanced system than Instrument 90 could be
; devised to move the head.
; All dimensions in this space are in msec of sound - approximately a foot or
; 30 cm. There is a global variable for the maximum delay time in the
; binaral model - be sure that ears and sound sources are not separated by
; more than this time (in seconds) or the code will attempt to get longer
; delay times (this could crash it). There is no performance penalty (I think)
; in assigning longer delay times, but it chews memory - at 44.1 kHz, with 4
; bytes for each sample, a 0.3 second delay (max 300 feet between sound source
; and ears) takes up 52,920 bytes - so the limitation is how much memory
; you have to play with before (on the MSDOS version) Csound starts using
; slower forms of memory - virtual memory via hard-disk.
; The basic delay and volume algorithm
; Most of the binaural effect comes from delaying the left and right ear
; signals exactly according to the distance from the source to each ear, and
; by scaling the volume of each signal in proportion to the inverse square
; of the distance.
; In this case, I decided to do it to the inverse power 1.5 instead, since
; the space is totally empty, and the power 2 was rather severe in attenuating
; volume as the sound moved away. If I start to use reflectors in the space,
; I could choose to change this. Also, for bass sounds, in the physical world
; the sound source has a significant area, so doubling the distance would not
; lead to a 1/4 level. Likewise the size of a room encloses the sound
; especially for bass frequencies.
; If this delay and volume was all we were doing, we would get a striking
; binaural effect, which has no forward or backward cue. It is relatively
; easy to code, and gives most of the effect.
; Ear directionality - volume and frequency response
; To simulate the fact that the outer ear picks up high frequency sounds
; better when they are coming straight into it, I do several things.
; Firstly I control the volume of the sound according to direction - where
; the axis of the right ear is assumed to be 40 degrees forward of the left
; right line which passes through both ears. In fact I expect that any such
; axis would be less than 40 degrees, but I have made it more to accentuate
; front/back perceptions.
; If the sound comes from within a 50 degree range of this 40 degree axis,
; then volume is normal. Outside this it falls off, leading to a
; minimum when the sound is coming from the opposite end of the 40 degree axis,
; from the left and behind, in the case of the right ear.
; Note that at no stage do I calculate angles - there is no arc-tan function
; to do this (although a table could be used). The calculations are based
; on the differences in distances times from the source to the ear and to a
; rear reference point, at the centre of the head and 40 degrees behind the
; ear.
; We need a top view diagram!
; (This may be elongated on your screen. Blind people search for END to get
; past the diagram.)
; O is the centre of the head, about which it rotates on a vertical axis.
; Nose
; . . S1
; . front ref pt. .
; . F .
; left . .
;  ear    l                   r
;         L         O         R
;         l                   r
; ll. .rr
; . B .
; .. back ..
; S2
; END
; The distance between the ears is assumed to be 6 inches - 0.5 msec.
; The axis for volume and filtering is level and at 0 Z elevation.
; For the right ear it extends through the B point and the R ear location.
; S1 and S2 depict sources which are directly on this axis. A source at
; Z = 0, directly in front of the nose (and a long way away) would be at
; 50 degrees from this axis, and so would come through at normal volume.
; If it was a little to the left, it would be more than 50 degrees and the
; volume would be attenuated. If it was at the S2 location, its volume
; would be attenuated the most.
; Sound sources can have + or - Z elevations. This 50 degree limit resembles
; a cone around the axis, so if S1 was 50 degrees above the ear, then it
; would be on the verge of having its right ear level attenuated.
; The details of how I change the volume can be seen in the code. All of these
; could be fine-tuned more than I have done so far.
; The second factor is a greatly increased attenuation for the highest
; frequencies when the source approaches the S2 position, because short
; wavelength sounds do not diffract well around the head.
; There is a mechanism for making this occur within around 80 degrees of the
; S2 end of the axis, with the effect getting much stronger as the source
; approaches the axis.
; There is also a mechanism for reducing the cutoff frequency of these filters
; as the source approaches the S2 position. These mechanisms are partly
; based on rough guesses and on a few trials to see what was too extreme.
; I am aiming for a slightly stronger effect than normal, partly to counter
; the fact that the natural cues are relatively weak, and that it is supposed
; to give some feeling of "going behind the head" (getting quieter and less
; crisp) even on speakers.
; Ear directionality - extra delay
; I have defined a second axis for each ear, sweeping 40 degrees _backwards
; from the left-right line through the ears. This is for adding a little
; extra delay when the sound is coming from almost exactly the opposite side
; of the head. This is because the sound has to wrap around the head.
; The ears on _my_ head are located somewhat behind the physical centre on the
; head, so the maximum delay would occur (for my right ear) when the source
; was about 25 to 30 degres forward of the left-right axis. Again I have
; chosen 40 degrees for the mathematical model of the recording head to
; accentuate the forward/backwards cues.
; The extra delay only gets added as the source approaches the extreme of
; where the ear is on the head. Once again, this forms a conical area, in
; this case it extends to 63 degrees from the axis. (This may be too far,
; but the extra delay at this point is very small.)
; See the code for how I do this. Again it is guesswork based on what seemed
; to be physically correct and not too extreme, although this .25 msec
; delay is greater than the 0.14 theoretical delay of the extra distance
; a sound must take to get round the back curvature of the head.
; What is the vertical axis for?
; There are no specific up/down cues in this model. The cues in a natural
; head would not be strong anyway, and I expect they could be inordinately
; complex to compute (maybe in a decade when I have heaps of CPUs I will do
; it).
; However the Z dimension has a very important function. There is a big; difference between a sound source going round in a 10 ft radius circle
; going as close as 1 ft from your right ear (eg the circle is in the X and Y
; dimensions and is entirely at Z = 0), and the same circle being 10 ft
; above your head.
; One thing I did to demo this was to have a 30 ft radius circle, with the
; centre at X = -7, Y = +30, and have a buzz sound going round every 8 seconds.
; I made a Z cycle as well, with a centre at 50 ft and a very slow cycle
; bringing it down slowly to Z = 0. The sound started remotely, with little
; volume change or doppler, but after a while it got more intense and
; whizzed straight past your ear and nose. Very dramatic!
; What next?
; I am reasonably happy with the model and want to make some music with it
; rather than fuss over its finer points. I really like what I have
; acheived with "Spare Luxury One" (or SL_ONE.ORC and SL_ONE.SCO).
; I would really like to make it faster! I expect that some of this could
; be written into internal Csound functions. I haven't attempted compiling
; Csound yet, but it would be worth it to speed up some of this stuff.
; The cues could all be refined. Somewhere I have some info on measurements
; of dummy head recordings, which would help me refine it.
; It would be possible to make the head move in the Z plane as well, and to
; give it tilt etc. - but I am happy to use it as it is.
; After getting a bigger hard disk, I will make my output files use floating
; point so I don't have to worry about a scaling factor for the 16 bit output.
; After the Csound run, I will use another program (I will write it in C) to
; read the floating point file, find the largest peaks, and write a second
; .WAV file based on it with appropriate scaling. I am hanging out for a
; faster CPU too!. SL_ONE takes 11 hours for nearly 8 minutes of music.
; Then I may investigate adding reflectors - sources which receive all the
; other sources (with delay and volume drops based on distance) and "re-trans
; mit" the sum to the head and all other reflectors. This would be a monster
; to compute, but there would be no tricky directionality stuff.
; I would probably add some simple reverb into each reflector to make the most
; fun with just four or six reflectors.
; Then the fun begins! Reflectors, sources and the head all moving according
; to various algorithms - including cellular automata.
; Lets have a flock of singing sources programmed to fly around the head and
; a head programmed to avoid them as much as possible. The sounds could
; rise in stridency as the target was approached.
; Or a more sensual experience from a squadron of the aural equivalents of
; cuttlefish, floating at respectful distance, each doing their own thing as
; part of their society. [Totally off the topic but ... cuttlefish are a
; form of squid, with big eyes and tentacles pointing forward. They
; communicate with ripples of colour on their bodies. I have heard that
; a male could be swimming between a female on the left and a male on the
; right, and the right side of the central male is quite stable, while the
; left is rippling with colours!]
; Sound sources from previously recorded analogue synthesisers - especially
; my Devil Fish modified TB-303 Bassline - jumping around the space according
; to their volume or other aspects of the sound.
; Cellular automata of Csound processes which change their locations, listen to
; the sounds they hear there, make their own sounds, and generally do their
; thing - resulting in unexpected group behaviours.
; Reverb with moving reflectors - all the walls of a small room expand to
; resemble a hall . . . reverb with doppler!
; Instead of point reflectors, creat a "wall" concept, where the ear (and other
; reflectors on one side of the wall also get reflected sound from sources
; which are on this side of the wall, but are made to appear is if they were
; in a mirror image - on the other side of the wall. This may not be too
; tricky. Then maybe have the walls move around.
; There are questions of aesthetics here. Am I trying to make a slavish
; replication of the physical world? No - too much hard work, and I am
; attracted by a relatively pure model. Interest will come from the
; interactions of sounds and processes, not from the stunning nature of the
; binaural effects.
; Will I use it to make "hyper real" sonic experiences, as if they were real?
; Maybe - but just for fun.
; Will I pretend to be doing something in the real world? No.
; Whatever the outcome, the easy use of _super_dramatic_ binaural sound
; experiences could easily be over-done. It is awfully easy to use this
; system just for special effects. That would be fun for a while, but
; ultimately it is a yawn. That is "see how big my tool is" rather than
; "lets see what fiendish and playful things we can do with it".
; In music, as in other sensual aspects of life, my interest is primarily in
; caressing and teasing the listener - but as a Scorpio, I reserve the right
; to sting when the time is right.
; This Spare Luxury One piece has a few moments of piquancy. If you want
; to experiment with the wilder side of the binaual model, bring in your own
; sounds, and have them whizzing right past your face at a hundred feet/sec!
</CsScore>
</CsoundSynthesizer>
