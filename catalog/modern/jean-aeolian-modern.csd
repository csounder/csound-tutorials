<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-aeolian-modern.csd: Wind around a Wire
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // function table one, 32768 sample points, GEN10 (stacked sines

opcode m_aerosound(airspeed:k, diametre:k, length:k, elevation:k, azimuth:k, distance:k):(a, a)

  // Protect against division by 0, airspeed must be greater than 0
  if airspeed == 0 then
  airspeed = 1
  endif

  basefreq:k = 0.2 * airspeed / diametre // base frequency of the Aeolian tone
  kM:k = airspeed / 343           // the Mach number
  // Calculate the Reynolds number necessary as parameter to the q-value
  reynolds:k = 1.225 * diametre * airspeed / 0.000148

  // Calculate the inverse of the Q-value percentage, based on value of Reynolds
  if reynolds < 193260 then
  qinv:k = 0.00004624 * reynolds + 0.9797
  else
  qinv = 0.000000000127 * (reynolds^2) - 0.00008522 * reynolds + 16.5
  endif
  kq:k = 1 / (qinv * 0.01)        // invert the percentage
  kq = port(kq, 0.5)              // smooth the q-value, in case of passing the reynolds
  // threshhold in the if-statement above
  baseamp:k = 0.000000003 * (length * (airspeed^6) * (sin(elevation)^2) * (cos(azimuth)^2)) / ((distance^2) * ((1 - kM * cos(elevation)^4)))
  // amplitude of the base frequency, the first factor is a static
  // correction, so we don't overflow and distort
  ampfactor:k = log10(baseamp / 2 * 0.00001) // linear/log conversion factor
  // present in all amplitude calculation for the harmonics
  // Amplitudes of the harmonics for drag and lift dipoles
  k2ndamp:k = 10^(0.1 * ampfactor)
  k3rdamp:k = 10^(0.6 * ampfactor)
  k4thamp:k = 10^(0.0125 * ampfactor)
  k5thamp:k = 10^(0.1 * ampfactor)
  anoise:a = fractalnoise(1, 1)   // Brown noise as basic sound source

  // All noise bands for basic tone and harmonics
  base:a = butterbp(anoise * baseamp, basefreq, kq)
  a2nd:a = butterbp(anoise * k2ndamp, basefreq * 2, kq)
  a3rd:a = butterbp(anoise * k3rdamp, basefreq * 3, kq)
  a4th:a = butterbp(anoise * k4thamp, basefreq * 4, kq)
  a5th:a = butterbp(anoise * k5thamp, basefreq * 5, kq)

  aout:a = base + a2nd + a3rd + a4th + a5th
  aout = butterhp(aout, basefreq)

  // Convert angles to polar coordinates
  kx:k = sin(azimuth) * distance
  ky:k = cos(azimuth) * distance
  kz:k = sin(elevation) * distance
  // Place the sound in 3d space with b-format output
  aw:a, ax:a, ay:a, az:a spat3d aout, kx, ky, kz, 1, 0, 3, 1, 2
  // Encode b-format to stereo
  out_l:a, out_r:a bformdec1 1, aw, ax, ay, az

  xout out_l, out_r
endop

instr 1
  speedamp:i = p4                 // amplitude of the LFO varying the speed
  speedfreq:i = 0.2               // frequency of the LFO varying the speed
  speedtab:i = 1                  // function table number of the LFO varying the speed
  basespeed:i = p5                // set basic speed to vary
  // see f statement in score section below
  speed:k = oscil:k(speedamp, speedfreq, speedtab)
  speed = speed * 70 + basespeed  // vary wind speed around 70 m/s
  diametre:k init p6              // set diametre to 0.1
  length:k init 16                // set cylinder length to 10
  elevation:k = line:k(0, p3, (3.1415927 / 2))
  // kazimuth line (-.25 * 3.1415927), p3, (.25 * 3.1415927)
  azimuth:k init 0
  distance:k init 10              // set distance between listener and sound source to 10
  al1:a, ar1:a m_aerosound speed, diametre, length, elevation, azimuth, distance
  // al2, ar2 m_aerosound kspeed, kdiametre*0.43, klength-10, kelevation, (1 / 3.1415927),  ;  kdistance
  // al3, ar3 m_aerosound kspeed, kdiametre*1.35, klength+10, kelevation, (-1 / 3.1415927),  ;  kdistance
  // ar = (ar1 + ar2 + ar3)*0.03
  // al = (al1 + al2 + al3)*0.03
  outs al1 / 20, ar1 / 20
endin
</CsInstruments>
<CsScore>
// only set the first sine(first harmonic) to amplitude one

i 1 0 20 .1 80  .1
i 1 + .  .3 90  .021
i 1 . .  .2 110 .2
e
</CsScore>
</CsoundSynthesizer>
