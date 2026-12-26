<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-cosmo-phaser-modern.csd: COSMO: Phaser
// Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Default argument values

// Toggle printing on/off

// Max and minimum values

// Phaser - 1 in / 1 out

          opcode    Phaser, a, akkkkkO
ain, krate, kres, knotches, kWave, kmix, kmode xin

// phaser
kMaxFreq  =         1800                          // phaser max freq
kMinFreq  =         300                           // phaser min freq

krate     expcurve  krate, 30
krate     scale     krate, 10, 0.001

kres      scale     kres, 1, 0
kres      limit     kres, 0, 1

knotches  scale     knotches, 8, 1
knotches  limit     knotches, 1, 8
kWave     scale     kWave, 5, 0

          if (kWave < 1) then                     // Sine
kLFO      lfo       0.5, krate, 0
          elseif (kWave >= 1 && kWave < 2) then   // Tri
kLFO      lfo       0.5, krate, 1
          elseif (kWave >= 2 && kWave < 3) then   // Pulse
kLFO      lfo       0.5, krate, 3
          elseif (kWave >= 3 && kWave < 4) then   // Saw
kLFO      lfo       0.5, krate, 4
          elseif (kWave >= 4 && kWave < 5) then   // RevSaw
kLFO      lfo       0.5, krate, 5
          endif

          if 1 == 1 then
Srate     sprintfk  "Phaser rate %f", krate
Sres      sprintfk  "Phaser resonance %f", kres
Snotches  sprintfk  "Phaser notches %d", knotches
Smix      sprintfk  "Phaser mix %f", kmix
          endif

kFreq     =         ((kLFO+0.5)*(kMaxFreq-kMinFreq))+kMinFreq // scale and offset LFO
iMode     =         2                             // notch spacing mode (1=harmonic, 2=interval)
iSep      =         1.3                           // notch spacing value
kQ        =         0.5                           // Q of each node

          if kmode == 0 then
inotches  =         4                             // number of phasing notches
aPhaser   phaser1   ain, kFreq, inotches*2, kres
          elseif kmode == 1 then
aPhaser   phaser2   ain, kFreq, kQ, knotches, iMode, iSep, kres
          endif

aOut      ntrpol    ain, aPhaser, kmix
aOut      =         2 * taninv(aOut) / 3.1415927  // limit output

// audio out
          xout      aOut

          endop

// Phaser - 1 in / 2 out

          opcode    Phaser, aa, akkkkkO
ain, krate, kres, knotches, kWave, kmix, kmode xin

aL        Phaser    ain, krate, kres, knotches, kWave, kmix, kmode
aR        Phaser    ain, krate, kres, knotches, kWave, kmix, kmode

          xout      aL, aR
          endop

// Phaser - 2 in / 2 out

          opcode    Phaser, aa, aakkkkkO
ainL, ainR, krate, kres, knotches, kWave, kmix, kmode xin

aL        Phaser    ainL, krate, kres, knotches, kWave, kmix, kmode
aR        Phaser    ainR, krate, kres, knotches, kWave, kmix, kmode

          xout      aL, aR
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1            // the live input
aR        =         aL

// Use analog input 0 to control Mix
kMix      init      0.6                           // Mix, 0 to 1

// Use analog input 1 to control Rate
kRate     init      0.5                           // Rate, 0 to 1

// Use analog input 2 to control Res
kRes      init      0.5                           // Resonance, 0 to 1

// Use analog input 3 to control Notch
kNotch    init      0.5                           // Notch, 0 to 1

// All arguments are normalized (0-1)

// Phaser Arguments: Rate, Resonance, Notches, Wave, Mix, Mode
// Phaser Defaults: 0, 0.6, 0.75, 0, 0.5, 0

aL, aR    Phaser    aL, aR, kRate, kRes, kNotch, 0, kMix, 0

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
