<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-aeolian.csd: Wind around a Wire
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_aerosound, aa, kkkkkk
kairspeed, kdiametre, klength, kelevation, kazimuth, kdistance xin

; Protect against division by 0, airspeed must be greater than 0
          if kairspeed == 0 then
kairspeed =         1
          endif

kbasefreq =         0.2 * kairspeed / kdiametre  ; base frequency of the Aeolian tone
kM        =         kairspeed / 343              ; the Mach number
; Calculate the Reynolds number necessary as parameter to the q-value
kreynolds =         1.225 * kdiametre * kairspeed / 0.000148

; Calculate the inverse of the Q-value percentage, based on value of Reynolds
          if kreynolds < 193260 then
kqinv     =         0.00004624 * kreynolds + 0.9797
          else
kqinv     =         0.000000000127 * (kreynolds^2) - 0.00008522 * kreynolds + 16.5
          endif
kq        =         1 / (kqinv * 0.01)           ; invert the percentage
kq        port      kq, 0.5                      ; smooth the q-value, in case of passing the reynolds
; threshhold in the if-statement above
kbaseamp  =         0.000000003 * (klength * (kairspeed^6) * (sin(kelevation)^2)  * (cos(kazimuth)^2)) / ((kdistance^2) * ((1 - kM * cos(kelevation)^4)))
; amplitude of the base frequency, the first factor is a static
; correction, so we don't overflow and distort
kampfactor =         log10(kbaseamp / 2 * 0.00001) ; linear/log conversion factor
; present in all amplitude calculation for the harmonics
; Amplitudes of the harmonics for drag and lift dipoles
k2ndamp   =         10^(0.1 * kampfactor)
k3rdamp   =         10^(0.6 * kampfactor)
k4thamp   =         10^(0.0125 * kampfactor)
k5thamp   =         10^(0.1 * kampfactor)
anoise    fractalnoise 1, 1                      ; Brown noise as basic sound source

; All noise bands for basic tone and harmonics
abase     butterbp  anoise*kbaseamp, kbasefreq, kq
a2nd      butterbp  anoise*k2ndamp, kbasefreq*2, kq
a3rd      butterbp  anoise*k3rdamp, kbasefreq*3, kq
a4th      butterbp  anoise*k4thamp, kbasefreq*4, kq
a5th      butterbp  anoise*k5thamp, kbasefreq*5, kq

aout      =         abase + a2nd + a3rd + a4th + a5th
aout      butterhp  aout, kbasefreq

; Convert angles to polar coordinates
kx        =         sin(kazimuth) * kdistance
ky        =         cos(kazimuth) * kdistance
kz        =         sin(kelevation) * kdistance
; Place the sound in 3d space with b-format output
aw, ax, ay, az spat3d    aout, kx, ky, kz, 1, 0, 3, 1, 2
; Encode b-format to stereo
aout_l, aout_r bformdec1 1, aw, ax, ay, az

          xout      aout_l, aout_r
          endop

          instr     1
ispeedamp init      p4                           ; amplitude of the LFO varying the speed
ispeedfreq =         0.2                         ; frequency of the LFO varying the speed
ispeedtab =         1                            ; function table number of the LFO varying the speed
ibasespeed init      p5                          ; set basic speed to vary
; see f statement in score section below
kspeed    oscil     ispeedamp, ispeedfreq, ispeedtab
kspeed    =         kspeed * 70 + ibasespeed     ; vary wind speed around 70 m/s
kdiametre init      p6                           ; set diametre to 0.1
klength   init      16                           ; set cylinder length to 10
kelevation line      0, p3, (3.1415927/2)
; kazimuth line (-.25 * 3.1415927), p3, (.25 * 3.1415927)
kazimuth  init      0
kdistance init      10                           ; set distance between listener and sound source to 10
al1, ar1  m_aerosound kspeed, kdiametre, klength, kelevation, kazimuth, kdistance
; al2, ar2 m_aerosound kspeed, kdiametre*0.43, klength-10, kelevation, (1 / 3.1415927),  ;  kdistance
; al3, ar3 m_aerosound kspeed, kdiametre*1.35, klength+10, kelevation, (-1 / 3.1415927),  ;  kdistance
; ar = (ar1 + ar2 + ar3)*0.03
; al = (al1 + al2 + al3)*0.03
          outs      al1/20, ar1/20
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1  ; function table one, 32768 sample points, GEN10 (stacked sines
; only set the first sine(first harmonic) to amplitude one

i 1 0 20 .1 80  .1
i 1 + .  .3 90  .021
i 1 . .  .2 110 .2
e
</CsScore>
</CsoundSynthesizer>
