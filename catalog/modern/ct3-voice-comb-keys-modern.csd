<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-voice-comb-keys-modern.csd: Tune a Voice with a Keyboard
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 2049, 7, 0, 2049, 1)
Tab3@global:i = ftgen(3, 0, 2049, 7, 1, 2049, 0)
Tab4@global:i = ftgen(4, 0, 2049, 5, .001, 2049, 1)
Tab5@global:i = ftgen(5, 0, 2049, 5, 1, 2049, .001)
Tab6@global:i = ftgen(6, 0, 513, 5, .001, 512, 1, 1, 1)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 512, 1, 1, 1)
Tab8@global:i = ftgen(8, 0, 513, 7, 1, 512, 0, 1, 0)
Tab9@global:i = ftgen(9, 0, 1024, -8, .1, 512, .9, 512, .1)

instr 1
  note:i = p4
  ipch:i = note / 60
  cps:i = cpsmidinn(p4)
  ip3:i = 6.45669       // controller 16, 1 to 8
  kp4:k init 1007.87    // controller 7, 0 to 2000
  ip5:i = cps
  ip6:i = 0.192126      // controller 14, .1 to .4
  kp7:k init 0.761417   // controller 13, .1 to .8
  kp8:k init 0.411811   // controller 12, .1 to .5
  kpch:k init 0.015748  // controller 1, -2 to 2
  a1:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  a1 = a1 * 32768
  // a2 diskin "hellorcb.aif", kpch+ipch, 0, 1
  // a1  =  a1+(a2*.8)
  // ar repluck iplk, xam, icps, kpick, krefl, axcite
  sig:a = repluck(ip6, kp4, ip5 * 0.5, kp7, kp8, a1)
  mgate:k = linsegr:k(0, 0.01, 1, 1, 0)
  outall (sig * mgate) / 32768
endin
</CsInstruments>
<CsScore>
// basic alpass score file
// sine wave
// linear rise
// linear fall
// exponential rise
// exponential rise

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
