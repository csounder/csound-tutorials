<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-analogsynth-modern.csd: Two-Oscillator Synth with Glide and Ring Modulation
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0)  // Triangle
Tab3@global:i = ftgen(3, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // Square
Tab4@global:i = ftgen(4, 0, 4096, -7, 0, 1024, .5, 2048, -.5, 1024, 0)  // Half Level Tri for Shallow PWM
Tab5@global:i = ftgen(5, 0, 1024, 7, 0, 1024, 0)  // Constant 0 for No PWM/Sqr/Tri

instr 1             // Synth With 2 VCO's, 2 LFO's, PWM, Glide And Ringmod.

  levl:i = p4 * 0.55 // Level
  note:i = cpspch(p5) // Pitch
  iport:i = 0.0625  // Glide Time
  ivco2:i = p6      // VCO2 Offset
  det:i = p7        // VCO2 Detune
  vcf1:i = p8       // VCF Freq Start
  vcf2:i = p9       // VCF Freq End
  rez:i = p10       // VCF Resonance
  wav1:i = p11      // VCO1 Waveform
  wav2:i = p12      // VCO2 Waveform
  wave:i = p13      // LFO Waveform
  rate1:i = p14     // LFO1 Rate
  rate2:i = p15     // LFO2 Rate
  iring:i = p16     // Ringmod Level.
  maxd:i = 1 / note

  tigoto tieinit
  begp:i = note
  prev:i = note
  goto cont

tieinit:
  begp = prev
  prev = note
cont:

  k1:k = linseg:k(begp, iport, note, abs(p3), note)
  k3:k = expseg:k(vcf1, abs(p3), vcf2)
  k4:k = linseg:k(0, 0.01, levl, abs(p3) - 0.02, levl, 0.01, 0)

  pwm1:k = oscil:k(0.45, rate1, wave, -1)
  pw1:k = pwm1 + 0.5
  pwm2:k = oscil:k(0.45, rate2, wave, -1)
  pw2:k = pwm2 + 0.5

  vco1:a = vco(k4, k1, wav1, pw1, 1, maxd)
  avco2:a = vco(k4, k1 * ivco2 + det, wav2, pw2, 1, maxd)
  aring:a = vco1 * avco2

  mix:a = (vco1 + avco2) * (1 - iring) + aring * iring

  vcf:a = rezzy(mix, k3, rez)

  outall vcf

endin
</CsInstruments>
<CsScore>
t 0 480

// Wave: 1=Saw, 2=Pwm, 3=Saw/Tri/Ramp

// VCOs VCF VCOs-- LFOs
//    Strt Leng Levl Pitch Semi Fine Vcf1 Vcf2 Rez Wav1 Wav2 Wave Rate1 Rate2 Ring
i 1.1 0    -2   .7   06.00 1    1    1000 200  10  2    2    2    .25   .3    .75
i 1.1 +    -1   .    07.07 .    .    ~    <    .
i 1.1 +    -1   .    06.00 .    .    ~    <    .
i 1.1 +    1    .    07.03 .    .    ~    <    .
i 1.1 +    -2   .    06.00 .    .    ~    <    .
i 1.1 +    1    .    06.07 .    .    ~    <    .
i 1.1 +    -2   .    07.00 .    .    ~    <    .
i 1.1 +    -1   .    07.07 .    .    ~    <    .
i 1.1 +    -1   .    06.00 .    .    ~    <    .
i 1.1 +    -1   .    07.07 .    .    ~    <    .
i 1.1 +    -2   .    06.00 .    .    ~    <    .
i 1.1 +    1    .    06.03 .    .    1000 200  .
e
</CsScore>
</CsoundSynthesizer>
