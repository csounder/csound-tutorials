<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-partials-as-bells-modern.csd: Every Peak a Bell
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gS_ats@global:S = "fox.ats"
gDur@global:i = ATSinfo(gS_ats, 7) // duration
gLowPart@global:i = 5         // lowest partial used
gHighPart@global:i = 90       // highest partial used
gOffset@global:i = 2          // increment
gkPartMaxAmps@global:k[] init gHighPart + 1

instr partial_arp
  p3 = gDur * 5               // five times slower ;time stretch
  Cnt:i = gLowPart
  while Cnt <= gHighPart do
  // check maximum in each partial and write in array
  schedule "check_max", 0, 1, Cnt
  // call instr to play a note if threshold is crossed
  schedule "p_trigger", 0, p3, Cnt
  Cnt += gOffset
  od
  // create time pointer for all instances of p_trigger
  gTime@global:k = line:k(0, p3, gDur)
endin

instr check_max
  MaxAmp:k, Tim:k init 0
  while Tim < gDur do
  kFq:k, Amp:k ATSread Tim, gS_ats, p4
  MaxAmp = Amp > MaxAmp ? Amp : MaxAmp
  Tim += ksmps / sr
  od
  gkPartMaxAmps[p4] = dbamp(MaxAmp)
  turnoff
endin

instr p_trigger
  dBdiff:i = 2
  kMax:k = gkPartMaxAmps[p4]  // get max of this partial (dB)
  PrevAmp:k init 0
  State:k init 0              // 0=below, 1=above thresh
  kFq:k, Amp:k ATSread gTime, gS_ats, p4
  if Amp > PrevAmp && dbamp(Amp) > kMax - dBdiff && State == 0 then
  event "i", "pling", 0, p3 * 2, kFq, Amp
  State = 1
  elseif Amp < PrevAmp && dbamp(Amp) < kMax - dBdiff && State == 1 then
  State = 0
  endif
  PrevAmp = Amp
endin

instr pling
  Imp:a = mpulse(p5 * 3, p3)
  Filt:a = mode(Imp, p4, 1 / p5 * 50)
  outall Filt
endin
</CsInstruments>
<CsScore>
i "partial_arp" 0 1
e 20
</CsScore>
</CsoundSynthesizer>
