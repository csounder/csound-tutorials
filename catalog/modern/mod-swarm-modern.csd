<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-swarm-modern.csd: Swarm
// Brian Cass. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 7, 0, 32, 1, 32, 0)
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab4@global:i = ftgen(4, 0, 128, -7, 2, 64, 0, 64, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, -.0, 128, .0)
Tab7@global:i = ftgen(7, 0, 128, -23, "circularstring-128")
Tab3@global:i = ftgen(3, 0, 16384, -23, "cylinder-128x8")
Tab13@global:i = ftgen(13, 0, 131072, 1, "13eat3.aiff", 0, 0, 1)

// quadswarm
// orchestra
// 13rian a. cass
// 04_01_00
// scanned synthesis based on
// dr. richard boulanger's tootorial
// @ csounds.com
instr 1
  wiggle:i = 0
  env:k = linseg:k(1, p3 * 0.2, 3.5, p3 * 0.2, 2, p3 * 0.1, 3, p3 * 0.5, 0.01)
  picker:k = randi:k(env * 0.1, env)
  krnd:k = env + abs(picker)
  env2:k = linseg:k(1, p3 * 0.9, 1, p3 * 0.1, 0)
  sound:a loscil 10000 * env2, 262, 13
  scanu 1, 0.01, 6, 2, 3, 4, 5, 2, 0.03, 0.1, -0.1, 0.1, 0.5, 0, 0, sound, wiggle, 0
  a1:a = scans(1, 180 * krnd, 7, 0)
  a2:a = scans(1, 150 * krnd, 7, 0)
  a3:a = scans(1, 100 * krnd, 7, 0)
  a4:a = scans(1, 55 * krnd, 7, 0)
  a2b:a = delay(a2, 1)
  a3b:a = delay(a3, 2)
  a4b:a = delay(a4, 3)
  left:a = reverb(a1 + (a3b * 0.7) + (a4b * 0.3), 0.3)
  right:a = reverb(a2b + (a3b * 0.3) + (a4b * 0.7), 0.3)
  outs (left * env2) / 37664, (right * env2) / 37664
endin
</CsInstruments>
<CsScore>
// QUADSWARM
// SCORE
// 13RIAN A. CASS
// 04_01_00
// SCANNED SYNTHESIS BASED ON
// DR. RICHARD BOULANGER'S TOOTORIAL
// @ CSOUNDS.COM
// INITIAL CONDITION
// MASSES
// CENTERING FORCE
// DAMPING
// INITIAL VELOCITY
// TRAJECTORIES
// SPRING MATRICES
// LOOPED 13EAT

i 1 0 30 0
e
</CsScore>
</CsoundSynthesizer>
