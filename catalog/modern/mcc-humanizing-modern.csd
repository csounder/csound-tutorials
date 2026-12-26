<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-humanizing-modern.csd: Humanizing
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label          | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                   // Tone On/Off
gvibrOnOff@global:k init 0               // Vibrato
gvibratoOnOff@global:k init 1            // Vibrato 2
gjitterOnOff@global:k init 0             // Jitter
gjitter2OnOff@global:k init 0            // Jitter 2
gjsplineOnOff@global:k init 0            // Jitter spline
ggaussOnOff@global:k init 0              // Gauss
ggaussiOnOff@global:k init 0             // Gaussian random
// FLsetColor2 255, 255, 50, ihOnOff ;SET SECONDARY COLOUR TO YELLOW
// value_display_boxes      width | height | x | y

// sliders                 min | max | exp | type | disp     | width | height | x | y
gToneFrq@global:k init 500               // Frequency, 100 to 5000
gToneAmp@global:k init 1                 // Amplitude, 0 to 1
// fltabs tabswidth | tabsheight | x | y

// flgroup label | tab_width | tab_height | tab_x | tab_y
// value_display_boxes    width | height | x | y

// sliders                  min | max | exp | type | disp     | width | height | x | y
gvibrAmp@global:k init 0.01              // Vibrato: Average amplitude, 0 to 0.2
gvibrFrq@global:k init 4                 // Vibrato: Average frequency, 0 to 20
// set_initial_values  value | handle

// flgroup label | tab_width | tab_height | tab_x | tab_y
// value_display_boxes    width | height | x | y

// sliders                   min | max | exp | type |     disp          | width | height | x | y
gvibratoAvAmp@global:k init 0.01         // Vibrato: Average amplitude 2, 0 to 0.2
gvibratoAvFrq@global:k init 4            // Vibrato: Average frequency 2, 0 to 20
gvibratoRndAmp@global:k init 1           // Vibrato: Random amplitude amount, 0 to 5
gvibratoRndFrq@global:k init 0.2         // Vibrato: Random frequency amount, 0 to 2
gvibratoAmpMinRate@global:k init 0.5     // Vibrato: Amplitude minimum rate, 0 to 20
gvibratoAmpMaxRate@global:k init 1       // Vibrato: Amplitude maximum rate, 0 to 20
gvibratocpsMinRate@global:k init 0.5     // Vibrato: CPS minimum rate, 0 to 20
gvibratocpsMaxRate@global:k init 1       // Vibrato: CPS maximum rate, 0 to 20
// set_initial_values value | handle

// flgroup label    | tab_width | tab_height | tab_x | tab_y
// value_display_boxes   width | height | x | y

// sliders                   min | max | exp | type |     disp      | width | height | x | y
gjitterAmp@global:k init 0.01            // Jitter: Amplitude, 0 to 0.2
gjitterCpsmin@global:k init 4            // Jitter: CPS minimum, 0 to 20
gjitterCpsmax@global:k init 8            // Jitter: CPS maximum, 0 to 20
// set_initial_values value | handle

// flgroup label     | tab_width | tab_height | tab_x | tab_y
// value_display_boxes   width | height | x | y

// sliders                    min | max | exp | type |     disp       | width | height |  x | y
gjitter2Totamp@global:k init 0.04        // Jitter 2: Total amplitude, 0 to 0.5
gjitter2Amp1@global:k init 0.2           // Jitter 2: Amplitude 1, 0 to 1
gjitter2Cps1@global:k init 8             // Jitter 2: CPS 1, 0.01 to 100
gjitter2Amp2@global:k init 0.25          // Jitter 2: Amplitude 2, 0 to 1
gjitter2Cps2@global:k init 0.24          // Jitter 2: CPS 2, 0.01 to 100
gjitter2Amp3@global:k init 1             // Jitter 2: Amplitude 3, 0 to 1
gjitter2Cps3@global:k init 0.1           // Jitter 2: CPS 3, 0.01 to 100
// set_initial_values value | handle

// flgroup label     | tab_width | tab_height | tab_x | tab_y
// value_display_boxes    width | height | x | y

// sliders                   min | max | exp | type |     disp        | width | height |  x | y
gjsplineAmp@global:k init 0.01           // Jitter spline: Amplitude, 0 to 0.5
gjsplineCpsMin@global:k init 4           // Jitter spline: CPS minimum, 0.01 to 100
gjsplineCpsMax@global:k init 8           // Jitter spline: CPS maximum, 0.01 to 100
// set_initial_values value | handle

// flgroup label     | tab_width | tab_height | tab_x | tab_y
// value_display_boxes    width | height | x | y

// sliders                     min | max | exp | type |     disp   | width | height |  x | y
ggaussAmp@global:k init 0.015            // Gauss amplitude, 0 to 0.5
ggaussCPS@global:k init 10               // CPS, 0.01 to kr/2
// set_initial_values value | handle

// flgroup label    | tab_width | tab_height | tab_x | tab_y

// value_display_boxes    width | height | x | y

// sliders                     min | max | exp | type |     disp   | width | height |  x | y
ggaussiRange@global:k init 1             // Gaussian random: Range, 0 to 1
ggaussiAmp@global:k init 0.03            // Gaussian random: Amplitude, 0 to 1
ggaussiCPS@global:k init 20              // CPS, 0.01 to kr/2
// set_initial_values value | handle

// set_initial_values  value | handle

// instructions and info panel

// text boxes                   type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 65536, 10, 1)
instr 1                                  // plays file
  if gOnOff=0 then                       // sense fltk on/off switch
  turnoff                                // turn this instrument off immediately
  endif                                  // endi of this conditional branch
  porttime:k = linseg:k(0, 0.001, 0.03)  // a function that ramps up from zero that will be used to define portamento time
  ToneFrq:k = portk(gToneFrq, porttime)  // portamento smoothing applied to the tone generator frequency control
  // vibr
  if gvibrOnOff=1 then                   // IF 'vibr' BUTTON IS 'ON'...
  // kout vibr kaverageamp | kaveragefreq | ifnflgroupend
  kvibr:k = vibr(gvibrAmp, gvibrFrq, gsine) // CREATE A RANDOM FUNCTION USING vibr
  ToneFrq = ToneFrq * (1 + kvibr)        // offset function by +1 and multiply to tone generator frequency control
  endif
  // vibrato
  if gvibratoOnOff=1 then                // IF 'vibrato' BUTTON IS 'ON'...
  // kout  vibrato kaverageamp    | kaveragefreq | krandamountamp | krandamountfreq |     kampminrate    |   kampmaxrate       |     kcpsminrate    |   kcpsmaxrate      |ifn
  kvibrato:k = vibrato(gvibratoAvAmp, gvibratoAvFrq, gvibratoRndAmp, gvibratoRndFrq, gvibratoAmpMinRate, gvibratoAmpMaxRate, gvibratocpsMinRate, gvibratocpsMaxRate, gsine) // CREATE A RANDOM FUNCTION USING vibrato
  ToneFrq = ToneFrq * (1 + kvibrato)     // offset function by +1 and multiply to tone generator frequency control
  endif
  // jitter
  if gjitterOnOff=1 then                 // IF 'jitter' BUTTON IS 'ON'...
  // kout jitter kamp        |    kcpsmin    |   kcpsmax
  kjitter:k = jitter(gjitterAmp, gjitterCpsmin, gjitterCpsmax) // CREATE A RANDOM FUNCTION USING jitter
  ToneFrq = ToneFrq * (1 + kjitter)      // offset function by +1 and multiply to tone generator frequency control
  endif
  // jitter2
  if gjitter2OnOff=1 then                // IF 'jitter2' BUTTON IS 'ON'...
  // kout  JITTER2 ktotamp         |    KAMP1     |    KCPS1     |   KAMP2      |   KCPS2      |    KAMP3     |   KCPS3
  kjitter2:k = jitter2(gjitter2Totamp, gjitter2Amp1, gjitter2Cps1, gjitter2Amp2, gjitter2Cps2, gjitter2Amp3, gjitter2Cps3) // CREATE A RANDOM FUNCTION USING jitter2
  ToneFrq = ToneFrq * (1 + kjitter2)     // offset function by +1 and multiply to tone generator frequency control
  endif
  // jspline
  if gjsplineOnOff=1 then                // IF 'jspline' BUTTON IS 'ON'...
  // kout  jspline amplitude    |    kcpsmin     |   kcpsmax
  kjspline:k = jspline:k(gjsplineAmp, gjsplineCpsMin, gjsplineCpsMax) // CREATE A RANDOM FUNCTION USING jspline
  ToneFrq = ToneFrq * (1 + kjspline)     // offset function by +1 and multiply to tone generator frequency control
  endif
  // gauss
  if ggaussOnOff=1 then                  // IF 'gauss' BUTTON IS 'ON'...
  kgauss:k = gauss:k(ggaussAmp)          // GENERATE GAUSSIAN NOISE (FREQUENCY IS EQUAL TO kr/CONTROL RATE)
  kmetro:k = metro(ggaussCPS)            // create a metronome that will be used to downsample gaussian noise function
  gaussSH:k = samphold:k(kgauss, kmetro) // sample and hold gaussian noise function
  ToneFrq = ToneFrq * (1 + gaussSH)      // offset function by +1 and multiply to tone generator frequency control
  endif                                  // end of this conditional branch
  // gaussi
  if ggaussiOnOff=1 then                 // IF 'gaussi' BUTTON IS 'ON'...
  kgaussi:k = gaussi:k(ggaussiRange, ggaussiAmp, ggaussiCPS) // generate interpolating gaussian noise
  ToneFrq = ToneFrq * (1 + kgaussi)      // offset function by +1 and multiply to tone generator frequency control
  endif                                  // end of this conditional branch
  env:a = linsegr:a(0, 0.02, 0.3, 0.02, 0) // create an amplitude envelope that will be used to prevent clicks at the beginning and the end of notes
  a1:a = poscil:a(gToneAmp * env, ToneFrq, gsine) // create an audio sine tone using csound's precision oscillator
  outs a1 * 2.8                          // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
