<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-bellpanner-modern.csd: Bell Panner
// Brandon Bell. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// BellPanner
// Adapted by
// Brandon Bell
// 6/26/12

gtype@global:k init 0                    // type
gpan@global:k init 0.5                   // k Pan
seed 0
instr 1999                               // the end
  event_i "e", 0, 30
endin

instr 10
  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 1, 0, 31536000
  endif
endin

instr 1

  inL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  inR:a = inL
  ins:a = inL + inR

  // kType port gkType, .01
  // kPos  port gkPos, .01

  kpan:k = port(gpan, 0.01)
  // kpan = .5

  // square root panning

  panl1:k = sqrt(kpan)
  panr1:k = sqrt(1 - kpan)

  // sine panning

  angle:k = kpan * 3.14159265359 * 0.5
  panl2:k = sin(angle)
  panr2:k = cos(angle)

  // gogins

  angle2:k = (kpan - 0.5) * 3.14159265359
  panl3:k = sqrt(2.0) / 2.0 * (cos(angle2) + sin(angle2))
  panr3:k = sqrt(2.0) / 2.0 * (cos(angle2) - sin(angle2))

  if (gtype == 0) then

  outR:a = ins * panl1
  outL:a = ins * panr1

  elseif (gtype == 1) then

  outR = ins * panl2
  outL = ins * panr2

  elseif (gtype == 2) then

  outR = ins * panl3
  outL = ins * panr3

  endif

  outL = dcblock2(outL)
  outR = dcblock2(outR)
  outs outL * 0.61, outR * 0.61

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 10   0 40
</CsScore>
</CsoundSynthesizer>
