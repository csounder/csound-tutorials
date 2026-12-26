<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-mini-pops-modern.csd: Mini Pops 7
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

// udos

opcode CabbageRadio2(S1:S, S2:S):k // change opcode name and number is string variable inputs
  // add string inputs for the required number of inputs
  kon:k = 1
  off:k = 0
  ksum:k = 0
  trigsum:k = 0

  kS1:k = chnget:k(S1)
  ksum = ksum + kS1
  onS1:k = trigger(kS1, 0.5, 0)
  trigsum = trigsum + onS1
  kS2:k = chnget:k(S2)
  ksum = ksum + kS2
  onS2:k = trigger(kS2, 0.5, 0)
  trigsum = trigsum + onS2      // add macro expansions for the required number of radio buttons

  if trigsum > 0 then
  if onS1 != 1 then
  chnset off, S1
  else
  val:k = 1
  endif
  if onS2 != 1 then
  chnset off, S2
  else
  val = 2
  endif                         // add macro expansions for the required number of radio buttons
  endif

  offS1:k = trigger(kS1, 0.5, 1)
  if offS1 == 1 && ksum == 0 then
  chnset kon, S1
  endif
  offS2:k = trigger(kS2, 0.5, 1)
  if offS2 == 1 && ksum == 0 then
  chnset kon, S2
  endif                         // add macro expansions for the required number of radio buttons

  val = (ksum=0 ? 0 : val)
  xout val
endop

gsine@global:i = ftgen(0, 0, 131072, 10, 1)

gsend@global:a init 0           // global audio send variable

giOn@global:i = 1               // ivals for on and off values
gOff@global:i = 0

// preset_rhythms

// 1: WALTZ (in 3)
// instr    strt    dur    amp
gBD01@global:i = ftgen(0, 0, -12, -2, 101, 1, 1, 1, 101, 4, 1, 1, -1, 4, -1, -1)

gSn201@global:i = ftgen(0, 0, -16, -2, 0, 1, 0, 1, 103, 2, 1, 1, 103, 3, 1, 1, -1, 4, -1, -1)

gCy201@global:i = ftgen(0, 0, -12, -2, 106, 1, 1, 1, 106, 4, 1, 1, -1, 4, -1, -1)

gGu01@global:i = ftgen(0, 0, -24, -2, 112, 1, 1, 0.7, 112, 2, 1, 0.7, 112, 3, 0.125, 1, 112, 3.5, 0.125, 1, 112, 4, 1, 0.7, -1, 4, -1, -1)

gQu01@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 3, 1, 1, -1, 4, -1, -1)

gTa01@global:i = ftgen(0, 0, -28, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, -1, 4, -1, -1)

// 2: samba (4/4)
// instr    strt    dur    amp
gBD02@global:i = ftgen(0, 0, -16, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gBo302@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 109, 4, 1, 1, -1, 5, -1, -1)

gCo02@global:i = ftgen(0, 0, -20, -2, 111, 1, 0.1, 1, 111, 2.5, 0.1, 1, 111, 4, 0.1, 1, 111, 5, 0.1, 0, -1, 5, -1, -1)

gGu02@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu02@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa02@global:i = ftgen(0, 0, 40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 3: mambo (4/4)
// instr    strt    dur    amp
gBD03@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 0.5, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gBo303@global:i = ftgen(0, 0, 16, -2, 0, 1, 0, 1, 109, 4, 0.5, 1, 109, 4.5, 0.5, 1, -1, 5, -1, -1)

gCo03@global:i = ftgen(0, 0, -24, -2, 111, 1, 0.1, 1, 111, 2, 0.1, 1, 111, 3, 0.1, 1, 111, 4, 0.1, 1, 111, 5, 0.1, 1, -1, 5, -1, -1)

gGu03@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu03@global:i = ftgen(0, 0, 12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa03@global:i = ftgen(0, 0, 40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 4: rumba (4/4)
// instr    strt    dur    amp
gBD04@global:i = ftgen(0, 0, -20, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gCy104@global:i = ftgen(0, 0, -28, -2, 105, 1, 0.5, 1, 105, 1.75, 0.5, 1, 105, 2, 0.5, 1, 105, 3, 0.5, 1, 105, 4, 0.5, 1, 105, 5, 0.5, 1, -1, 5, -1, -1)

gBo104@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 107, 2, 0.5, 1, -1, 5, -1, -1)

gBo204@global:i = ftgen(0, 0, -20, -2, 108, 1, 0, 1, 108, 2.5, 0.5, 1, 108, 3, 0.5, 1, 108, 5, 0.5, 1, -1, 5, -1, -1)

gBo304@global:i = ftgen(0, 0, -16, -2, 0, 1, 0, 1, 109, 4, 0.5, 1, 109, 4.5, 0.5, 1, -1, 5, -1, -1)

gCl04@global:i = ftgen(0, 0, -16, -2, 110, 1, 0.1, 1, 110, 3, 0.1, 1, 110, 5, 0.1, 1, -1, 5, -1, -1)

gGu04@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu04@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa04@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 5: tango (4/4)
// instr    strt    dur    amp
gBD05@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gCy205@global:i = ftgen(0, 0, -12, -2, 0, 1, 1, 1, 106, 4.5, 1, 1, -1, 5, -1, -1)

gGu05@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu05@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa05@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 6: bossanova (4/4)
// instr    strt    dur    amp
gBD06@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4.5, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gRS06@global:i = ftgen(0, 0, -12, -2, 104, 1, 1, 1, 104, 5, 1, 1, -1, 5, -1, -1)

gGu06@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu06@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa06@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 7: rock 1 (4/4)
// instr    strt    dur    amp
gBD07@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4.5, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gSn107@global:i = ftgen(0, 0, -12, -2, 0, 1, 1, 1, 102, 2, 1, 1, -1, 5, -1, -1)

gSn207@global:i = ftgen(0, 0, -12, -2, 0, 1, 1, 1, 103, 4, 1, 1, -1, 5, -1, -1)

gGu07@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gMa07@global:i = ftgen(0, 0, -40, -2, 113, 1, 0.5, 1, 113, 1.5, 0.5, 1, 113, 2, 0.5, 1, 113, 2.5, 0.5, 1, 113, 3, 0.5, 1, 113, 3.5, 0.5, 1, 113, 4, 0.5, 1, 113, 4.5, 0.5, 1, 113, 5, 0.5, 1, -1, 5, -1, -1)

gQu07@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa07@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 8: rock 2 (4/4)
// instr    strt    dur    amp
gBD08@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4.5, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gSn108@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 102, 2, 1, 1, 102, 4, 1, 1, -1, 5, -1, -1)

gSn208@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 103, 2.75, 1, 1, 103, 3.25, 1, 1, -1, 5, -1, -1)

gGu08@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gMa08@global:i = ftgen(0, 0, -40, -2, 113, 1, 0.5, 1, 113, 1.5, 0.5, 1, 113, 2, 0.5, 1, 113, 2.5, 0.5, 1, 113, 3, 0.5, 1, 113, 3.5, 0.5, 1, 113, 4, 0.5, 1, 113, 4.5, 0.5, 1, 113, 5, 0.5, 1, -1, 5, -1, -1)

gQu08@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa08@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 9: march 2/4 (12/8?!)
// instr    strt    dur    amp
gBD09@global:i = ftgen(0, 0, -16, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gSn209@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 103, 2, 1, 1, 103, 4, 1, 1, -1, 5, -1, -1)

gMa09@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.667, 0.5, 1, 115, 2, 0.5, 1, 115, 2.667, 0.5, 1, 115, 3, 0.5, 1, 115, 3.667, 0.5, 1, 115, 4, 0.5, 1, 115, 4.667, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

gGu09@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.667, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.667, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu09@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

// 10: Swing (4/4)
// instr    strt    dur    amp
gBD10@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gCy110@global:i = ftgen(0, 0, -32, -2, 105, 1, 0.5, 1, 105, 2, 0.5, 1, 105, 2.75, 0.5, 1, 105, 3, 0.5, 1, 105, 4, 0.5, 1, 105, 4.75, 0.5, 1, 105, 5, 0.5, 1, -1, 5, -1, -1)

gGu10@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.75, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.75, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu10@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

// 11: Jazz Waltz (3/4)
// instr    strt    dur    amp
gBD11@global:i = ftgen(0, 0, -12, -2, 101, 1, 1, 1, 101, 4, 1, 1, -1, 4, -1, -1)

gSn211@global:i = ftgen(0, 0, -16, -2, 0, 1, 0.5, 1, 103, 1.5, 0.5, 1, 103, 2, 0.5, 1, -1, 4, -1, -1)

gCy211@global:i = ftgen(0, 0, -12, -2, 106, 1, 1, 1, 106, 4, 1, 1, -1, 4, -1, -1)

gGu11@global:i = ftgen(0, 0, -20, -2, 112, 1, 1, 0.7, 112, 2.5, 0.125, 1, 112, 3.5, 0.125, 1, 112, 4, 1, 0.7, -1, 4, -1, -1)

gQu11@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 3, 1, 1, -1, 4, -1, -1)

gTa11@global:i = ftgen(0, 0, -32, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, -1, 4, -1, -1)

// 12: Meringue (4/4)
// instr    strt    dur    amp
gBD12@global:i = ftgen(0, 0, -16, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, -1, 5, -1, -1)

gBo312@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 109, 4, 1, 1, 0, 5, 1, 1, -1, 5, -1, -1)

gCo12@global:i = ftgen(0, 0, -16, -2, 111, 1, 1, 1, 111, 2.5, 1, 1, 111, 3, 1, 1, -1, 5, -1, -1)

gGu12@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu12@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa12@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 13: Cha Cha (4/4)
// instr    strt    dur    amp
gBD13@global:i = ftgen(0, 0, -20, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, -1, 5, -1, -1)

gBo313@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 109, 4, 1, 1, 109, 4.5, 1, 1, -1, 5, -1, -1)

gCo13@global:i = ftgen(0, 0, -28, -2, 111, 1, 1, 1, 111, 2, 1, 1, 111, 3, 0.5, 1, 111, 3.5, 0.5, 1, 111, 4, 1, 1, 111, 5, 1, 1, -1, 5, -1, -1)

gGu13@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu13@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa13@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 14: Beguine (4/4)
// instr    strt    dur    amp
gBD14@global:i = ftgen(0, 0, -20, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, -1, 5, -1, -1)

gCy214@global:i = ftgen(0, 0, -12, -2, 0, 1, 1, 1, 106, 1.5, 1, 1, -1, 5, -1, -1)

gBo114@global:i = ftgen(0, 0, -24, -2, 0, 1, 1, 1, 107, 1.5, 1, 1, 107, 2.5, 1, 1, 107, 3.5, 1, 1, 107, 4.5, 1, 1, -1, 5, -1, -1)

gBo214@global:i = ftgen(0, 0, -20, -2, 108, 1, 1, 1, 108, 3, 1, 1, 108, 4, 1, 1, 108, 5, 1, 1, -1, 5, -1, -1)

gBo314@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 109, 4, 0.5, 1, 109, 4.5, 0.5, 1, -1, 5, -1, -1)

gGu14@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu14@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa14@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 15: Habanera (4/4)
// instr    strt    dur    amp
gBD15@global:i = ftgen(0, 0, -20, -2, 101, 1, 1, 1, 101, 2.5, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, -1, 5, -1, -1)

gCy215@global:i = ftgen(0, 0, -12, -2, 106, 1, 1, 1, 106, 5, 1, 1, -1, 5, -1, -1)

gGu15@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu15@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa15@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 16: Slow Rock (4/4)
// instr    strt    dur    amp
gBD16@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2.667, 0.333, 1, 101, 3, 1, 1, 101, 4.667, 0.333, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gRS16@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 104, 2, 1, 1, 104, 4, 1, 1, -1, 5, -1, -1)

gCy216@global:i = ftgen(0, 0, -12, -2, 106, 1, 1, 1, 106, 5, 1, 1, -1, 5, -1, -1)

gGu16@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu16@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa16@global:i = ftgen(0, 0, -(14 * 4), -2, 115, 1, 0.3, 1, 115, 1.333, 0.3, 1, 115, 1.667, 0.3, 1, 115, 2, 0.3, 1, 115, 2.333, 0.3, 1, 115, 2.667, 0.3, 1, 115, 3, 0.3, 1, 115, 3.333, 0.3, 1, 115, 3.667, 0.3, 1, 115, 4, 0.3, 1, 115, 4.333, 0.3, 1, 115, 4.667, 0.3, 1, 115, 5, 0.3, 1, -1, 5, -1, -1)

// 17: Rock 3 (4/4)
// instr    strt    dur    amp
gBD17@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2.5, 0.5, 1, 101, 3, 1, 1, 101, 4.5, 0.5, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gSn117@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 102, 2, 1, 1, 102, 3.5, 1, 1, -1, 5, -1, -1)

gGu17@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu17@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa17@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 18: Rock 4 (4/4)
// instr    strt    dur    amp
gBD18@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 4, 0.5, 1, 101, 4.5, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gSn118@global:i = ftgen(0, 0, -16, -2, 0, 1, 1, 1, 102, 2, 1, 1, 102, 3.5, 1, 1, -1, 5, -1, -1)

gSn218@global:i = ftgen(0, 0, -12, -2, 0, 1, 1, 1, 103, 2.75, 1, 1, -1, 5, -1, -1)

gGu18@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu18@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa18@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)

// 19: March 6/8 (4/4)
// instr    strt    dur    amp
gBD19@global:i = ftgen(0, 0, -24, -2, 101, 1, 1, 1, 101, 2, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gCy119@global:i = ftgen(0, 0, -40, -2, 105, 1, 0.3, 1, 105, 1.667, 0.3, 1, 105, 2, 0.3, 1, 105, 2.667, 0.3, 1, 105, 3, 0.3, 1, 105, 3.667, 0.3, 1, 105, 4, 0.3, 1, 105, 4.667, 0.3, 1, 105, 5, 0.3, 1, -1, 5, -1, -1)

gGu19@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.667, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.667, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu19@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

// 20: Latin Swing (4/4)
// instr    strt    dur    amp
gBD20@global:i = ftgen(0, 0, -20, -2, 101, 1, 1, 1, 101, 3, 1, 1, 101, 4, 1, 1, 101, 5, 1, 1, -1, 5, -1, -1)

gCy120@global:i = ftgen(0, 0, -32, -2, 105, 1, 0.3, 1, 105, 2, 0.3, 1, 105, 2.75, 0.3, 1, 105, 3, 0.3, 1, 105, 4, 0.3, 1, 105, 4.75, 0.3, 1, 105, 5, 0.3, 1, -1, 5, -1, -1)

gBo120@global:i = ftgen(0, 0, -12, -2, 0, 1, 0.3, 1, 107, 2, 0.3, 1, -1, 5, -1, -1)

gBo320@global:i = ftgen(0, 0, -16, -2, 0, 1, 0.5, 1, 109, 4, 0.5, 1, 109, 4.75, 0.25, 1, -1, 5, -1, -1)

gGu20@global:i = ftgen(0, 0, -32, -2, 112, 1, 1, 0.7, 112, 2, 0.125, 1, 112, 2.5, 0.125, 1, 112, 3, 1, 0.7, 112, 4, 0.125, 1, 112, 4.5, 0.125, 1, 112, 5, 1, 0.7, -1, 5, -1, -1)

gQu20@global:i = ftgen(0, 0, -12, -2, 0, 1, 0, 1, 114, 4, 1, 1, -1, 5, -1, -1)

gTa20@global:i = ftgen(0, 0, -40, -2, 115, 1, 0.5, 1, 115, 1.5, 0.5, 1, 115, 2, 0.5, 1, 115, 2.5, 0.5, 1, 115, 3, 0.5, 1, 115, 3.5, 0.5, 1, 115, 4, 0.5, 1, 115, 4.5, 0.5, 1, 115, 5, 0.5, 1, -1, 5, -1, -1)
instr 1999                      // the end
  event_i "e", 0, 30
endin

instr 1                         // read widgets
  gtempo@global:k init 115      // Tempo, 40 to 480

  // volume controls
  gbassdrum@global:k init 0.6   // Bass drum, 0 to 1
  gsnare1@global:k init 0.6     // Snare 1, 0 to 1
  gsnare2@global:k init 0.6     // Snare 2, 0 to 1
  grimshot@global:k init 0.6    // Rimshot, 0 to 1
  gcymbal1@global:k init 0.6    // Cymbal 1, 0 to 1
  gcymbal2@global:k init 0.6    // Cymbal 2, 0 to 1
  gbongo1@global:k init 0.6     // Bongo 1, 0 to 1
  gbongo2@global:k init 0.6     // Bongo 2, 0 to 1
  gbongo3@global:k init 0.6     // Bongo 3, 0 to 1
  gclaves@global:k init 0.6     // Claves, 0 to 1
  gcowbell@global:k init 0.6    // Cowbell, 0 to 1
  gguiro@global:k init 0.6      // Guiro, 0 to 1
  gmaracas@global:k init 0.6    // Maracas, 0 to 1
  gquijada@global:k init 0.6    // Quijada, 0 to 1
  gtambourine@global:k init 0.6 // Tambourine, 0 to 1

  // mute switches
  gmute1@global:k init 0        // Mutes: 1
  gmute2@global:k init 0        // Mutes: 2
  gmute3@global:k init 0        // Mutes: 3
  gmute4@global:k init 0        // Mutes: 4
  gmute5@global:k init 0        // Mutes: 5
  gmute6@global:k init 0        // Mutes: 6
  gmute7@global:k init 0        // Mutes: 7
  gmute8@global:k init 0        // Mutes: 8
  gmute9@global:k init 0        // Mutes: 9
  gmute10@global:k init 0       // Mutes: 10
  gmute11@global:k init 0       // Mutes: 11
  gmute12@global:k init 0       // Mutes: 12
  gmute13@global:k init 0       // Mutes: 13
  gmute14@global:k init 0       // Mutes: 14
  gmute15@global:k init 0       // Mutes: 15

  // solo switches
  gsolo1@global:k init 0        // Solos: 1
  gsolo2@global:k init 0        // Solos: 2
  gsolo3@global:k init 0        // Solos: 3
  gsolo4@global:k init 0        // Solos: 4
  gsolo5@global:k init 0        // Solos: 5
  gsolo6@global:k init 0        // Solos: 6
  gsolo7@global:k init 0        // Solos: 7
  gsolo8@global:k init 0        // Solos: 8
  gsolo9@global:k init 0        // Solos: 9
  gsolo10@global:k init 0       // Solos: 10
  gsolo11@global:k init 0       // Solos: 11
  gsolo12@global:k init 0       // Solos: 12
  gsolo13@global:k init 0       // Solos: 13
  gsolo14@global:k init 0       // Solos: 14
  gsolo15@global:k init 0       // Solos: 15

  // add up all solo switch values (if greater than '1' then a solo button must be active)
  SoloSum:k = gsolo1 + gsolo2 + gsolo3 + gsolo4 + gsolo5 + gsolo6 + gsolo7 + gsolo8 + gsolo9 + gsolo10 + gsolo11 + gsolo12 + gsolo13 + gsolo14 + gsolo15

  // macro in which the play/don't play status for each instrument is defined

  // expand macro for each instrument
  if gsolo1 == 1 then
  gstatus1@global:k = 1
  elseif SoloSum > 0 then
  gstatus1 = 0
  else
  gstatus1 = (1 - gmute1)
  endif
  if gsolo2 == 1 then
  gstatus2@global:k = 1
  elseif SoloSum > 0 then
  gstatus2 = 0
  else
  gstatus2 = (1 - gmute2)
  endif
  if gsolo3 == 1 then
  gstatus3@global:k = 1
  elseif SoloSum > 0 then
  gstatus3 = 0
  else
  gstatus3 = (1 - gmute3)
  endif
  if gsolo4 == 1 then
  gstatus4@global:k = 1
  elseif SoloSum > 0 then
  gstatus4 = 0
  else
  gstatus4 = (1 - gmute4)
  endif
  if gsolo5 == 1 then
  gstatus5@global:k = 1
  elseif SoloSum > 0 then
  gstatus5 = 0
  else
  gstatus5 = (1 - gmute5)
  endif
  if gsolo6 == 1 then
  gstatus6@global:k = 1
  elseif SoloSum > 0 then
  gstatus6 = 0
  else
  gstatus6 = (1 - gmute6)
  endif
  if gsolo7 == 1 then
  gstatus7@global:k = 1
  elseif SoloSum > 0 then
  gstatus7 = 0
  else
  gstatus7 = (1 - gmute7)
  endif
  if gsolo8 == 1 then
  gstatus8@global:k = 1
  elseif SoloSum > 0 then
  gstatus8 = 0
  else
  gstatus8 = (1 - gmute8)
  endif
  if gsolo9 == 1 then
  gstatus9@global:k = 1
  elseif SoloSum > 0 then
  gstatus9 = 0
  else
  gstatus9 = (1 - gmute9)
  endif
  if gsolo10 == 1 then
  gstatus10@global:k = 1
  elseif SoloSum > 0 then
  gstatus10 = 0
  else
  gstatus10 = (1 - gmute10)
  endif
  if gsolo11 == 1 then
  gstatus11@global:k = 1
  elseif SoloSum > 0 then
  gstatus11 = 0
  else
  gstatus11 = (1 - gmute11)
  endif
  if gsolo12 == 1 then
  gstatus12@global:k = 1
  elseif SoloSum > 0 then
  gstatus12 = 0
  else
  gstatus12 = (1 - gmute12)
  endif
  if gsolo13 == 1 then
  gstatus13@global:k = 1
  elseif SoloSum > 0 then
  gstatus13 = 0
  else
  gstatus13 = (1 - gmute13)
  endif
  if gsolo14 == 1 then
  gstatus14@global:k = 1
  elseif SoloSum > 0 then
  gstatus14 = 0
  else
  gstatus14 = (1 - gmute14)
  endif
  if gsolo15 == 1 then
  gstatus15@global:k = 1
  elseif SoloSum > 0 then
  gstatus15 = 0
  else
  gstatus15 = (1 - gmute15)
  endif

  // rhythm buttons
  gbut1@global:k init 0         // Buttons: 1
  gbut2@global:k init 1         // Buttons: 2
  gbut3@global:k init 0         // Buttons: 3
  gbut4@global:k init 0         // Buttons: 4
  gbut5@global:k init 0         // Buttons: 5
  gbut6@global:k init 0         // Buttons: 6
  gbut7@global:k init 0         // Buttons: 7
  gbut8@global:k init 0         // Buttons: 8
  gbut9@global:k init 0         // Buttons: 9
  gbut10@global:k init 0        // Buttons: 10

  // derive a value for upper/lower row by using the two switches (r1 and r2) as radio buttons
  gUpperLower@global:k init 1   // Upper row 1 or lower row 2, 1 to 2

  // miscellaneos controls
  gvolume@global:k init 0.4     // Volume, 0 to 1
  gdist@global:k init 0         // Distortion, 0 to 1
  gcomp@global:k init 0         // Compressor
  gfold@global:k = 0            // Fold, 0 to 1
  gOnOff@global:k init 1        // On
  gcutup@global:k init 0        // Cut up

  trig1:k = trigger(gOnOff, 0.5, 0) // if on/off switch is turned 'on' generate a '1'
  trig2:k = trigger(gcutup, 0.5, 0) // if 'Mash' button is turned 'on' generate a '1'

  schedkwhen trig1 + trig2, 0, 0, 3, 0, -1 // start rhythm generater instrument (with a held note) whenever either the on/off or the 'Mash' button are turned on.

  schedkwhen trig2, 0, 0, 199, 0, -1 // start bbcut instrument if Mash button is turned on.
endin

instr 2                         // read MIDI and trigger notes
  num:i = p4                    // read in MIDI note number
  idb:i = -30 + p5 * (0 - (-30)) / 127 // read in MIDI note velocity (will be used as a decibel value)
  iinstr:i = wrap:i(num, 0, 15) // map MIDI note numbers (range: 0 - 127) to drum sound number (0 - 14)
  if iinstr == 11 then          // if this is instr 11 (guiro). i.e. sustains and responds to midi note release...
  event_i "i", 101 + iinstr, 0, 3600, ampdbfs(idb) // CALL guiro INSTRUMENT AND SEND AMPLITUDE VALUE AS p4
  rel:k = release()             // sense not release
  if rel == 1 then              // if this note is released...
  turnoff2 101 + iinstr, 0, 1   // ...turn off the subinstrumet
  endif
  else                          // otherwise (any instrument besides the guiro) i.e. no sustain and no midi release
  event_i "i", 101 + iinstr, 0, 0.956, ampdbfs(idb) // call the relevant instrument and send amplitude value as p4
  endif
endin

instr 3                         // rhythm sequencer instrument
  if gOnOff == 0 then           // if on/off switch is off...
  turnoff                       // turnoff this instrument
  endif

  if i(gcutup) == 1 then        // start bbcut instr when sequencer is started (if Mash button is on)
  event_i "i", 199, 0, -1
  endif

  BPS:k = gtempo / 60           // derive beats-per-second

  if gcutup == 1 then           // while bbcut is active...
  trig:k = changed(gtempo)      // sense for changes in the tempo button
  if trig == 1 then             // if the tempo has changed...
  reinit RESTART_PHASORS        // restart the rhythm sequencer phasors
  event "i", 199, 0, -1         // restart bbcut instrument
  endif
RESTART_PHASORS:
  endif
  phase3:k = phasor:k(BPS / 3)  // 3/4 phasor (range 0 - 1)
  phase3 = phase3 * 3           // reScale to the range 0 - 3
  phase4:k = phasor:k(BPS / 4)  // 4/4 phasor (range 0 - 1)
  phase4 = phase4 * 4           // reScale tot he range 0 - 4
  rireturn

  phase:k = phase4              // default phase mode (4/4)

  // lower buttons always take precedence so start with higher button in 'if' interrogations
  if gbut10 == 1 then
  phase = phase4
  endif
  if gbut9 == 1 then
  phase = phase4
  endif
  if gbut8 == 1 then
  phase = phase4
  endif
  if gbut7 == 1 then
  phase = phase4
  endif
  if gbut6 == 1 then
  phase = phase4
  endif
  if gbut5 == 1 then
  phase = phase4
  endif
  if gbut4 == 1 then
  phase = phase4
  endif
  if gbut3 == 1 then
  phase = phase4
  endif
  if gbut2 == 1 then
  phase = phase4
  endif
  if gbut1 == 1 then
  phase = phase3
  endif

  // initialise the p fields (timedseqs p-field outputs are also input variables)
  pBD_1:k init 0
  pBD_2:k init 0
  pBD_3:k init 0
  pBD_4:k init 0

  pSn1_1:k init 0
  pSn1_2:k init 0
  pSn1_3:k init 0
  pSn1_4:k init 0

  pSn2_1:k init 0
  pSn2_2:k init 0
  pSn2_3:k init 0
  pSn2_4:k init 0

  pRS_1:k init 0
  pRS_2:k init 0
  pRS_3:k init 0
  pRS_4:k init 0

  pCy1_1:k init 0
  pCy1_2:k init 0
  pCy1_3:k init 0
  pCy1_4:k init 0

  pCy2_1:k init 0
  pCy2_2:k init 0
  pCy2_3:k init 0
  pCy2_4:k init 0

  pBo1_1:k init 0
  pBo1_2:k init 0
  pBo1_3:k init 0
  pBo1_4:k init 0

  pBo2_1:k init 0
  pBo2_2:k init 0
  pBo2_3:k init 0
  pBo2_4:k init 0

  pBo3_1:k init 0
  pBo3_2:k init 0
  pBo3_3:k init 0
  pBo3_4:k init 0

  pCl_1:k init 0
  pCl_2:k init 0
  pCl_3:k init 0
  pCl_4:k init 0

  pCo_1:k init 0
  pCo_2:k init 0
  pCo_3:k init 0
  pCo_4:k init 0

  pGu_1:k init 0
  pGu_2:k init 0
  pGu_3:k init 0
  pGu_4:k init 0

  pMa_1:k init 0
  pMa_2:k init 0
  pMa_3:k init 0
  pMa_4:k init 0

  pQu_1:k init 0
  pQu_2:k init 0
  pQu_3:k init 0
  pQu_4:k init 0

  pTa_1:k init 0
  pTa_2:k init 0
  pTa_3:k init 0
  pTa_4:k init 0

  // initialise note triggers
  triggerBD:k = 0
  triggerSn1:k = 0
  triggerSn2:k = 0
  triggerRS:k = 0
  triggerCy1:k = 0
  triggerCy2:k = 0
  triggerBo1:k = 0
  triggerBo2:k = 0
  triggerBo3:k = 0
  triggerCo:k = 0
  triggerCl:k = 0
  triggerMa:k = 0
  triggerGu:k = 0
  triggerQu:k = 0
  triggerTa:k = 0

  mintim:k init 0.01            // minimum allowed time between note triggering (to prevent erroneous double triggerings)

  // macro within which an instrument is scanned

  // read instrument rhythm tables
  if gUpperLower == 1 then      // upper rhythm selected

  if gbut1 == 1 then            // waltz
  ktrigger:k = timedseq(phase + 0.99, gBD01, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn201, pSn2_1, pSn2_2, pSn2_3, pSn2_4)
  triggerSn2 = triggerSn2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy201, pCy2_1, pCy2_2, pCy2_3, pCy2_4)
  triggerCy2 = triggerCy2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu01, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu01, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa01, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut2 == 1 then            // samba
  ktrigger = timedseq(phase + 0.99, gBD02, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo302, pBo3_1, pBo3_2, pBo3_3, pBo3_4)
  triggerBo3 = triggerBo3 + ktrigger
  ktrigger = timedseq(phase + 0.99, gCo02, pCo_1, pCo_2, pCo_3, pCo_4)
  triggerCo = triggerCo + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu02, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu02, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa02, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut3 == 1 then            // mambo
  ktrigger = timedseq(phase + 0.99, gBD03, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo303, pBo3_1, pBo3_2, pBo3_3, pBo3_4)
  triggerBo3 = triggerBo3 + ktrigger
  ktrigger = timedseq(phase + 0.99, gCo03, pCo_1, pCo_2, pCo_3, pCo_4)
  triggerCo = triggerCo + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu03, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu03, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa03, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut4 == 1 then            // rumba
  ktrigger = timedseq(phase + 0.99, gBD04, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy104, pCy1_1, pCy1_2, pCy1_3, pCy1_4)
  triggerCy1 = triggerCy1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo104, pBo1_1, pBo1_2, pBo1_3, pBo1_4)
  triggerBo1 = triggerBo1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo204, pBo2_1, pBo2_2, pBo2_3, pBo2_4)
  triggerBo2 = triggerBo2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo304, pBo3_1, pBo3_2, pBo3_3, pBo3_4)
  triggerBo3 = triggerBo3 + ktrigger
  ktrigger = timedseq(phase + 0.99, gCl04, pCl_1, pCl_2, pCl_3, pCl_4)
  triggerCl = triggerCl + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu04, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu04, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa04, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut5 == 1 then            // tango
  ktrigger = timedseq(phase + 0.99, gBD05, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy205, pCy2_1, pCy2_2, pCy2_3, pCy2_4)
  triggerCy2 = triggerCy2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu04, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu04, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa05, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut6 == 1 then            // bossanova
  ktrigger = timedseq(phase + 0.99, gBD06, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gRS06, pRS_1, pRS_2, pRS_3, pRS_4)
  triggerRS = triggerRS + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu06, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu06, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa06, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut7 == 1 then            // rock 1
  ktrigger = timedseq(phase + 0.99, gBD07, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn107, pSn1_1, pSn1_2, pSn1_3, pSn1_4)
  triggerSn1 = triggerSn1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn207, pSn2_1, pSn2_2, pSn2_3, pSn2_4)
  triggerSn2 = triggerSn2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gMa08, pMa_1, pMa_2, pMa_3, pMa_4)
  triggerMa = triggerMa + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu07, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu07, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa07, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut8 == 1 then            // rock 2
  ktrigger = timedseq(phase + 0.99, gBD08, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn108, pSn1_1, pSn1_2, pSn1_3, pSn1_4)
  triggerSn1 = triggerSn1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn208, pSn2_1, pSn2_2, pSn2_3, pSn2_4)
  triggerSn2 = triggerSn2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gMa08, pMa_1, pMa_2, pMa_3, pMa_4)
  triggerMa = triggerMa + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu08, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu08, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa08, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut9 == 1 then            // march 2/4
  ktrigger = timedseq(phase + 0.99, gBD09, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn209, pSn2_1, pSn2_2, pSn2_3, pSn2_4)
  triggerSn2 = triggerSn2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gMa09, pMa_1, pMa_2, pMa_3, pMa_4)
  triggerMa = triggerMa + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu09, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu09, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  endif

  if gbut10 == 1 then           // swing
  ktrigger = timedseq(phase + 0.99, gBD10, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy110, pCy1_1, pCy1_2, pCy1_3, pCy1_4)
  triggerCy1 = triggerCy1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu10, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu10, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  endif

  // start of bar green led indicator
  ktrigger = trigger(phase, 0.01, 0) // indicator trigger
  schedkwhen ktrigger, 0, 0, 150, 0, 0 // call indicator 'on' instrument (which then calls indicator off instrument)

  else                          // lower rhythm selected

  if gbut1 == 1 then            // jazz waltz
  ktrigger = timedseq(phase + 0.99, gBD11, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn211, pSn2_1, pSn2_2, pSn2_3, pSn2_4)
  triggerSn2 = triggerSn2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy211, pCy2_1, pCy2_2, pCy2_3, pCy2_4)
  triggerCy2 = triggerCy2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu11, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu11, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa11, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut2 == 1 then            // meringue
  ktrigger = timedseq(phase + 0.99, gBD12, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo312, pBo3_1, pBo3_2, pBo3_3, pBo3_4)
  triggerBo3 = triggerBo3 + ktrigger
  ktrigger = timedseq(phase + 0.99, gCo12, pCo_1, pCo_2, pCo_3, pCo_4)
  triggerCo = triggerCo + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu12, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu12, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa12, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut3 == 1 then            // cha cha
  ktrigger = timedseq(phase + 0.99, gBD13, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo313, pBo3_1, pBo3_2, pBo3_3, pBo3_4)
  triggerBo3 = triggerBo3 + ktrigger
  ktrigger = timedseq(phase + 0.99, gCo13, pCo_1, pCo_2, pCo_3, pCo_4)
  triggerCo = triggerCo + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu13, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu13, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa13, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut4 == 1 then            // beguine
  ktrigger = timedseq(phase + 0.99, gBD14, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy214, pCy2_1, pCy2_2, pCy2_3, pCy2_4)
  triggerCy2 = triggerCy2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo114, pBo1_1, pBo1_2, pBo1_3, pBo1_4)
  triggerBo1 = triggerBo1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo214, pBo2_1, pBo2_2, pBo2_3, pBo2_4)
  triggerBo2 = triggerBo2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo314, pBo3_1, pBo3_2, pBo3_3, pBo3_4)
  triggerBo3 = triggerBo3 + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu14, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu14, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa14, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut5 == 1 then            // habanera
  ktrigger = timedseq(phase + 0.99, gBD15, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy215, pCy2_1, pCy2_2, pCy2_3, pCy2_4)
  triggerCy2 = triggerCy2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu15, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu15, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa15, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut6 == 1 then            // slow rock
  ktrigger = timedseq(phase + 0.99, gBD16, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gRS16, pRS_1, pRS_2, pRS_3, pRS_4)
  triggerRS = triggerRS + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu16, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu16, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa16, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut7 == 1 then            // rock 3
  ktrigger = timedseq(phase + 0.99, gBD17, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn117, pSn1_1, pSn1_2, pSn1_3, pSn1_4)
  triggerSn1 = triggerSn1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu17, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu17, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa17, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut8 == 1 then            // rock 4
  ktrigger = timedseq(phase + 0.99, gBD18, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn118, pSn1_1, pSn1_2, pSn1_3, pSn1_4)
  triggerSn1 = triggerSn1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gSn218, pSn2_1, pSn2_2, pSn2_3, pSn2_4)
  triggerSn2 = triggerSn2 + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu18, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu18, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa18, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  if gbut9 == 1 then            // march 6/8
  ktrigger = timedseq(phase + 0.99, gBD19, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy119, pCy1_1, pCy1_2, pCy1_3, pCy1_4)
  triggerCy1 = triggerCy1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu19, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu19, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  endif

  if gbut10 == 1 then           // latin swing
  ktrigger = timedseq(phase + 0.99, gBD20, pBD_1, pBD_2, pBD_3, pBD_4)
  triggerBD = triggerBD + ktrigger
  ktrigger = timedseq(phase + 0.99, gCy120, pCy1_1, pCy1_2, pCy1_3, pCy1_4)
  triggerCy1 = triggerCy1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo120, pBo1_1, pBo1_2, pBo1_3, pBo1_4)
  triggerBo1 = triggerBo1 + ktrigger
  ktrigger = timedseq(phase + 0.99, gBo320, pBo3_1, pBo3_2, pBo3_3, pBo3_4)
  triggerBo3 = triggerBo3 + ktrigger
  ktrigger = timedseq(phase + 0.99, gGu20, pGu_1, pGu_2, pGu_3, pGu_4)
  triggerGu = triggerGu + ktrigger
  ktrigger = timedseq(phase + 0.99, gQu20, pQu_1, pQu_2, pQu_3, pQu_4)
  triggerQu = triggerQu + ktrigger
  ktrigger = timedseq(phase + 0.99, gTa20, pTa_1, pTa_2, pTa_3, pTa_4)
  triggerTa = triggerTa + ktrigger
  endif

  // start of bar red led indicator
  ktrigger = trigger(phase, 0.01, 0) // indicator trigger
  schedkwhen ktrigger, 0, 0, 160, 0, 0 // call indicator 'on' instrument (which then calls indicator off instrument)

  endif

  // play instruments according to triggers and p-fields read from the tables
  schedkwhen triggerBD * pBD_1 * gstatus1, mintim, 0, pBD_1, 0, 0.001, pBD_4
  schedkwhen triggerSn1 * pSn1_1 * gstatus2, mintim, 0, pSn1_1, 0, 0.001, pSn1_4
  schedkwhen triggerSn2 * pSn2_1 * gstatus3, mintim, 0, pSn2_1, 0, 0.001, pSn2_4
  schedkwhen triggerRS * pRS_1 * gstatus4, mintim, 0, pRS_1, 0, 0.001, pRS_4
  schedkwhen triggerCy1 * pCy1_1 * gstatus5, mintim, 0, pCy1_1, 0, 0.001, pCy1_4
  schedkwhen triggerCy2 * pCy2_1 * gstatus6, mintim, 0, pCy2_1, 0, 0.001, pCy2_4
  schedkwhen triggerBo1 * pBo1_1 * gstatus7, mintim, 0, pBo1_1, 0, 0.001, pBo1_4
  schedkwhen triggerBo2 * pBo2_1 * gstatus8, mintim, 0, pBo2_1, 0, 0.001, pBo2_4
  schedkwhen triggerBo3 * pBo3_1 * gstatus9, mintim, 0, pBo3_1, 0, 0.001, pBo3_4
  schedkwhen triggerCo * pCo_1 * gstatus10, mintim, 0, pCo_1, 0, 0.001, pCo_4
  schedkwhen triggerCl * pCl_1 * gstatus11, mintim, 0, pCl_1, 0, 0.001, pCl_4
  pGu_3 = limit:k(pGu_3 * (60 / gtempo), 0.04, 300) // duration of guiro read from table and is also dependent upon tempo
  schedkwhen triggerGu * pGu_1 * gstatus12, mintim, 0, pGu_1, 0, pGu_3, pGu_4
  schedkwhen triggerMa * pMa_1 * gstatus13, mintim, 0, pMa_1, 0, 0.001, pMa_4
  schedkwhen triggerQu * pQu_1 * gstatus14, mintim, 0, pQu_1, 0, 0.001, pQu_4
  schedkwhen triggerTa * pTa_1 * gstatus15, mintim, 0, pTa_1, 0, 0.001, pTa_4
endin

gFlashTime@global:i = 0.1

instr 101                       // Korg Minipops 7: Bass Drum
  // chnset    giOn,"Act1"                    ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act1"}}            ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act1"   // turn on active light when note starts, turn it off when note ends
  p3 = 0.437
  kactive:k = active:k(p1)      // turnoff older active notes
  // if kactive>1 then
  // turnoff
  // endif
  frq:i = 64                    // fundemantal pitch
  sig:a = mpulse(1, 0)          // generate a click impulse
  sig = reson(sig, frq, frq * 0.001, 2) // reson filter it
  sig = tone(sig, 500)          // lowpass filter it
  env:a = transeg:a(1, p3, -14, 0) // create an amplitude envelope
  sig = sig * env * 225 * p4 * i(gbassdrum) // scale signal
  gsend = gsend + sig           // add to accumulating global audio send variable
endin

instr 102                       // Korg Minipops 7: Snare 1
  // chnset    giOn,"Act2"                    ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act2"}}             ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act2"   // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)      // turnoff older overlapping notes
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.387

  // body of the sound (duration governed by p3)
  anoise:a = pinkish(1)         // generate some pink noise
  sig:a = reson(anoise, 6250, 9000, 1) // reson filter it
  env:a = transeg:a(1, p3, -5, 0) // create an amplitude envelope
  sig = sig * env
  sig = buthp(sig, 3000)

  // 'crack' at the beginning of the sound (duration governed by idur)
  dur:i = 0.006
  cps:a = transeg:a(800, dur, -4, 60) // pitch envelope
  strike:a = poscil:a(1, cps, gsine) // sine oscillator 'crack'
  env2:a = transeg:a(1, dur, -2, 0) // amplitude envelope
  strike = strike * env2        // apply amplitude envelope
  sig = ((strike * 0.7) + (sig * 2)) * p4 * i(gsnare1) // balance the two sound components and scale the sound mixture
  gsend = gsend + sig           // add to accumulating global audio send variable
endin

instr 103                       // Korg Minipops 7: Snare 2
  // chnset    giOn,"Act3"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act3"}}         ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act3"   // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.4

  anoise:a = pinkish(1)
  // asig    reson    anoise,5200,5000,1
  sig:a = butbp(anoise, 5000, 8000)
  env:a = transeg:a(1, p3, -8, 0)
  sig = sig * env * p4
  sig = buthp(sig, 3000)

  dur:i = 0.005
  cps:a = transeg:a(800, dur, -4, 200)
  strike:a = poscil:a(1, cps, gsine)
  env2:a = transeg:a(1, dur, -2, 0)
  strike = strike * env2
  sig = ((strike * 0.5) + (sig * 2.3)) * p4 * i(gsnare2)
  gsend = gsend + sig
endin

instr 104                       // Korg Minipops 7: Rimshot
  // chnset    giOn,"Act4"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act4"}}         ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act4"   // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.005
  cps:i = 1700
  env:a = expon:a(1, p3, 0.0001)
  iphs:i = 0.2
  sig:a = oscili:a(env, cps, gsine, iphs)
  sig2:a = reson(sig, cps, 1500, 2)
  sig = buthp(((sig2 * 0.4) + sig) * 0.3 * p4 * i(grimshot), 500)
  gsend = gsend + sig
endin

instr 105                       // Korg Minipops 7: Cymbal 1
  // chnset    giOn,"Act5"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act5"}}         ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act5"   // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.304
  env:a = transeg:a(1, p3, -2, 0)
  anoise:a = dust2:a(1, 30000)  // create noise signal
  icf:i = 6000
  sig1:a = reson(anoise * env, icf, icf * 0.7, 1)
  sig1 = butlp(sig1, 14000)
  sig2:a = buthp((sig1 + (anoise * 0.001)) * env, 6000)
  sig:a = sig2 * env * 0.5 * p4 * i(gcymbal1)
  gsend = gsend + sig
endin

instr 106                       // Korg Minipops 7: Cymbal 2
  // chnset    giOn,"Act6"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act6"}}         ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act6"   // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 1.404

  env:a = transeg:a(1, p3, -2, 0)
  anoise:a = dust2:a(1, 10000)
  icf:i = 5000
  sig:a = reson(anoise * env, icf, icf * 0.9, 1)
  sig = tone(sig, 12000)
  sig = buthp(sig * env, 6000)
  sig = sig * env

  dur:i = 0.004
  cps:a = transeg:a(1000, dur, -4, 400)
  strike:a = poscil:a(1, cps, gsine)
  env2:a = transeg:a(1, dur, -2, 0)
  strike = strike * env2

  sig = ((strike * 0.2) + (sig * 1.5)) * p4 * i(gcymbal2)
  gsend = gsend + sig
endin

instr 107                       // Minipops: Bongo 1
  // chnset    giOn,"Act7"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act7"}}         ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act7"   // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.2
  env:a = transeg:a(1, p3, 13, 0)
  sig:a = mpulse(1, 0)
  cps:i = 630                   // 588
  sig = reson(sig, cps, cps * 0.03, 2)
  sig = buthp(sig, 300)
  sig = butlp(sig, 8000)
  sig = sig * 4 * env * p4 * i(gbongo1)
  gsend = gsend + sig
endin

instr 108                       // Korg Minipops 7: Bongo 2
  // chnset    giOn,"Act8"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act8"}}         ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act8"   // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.3
  cps:k = expon:k(400, p3, 390) // bongo 2 freq. and that of claves (body) should correspond
  env:a = transeg:a(1, p3 - 0.005, 0, 0.1, 0.005, 0, 0)
  sig:a = mpulse(1, 0)
  sig = reson(sig, cps, cps * 0.03, 2)
  sig = tone(sig, 5000)
  sig = buthp(sig, 100)
  sig = sig * 4 * env * p4 * i(gbongo2)
  gsend = gsend + sig
endin

instr 109                       // Korg Minipops 7: Bongo 3
  // chnset    giOn,"Act9"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act9"}}         ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act9"   // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 1.229
  cps:i = 194                   // 187
  env:a = transeg:a(0, 0.001, -2, 1, p3 - 0.001, -2, 0)
  sig:a = mpulse(1, 0)
  kbw:k = linseg:k(0.05, 0.01, 0.008)
  sig = reson(sig, cps, cps * kbw, 2)
  sig = butlp(sig, 11000)
  sig = sig * 5 * env * p4 * i(gbongo3)
  gsend = gsend + sig
endin

instr 110                       // Korg Minipops 7: Claves
  // chnset    giOn,"Act10"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act10"}}        ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act10"  // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.186
  env:a = line:a(1, p3, 0)
  sig:a = mpulse(1, 0)
  cps1:i = 400                  // 410 ; body - ; bongo 2 freq. and that of claves (body) should correspond
  sig1:a = reson(sig, cps1, cps1 * 0.025, 2)
  cps2:i = 2180                 // strike
  sig2:a = reson(sig, cps2, cps2 * 0.03, 2)
  sig = (sig1 + (sig2 * 1.3)) * 3.2 * env * p4 * i(gclaves)
  gsend = gsend + sig
endin

instr 111                       // Korg Minipops 7: Cowbell
  // chnset    giOn,"Act11"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act11"}}        ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act11"  // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.3
  env:a = line:a(1, p3, 0)
  strike:a = mpulse(1, 0)
  cps1:i = 850
  sig1:a = reson(strike, cps1, cps1 * 0.007, 2) // low (body)
  cps2:i = 4707
  sig2:a = reson(strike, cps2, cps2 * 0.03, 2) // high (strike)
  mix:a = sig1 + (sig2 * 0.8)
  mix = buthp(mix, 100)
  sig:a = mix * env * p4 * i(gcowbell) * 3
  gsend = gsend + sig
endin

instr 112                       // Korg Minipops 7: Guiro
  // chnset    giOn,"Act12"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act12"}}        ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act12"  // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  dur:i = (p3=3600 ? 0.256 : p3 * 0.9)
  cps:k = transeg:k(66, dur, 2, 77)
  sig:a = vco2(0.1, cps, 6)     // ,0.0005
  icf:i = 2000
  sig = reson(sig, 4300, 3000, 1)
  sig = buthp(sig, 1000)
  env:a = linseg:a(0, 0.001, 1, p3 - 0.111, 0.6, 0.1, 1, 0.01, 0)
  sig = sig * 0.012 * env * i(gguiro) * p4
  gsend = gsend + sig
endin

instr 113                       // Korg Minipops 7: Maracas
  // chnset    giOn,"Act13"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act13"}}        ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act13"  // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.05
  sig:a = noise(1, 0.04)
  icf:i = 5000
  sig = reson(sig, 9000, 4000, 2)
  sig = buthp(sig, 2000)
  env:a = transeg:a(1, p3, -4, 0)
  sig = sig * env * 0.35 * p4 * i(gmaracas)
  gsend = gsend + sig
endin

instr 114                       // Korg Minipops 7: Quijada
  // chnset    giOn,"Act14"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act14"}}        ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act14"  // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.817

  dur1:i = 0.817
  pulse1:a = mpulse(1, 1 / 22.7272)
  env1:k = transeg:k(0.8, 0.05, 1, 1, dur1 - 0.05, -6, 0)
  pulse1 = reson(pulse1, 2727, 400, 1)

  dur2:i = 0.32
  pulse2:a = mpulse(1, 1 / 13.1579)
  env2:k = transeg:k(0.8, 0.05, 1, 1, dur2 - 0.05, -6, 0)
  pulse2 = reson(pulse2, 2727, 400, 1)

  mix:a = ((pulse1 * env1 * 4) + (pulse2 * env2 * 4)) * i(gquijada) * p4
  sig:a = buthp(mix, 550)
  gsend = gsend + sig
endin

instr 115                       // Korg Minipops 7: Tambourine
  // chnset    giOn,"Act15"                ; turn instrument indicator on
  // scoreline_i    {{ i 201 0.1 0 "Act15"}}        ; call instrument to turn off indicator after a short delay
  xtratim gFlashTime
  krelease:k = release()        // sense release of this note ('1' when released, otherwise zero)
  chnset 1 - krelease, "Act15"  // turn on active light when note starts, turn it off when note ends
  kactive:k = active:k(p1)
  // if kactive>1 then
  // turnoff
  // endif
  p3 = 0.271
  env:a = transeg:a(1, p3, -8, 0)
  // aenv    linseg    1, 0.02, 1, 0.01, 0.4, p3-0.02-0.01, 0
  anoise:a = noise(1, 0)
  sig:a = reson(anoise * env, 4600, 100, 2)
  sig = buthp(sig + (anoise * 0.1 * env), 7000)
  sig = reson(sig, 9000, 3000, 1)
  sig = sig * env * 1.5 * i(gtambourine) * p4
  gsend = gsend + sig
endin

instr 150                       // green indicator on
  chnset giOn, "Indic1"
  event_i "i", p1 + 1, 0.1, 0
endin

instr 151                       // green indicator off
  chnset gOff, "Indic1"
endin

instr 160                       // green indicator on
  chnset giOn, "Indic2"
  event_i "i", p1 + 1, 0.1, 0
endin

instr 161                       // green indicator off
  chnset gOff, "Indic2"
endin

instr 199
  if gcutup == 0 then           // if 'mash' button is off...
  turnoff                       // ...turn this instrument off
  endif

  // input parameters for bbcut
  // ; << 4/4 >>
  subdiv:i = 8
  barlen:i = 2
  phrase:i = 8
  repeats:i = 2
  stutspd:i = 4
  stutchnc:i = 1

  // ; << 12/8 >>
  // isubdiv        =    12
  // ibarlen        =    4
  // iphrase        =    4
  // irepeats       =    3
  // istutspd       =    3
  // istutchnc      =    1

  sig:a = bbcutm(gsend, i(gtempo) / 60, subdiv, barlen, phrase, repeats, stutspd, stutchnc)
  gsend = gsend + sig

  if gOnOff == 0 then           // if main on/off button is turned off...
  turnoff                       // ... turn this instrument off too
  endif
endin

instr 200                       // output
  kon:k = 1
  off:k = 0

  porttime:k = linseg:k(0, 0.001, 0.05)

  gsend = gsend * 3

  trig:k = changed(gdist)
  if trig == 1 then
  reinit RESTART_DIST
  endif
RESTART_DIST:
  if i(gdist) > 0 then
  chnset giOn, "DistOn"
  else
  chnset gOff, "DistOn"
  endif
  if gdist > 0 then
  gsend = clip(gsend, 0, 1 - (i(gdist) * 0.99))
  rireturn
  gsend = dam(gsend, 0.25, 1, 1.35, 0.01, 0.01) // compress the signal (whenever distortion is on)
  endif
  // thr  rat1 rat2 tim1  tim2

  // foldover effect (downsampling)
  if gfold > 0 then
  chnset kon, "FoldOn"
  else
  chnset off, "FoldOn"
  endif
  gfold = portk(gfold, porttime)
  if gfold > 0 then
  gsend = fold(gsend, 1 + (gfold * 300))
  endif
  trig = changed(gfold)

  gsend = tone(gsend, 10000)    // cut high frequencies
  gsend = atone(gsend, 100)     // cut low frequencies

  gsend = gsend * gvolume

  outs gsend * 1.8, gsend * 1.8
  clear gsend
endin

instr 201
  Sname:S = p4
  chnset gOff, Sname
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1    0 24  // the panel
i 200  0 24  // output
</CsScore>
</CsoundSynthesizer>
