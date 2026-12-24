<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-sig-looper-modern.csd: A Looper with a Crossfade
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 524288, 7, 0, 524288, 0)  // enough space for 11 secs
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 100, 1, 0, 0, 412, 0)

opcode SigSample(ain:a, pit:k, ktr:k, ifn:i, ic:i):a
  setksmps 1
  ap:a init 0
  kp:k init 0
  cnt:k init 0
  fad:k init 0
  ini:k init 0
  // sig, pitch, trigger, ftable, dur, crossfd
  cft:i = ic * sr                        // crossfade samples
  len:i = ftlen(ifn)                     // end point
  ap = kp
  if ktr >= 1 then                       // recording block
  if ini == 0 then
  kp = 0
  ini = 1
  cnt = 0
  fad = 1
  endif
  tablew ain, ap, ifn, 0, 0, 1
  kp = kp + 1
  if kp >= len then
  end:k = len
  else
  end = kp
  endif
  endif

  if ktr < 1 then
  ini = 0
  if fad == 1 then                       // crossfade block
  if cnt < cft then
  kfd:k = cnt / cft
  as:a = table:a(ap - end, ifn, 0, 0, 1)
  tablew ain * (1 - kfd) + as * kfd, ap - end, ifn, 0, 0, 1
  kp = kp + 1
  cnt = cnt + 1
  else
  fad = 0
  endif

  endif

  if fad == 0 then                       // playback only
  aout:a = table:a(ap, ifn, 0, 0, 1)
  kp = kp + pit
  if kp > end then
  kp = kp - end
  elseif kp < 0 then
  kp = end - 1
  endif
  endif
  endif
  xout aout
endop

instr 1
  sig:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  ktr:k = oscil:k(1, 1 / 15, 2)
  as:a = SigSample(sig, 1, ktr, 1, 0.5)
  outall (as + sig) * 0.81
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
