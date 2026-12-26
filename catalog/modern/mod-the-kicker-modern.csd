<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-the-kicker-modern.csd: The Kicker
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, 1, .8, 0, 2, 1, 0)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1)

// headroom before OL lights and clipping is applied

// opcode to clip to a certain level and report back if clipped
opcode quickclip, ak, aj
  sig:a, cliplev:i xin
  kclip:k = rms(sig)

  if (cliplev < 0) then
  cliplev:i = db(-0.25)
  endif

  if (kclip >= cliplev) then
  kclip = 1
  else
  kclip = 0
  endif
  sig = limit:a(sig, -1 * cliplev, cliplev)

  xout sig, kclip
endop

// init non 0 widgets just in case
chnset 1, "pchamt"
chnset 0.98, "speed"
chnset 2.6, "dec"
chnset 0.01, "att"
chnset 0.3, "rel"
chnset -3, "level"
chnset 1, "ft"

instr 1
  attack:i = 0.01  // Envelope: Attack, 0.001 to 10
  decay:i = 2.6    // Envelope: Decay, 0.01 to 10
  rel:i = 0.3      // Envelope: Release, 0.01 to 10
  pchamt:i = 1     // Oscil: Portamento amount, -3 to 3
  speed:i = 0.98   // Oscil: Portamento speed, 0 to 1
  speed = 1 - speed
  level:k = ampdb(-3)
  ift:i = 1        // Oscil: Type, 1 to 2: 808 Kick | Pure Sine

  // scale down base freq, want bass drums near middle c
  frq2:i = cpsmidinn(p4) * 0.125
  // derive starting freq for portamento, scale +/- X to +/- octaves
  frq1:i = pchamt >= 0 ? frq2 * (2^pchamt) : frq2 * (1 / (2^abs(pchamt)))
  // amount of time for portamento
  iport:i = 0.006 + (speed * 0.3)
  // scale out idur a little
  decay = decay * 2
  // create pitch envelope
  frq:a = expsega(frq1, iport, frq2, decay, frq2)
  // create amp envelope
  env:a = mxadsr:a(attack, decay, 0.00001, rel, 0.00001)
  // oscil
  sig:a = poscil:a(env, frq, ift)
  // mix in velocity and output level
  sig = sig * (p5 / 127 * 0dbfs) * level
  // check for and display output clipping
  sig, kclip:k quickclip sig
  if changed(kclip) == 1 then
  chnset sprintfk("value(%d)", kclip == 1 ? 1 : 0), "clip-c"
  endif
  outs sig * 0.74, sig * 0.74
endin
</CsInstruments>
<CsScore>
// 808 table
// sine table

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
