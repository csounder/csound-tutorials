<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-cosmo-multi-delay-modern.csd: COSMO: Multitap Delay
// Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Default argument values

// Toggle printing on/off

// Max and minimum values

// MultiDelay - 1 in / 1 out

          opcode    MultiDelay, a, akkkkk
ain, kmultitap, kdlytime, kfeed, kcutoff, kDly_Mix xin

kmultitap =         kmultitap > 0.5 ? 1 : 0
kfeed     scale     kfeed, 1, 0
kdlytime  expcurve  kdlytime, 10
kdlytime  scale     kdlytime, 1000, 1

kcutoff   scale     kcutoff, 12000, 500
kDly_Mix  scale     kDly_Mix, 1, 0

          if 1 == 1 then
Stap      sprintfk  "MultiDly MultTap on/off: %d", kmultitap

Sfb       sprintfk  "MultiDly Feedback: %f", kfeed

Scut      sprintfk  "MultiDly time: %dms", kdlytime

Slpf      sprintfk  "MultiDly Feed LPF Cutoff: %d", kcutoff

Srev      sprintfk  "MultiDly Mix: %f", kDly_Mix
          endif

kdlytime  port      kdlytime, 1
adlytime  interp    kdlytime / 1000

// Delay code

avDly     vdelay3   ain, adlytime, 1000             // 1200

abuf      delayr    (1000 * 4)/1000                 // Left delay time in seconds
ad1       deltap3   adlytime

          if (kmultitap == 1) then
ad2       deltap3   adlytime * 1.5
ad3       deltap3   adlytime * 4
aDly      =         ad1 + (ad2 * 0.6) + (ad3 * 0.4)
          else
aDly      =         ad1
          endif
aDly      =         aDly + avDly
aFeed     tone      aDly, kcutoff
aFeed     =         2 * taninv(aFeed) / 3.1415927   // limit output

          delayw    ain + (aFeed * kfeed)

aout      =         (ain * (1-kDly_Mix)) + (aDly * kDly_Mix)

aout      =         2 * taninv(aout) / 3.1415927    // limit output

          xout      aout
          endop

// MultiDelay - 1 in / 2 out

// MultiDelay - 2 in / 2 out

          opcode    MultiDelay, aa, aakkkkk
ainL, ainR, kmultitap, kdlytime, kfeed, kcutoff, kDly_Mix xin

kmultitap =         kmultitap > 0.5 ? 1 : 0
kfeed     scale     kfeed, 1, 0
kdlytime  expcurve  kdlytime, 10
kdlytime  scale     kdlytime, 1000, 1

kcutoff   scale     kcutoff, 12000, 500
kDly_Mix  scale     kDly_Mix, 1, 0

          if 1 == 1 then
Stap      sprintfk  "MultiDly MultTap on/off: %d", kmultitap

Sfb       sprintfk  "MultiDly Feedback: %f", kfeed

Scut      sprintfk  "MultiDly time: %dms", kdlytime

Slpf      sprintfk  "MultiDly Feed LPF Cutoff: %d", kcutoff

Srev      sprintfk  "MultiDly Mix: %f", kDly_Mix
          endif

kdlytime  port      kdlytime, 1
adlytime  interp    kdlytime / 1000

// Delay code

avDlyL    vdelay3   ainL, adlytime, 1000            // 1200
avDlyR    vdelay3   ainR, adlytime, 1000            // 1200

abufL     delayr    (1000 * 4)/1000                 // Left delay time in seconds
ad1       deltap3   adlytime

          if (kmultitap == 1) then
ad2       deltap3   adlytime * 1.5
ad3       deltap3   adlytime * 4
aDlyL     =         ad1 + (ad2 * 0.6) + (ad3 * 0.4)
          else
aDlyL     =         ad1
          endif
aDlyL     =         aDlyL + avDlyL
aFeedL    tone      aDlyL, kcutoff
aFeedL    =         4 * taninv(aFeedL) / 3.1415927  // limit feed

abufR     delayr    (1000 * 3)/1000                 // Right delay time in seconds
ad4       deltap3   adlytime
          if (kmultitap == 1) then
ad5       deltap3   adlytime * 2
ad6       deltap3   adlytime * 3
aDlyR     =         ad4 + (ad5 * 0.6) + (ad6 * 0.4)
          else
aDlyR     =         ad4
          endif
aDlyR     =         aDlyR + avDlyR
aFeedR    tone      aDlyR, kcutoff
aFeedR    =         4 * taninv(aFeedR) / 3.1415927  // limit feed

          delayw    ainL + (aFeedL * kfeed)
          delayw    ainR + (aFeedR * kfeed)

aoutL     =         (ainL * (1-kDly_Mix)) + (aDlyL * kDly_Mix)
aoutR     =         (ainR * (1-kDly_Mix)) + (aDlyR * kDly_Mix)

aoutL     =         2 * taninv(aoutL) / 3.1415927   // limit output
aoutR     =         2 * taninv(aoutR) / 3.1415927   // limit output

          xout      aoutL, aoutR
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1              // the live input
aR        =         aL

// Use analog input 0 to control Mix
kMix      init      0.6                             // Mix, 0 to 1

// Use analog input 1 to control Time
kTime     init      0.5                             // Time, 0 to 1

// Use analog input 2 to control Feed
kFeed     init      0.5                             // Feed, 0 to 1

// Use analog input 3 to control Cut
kCut      init      0.5                             // Cut, 0 to 1

// Use analog input 4 to control OnOff
kOnOff    init      0.5                             // OnOff, 0 to 1

// All arguments are normalized (0-1)

// MultiDelay Arguments: Multi tap on/off, Delay time, Feedback, Cutoff, Dry/wet mix
// MultiDelay Defaults:  1, 0.25, 0.45, 0.5, 0.5
aL, aR    MultiDelay aL, aR, 1, kTime, kFeed, kCut, kMix

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
