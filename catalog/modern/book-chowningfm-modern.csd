<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-chowningfm-modern.csd: Chowning's FM Instrument
// Evans. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// chownFM.orc
// chowning's FM instrument basic FM instrument

instr 1

  notedur:i = p3
  maxamp:i = ampdbfs(p4)
  carrfreq:i = p5
  modfreq:i = p6
  lowndx:i = p7
  ndxdiff:i = p8 - p7

  // parameters defining the ADSR amplitude envelope
  // times are a percentage of p3
  // attack amp  =     p9
  // decay amp   =     p10
  // sustain amp =     p11
  // release amp =     p12
  // end amp     =     p13
  // attack lngth =    p14
  // decay lngth  =    p15
  // sustain lngth =   p16
  // release lngth =   p17

  // parameters defining the ADSR freq deviation envelope
  // times are a percentage of p3
  // attack amp  =     p18
  // decay amp   =     p19
  // sustain amp =     p20
  // release amp =     p21
  // end amp     =     p22
  // attack lngth =    p23
  // decay lngth  =    p24
  // sustain lngth =   p25
  // release lngth =   p26

  ampenv:a = linseg:a(p9, p14 * p3, p10, p15 * p3, p11, p16 * p3, p12, p17 * p3, p13)
  devenv:a = linseg:a(p18, p23 * p3, p19, p24 * p3, p20, p25 * p3, p21, p26 * p3, p22)

  modosc:a = oscili:a((lowndx + ndxdiff * devenv) * modfreq, modfreq, 1)
  carosc:a = oscili:a(maxamp * ampenv, carrfreq + modosc, 1)

  outall carosc
endin
</CsInstruments>
<CsScore>
// TRUMPET SOUND WITH CHOWNING FM

f 1 0 4096 10 1
//                              final amplitude envelope              index(deviation) envelope
//                              values               time             valuestime
// P1 p2 p3  p4  p5  p6  p7 p8  p9  p10 p11 p12 p13  p14 p15 p16 p17  p18 p19 p20 p21 p22  p23 p24 p25 p26
// in st dur amp car mod i1 i2  atk dec sus rel end  atk dec sus rel  atk dec sus rel end  atk dec sus rel

i 1 0 0.6 -2 440 440 0 5 0.0 1.0 .75 .66 0.0 .17 .17 .49 .17 0.0 1.0 .75 .66 0.0 .17 .17 .49 .17
s
f 0 2
s
// chowdrum.sco
// DRUM SOUNDS WITH CHOWNING FM

f 1 0 4096 10 1
//                              final amplitude envelope               index(deviation) envelope
//                              values               time              valuestime
// P1 p2 p3  p4  p5  p6  p7 p8  p9  p10 p11 p12 p13  p14 p15 p16 p17  p18 p19 p20 p21 p22  p23 p24 p25 p26
// in st dur amp car mod i1 i2  atk dec sus rel end  atk dec sus rel  atk dec sus rel end  atk dec sus rel

i 1 0  0.2 -2 80  55  0 5 .75 .8 1.0 .15 .0 .125 .125 .25 .5 1.0 .0 .0 .0 .0 .125 .25 .25 .25
i 1 .2 0.2 -2 411 377 0 5 .75 .8 1.0 .15 .0 .125 .125 .25 .5 1.0 .0 .0 .0 .0 .125 .25 .25 .25
i 1 .4 0.2 -2 200 161 0 5 .75 .8 1.0 .15 .0 .125 .125 .25 .5 1.0 .0 .0 .0 .0 .125 .25 .25 .25
s
f 0 2
s
// chowmorf.sco
// Interpolation from a drum to a trumpet with chowning fm

// Note durations for each event were calculated from an exponential function as follows
// eventnum = NUMBER OF THE EVENT IN THE NOTE LIST, 0-19 FOR THE 20NOTE EVENTS BELOW
// p3 = .2 + (2^(eventnum/2)/2^10)*.4
// This creates an exponential increase in each note going from .2 seconds duration for the drum
// TO .6 SECONDS DURATION FOR THE TRUMPET

f 1 0 4096 10 1

// final amplitude envelopeindex (deviation) envelope
//                                  values               timevalues               time
// P1 p2 p3    p4  p5 p6 p7 p8  p9  p10 p11 p12 p13  p14 p15 p16 p17  p18 p19p20 p21 p22  p23 p24 p25 p26
// in st dur   amp c  m  i1 i2  atk dec sus rel end  atk dec sus rel  atk decsus rel end  atk dec sus rel

i 1 0 0.2    -2 200 161 0 25 .75 .8  1.0 .15 .0 .125 .125 .25 .5  1.0 .0  .0  .0  .0 .125 .25 .25
    .25
i 1 + 0.2005 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2007 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2011 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2016 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2022 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2031 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2044 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2062 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2088 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2125 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2177 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2225 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2353 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.25   <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.2707 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.3    <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.3414 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.4    <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.4828 <  <   <   < <  <   <   <   <   <  <    <    <   <   <   <   <   <   <  <    <   <   <
i 1 + 0.6    -2 440 440 0 5  .0  1.0 .75 .66 .0 .17  .17  .49 .17 .0  1.0 .75 .66 .0 .17  .17 .49
    .17
</CsScore>
</CsoundSynthesizer>
