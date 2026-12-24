<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-voice1-modern.csd: Voices in a Room
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// mono output file name

// parameters for spatialization

// convert distance to delay time

// convert distance to amplitude

// azimuth to LEFT channel amp.

// azimuth to RIGHT channel amp.

// temp macro for filtering

// spatializer macro

// convert MIDI note number to frequency

// convert frequency to MIDI note number

// convert velocity to amplitude

// convert amplitude to velocity

// generate ftables

i_:i = 0

loop_01:

i_cps_:i = (440.0 * exp(log(2.0) * ((i_) - 69.0) / 12.0))
i__:i = int(i_ + 256.5)
dummy:i = ftgen(i__, 0, 16384, 11, int(sr / (2 * i_cps_)), 1, 1.0)
tableigpw i__
i_ = int(i_ + 1.5)
if (i_ < 127.5) igoto loop_01

seed 0

ga0x@global:a init 0

instr 1

  p3 = p3 + 0.2

  cps:i = (440.0 * exp(log(2.0) * ((p4) - 69.0) / 12.0))
  iamp:i = (0.0039 + ((p5) * (p5)) / 16192.0)
  azm:i = p6
  elv:i = 0
  dst:i = 1

  fnum:i = limit:i(p4, 0, 127)    // ftable
  fnum = int(fnum + 256.5)        // number

  itrns:i = cps * (16384 / sr)    // transpose

  ovrlp:i = 32                    // number of overlaps

  iamp = iamp * 3500000 / sqrt(cps)

  // osc 1

  amp1:i = 0.35                   // amplitude
  fmd1:i = 0.01 * cps             // fm depth
  wsiz1:i = 32.0 / cps            // window size
  ffrq1:i = cps * 1.0             // filter freq
  fbwd1:i = cps * 1.0             // filter bandwidth

  // osc 2

  amp2:i = 1.0                    // amplitude
  fmd2:i = 0.01 * cps             // fm depth
  wsiz2:i = 32.0 / cps            // window size
  ffrq2:i = 800                   // filter freq
  fbwd2:i = 80                    // filter bandwidth

  // osc 3

  amp3:i = 0.6                    // amplitude
  fmd3:i = 0.01 * cps             // fm depth
  wsiz3:i = 32.0 / cps            // window size
  ffrq3:i = 1150                  // filter freq
  fbwd3:i = 90                    // filter bandwidth

  // osc 4

  amp4:i = 0.1                    // amplitude
  fmd4:i = 0.01 * cps             // fm depth
  wsiz4:i = 32.0 / cps            // window size
  ffrq4:i = 2800                  // filter freq
  fbwd4:i = 120                   // filter bandwidth

  // osc 5

  amp5:i = 0.03                   // amplitude
  fmd5:i = 0.02 * cps             // fm depth
  wsiz5:i = 16.0 / cps            // window size
  ffrq5:i = 3500                  // filter freq
  fbwd5:i = 130                   // filter bandwidth

  // osc 6

  amp6:i = 0.005                  // amplitude
  fmd6:i = 0.02 * cps             // fm depth
  wsiz6:i = 8.0 / cps             // window size
  ffrq6:i = 4950                  // filter freq
  fbwd6:i = 140                   // filter bandwidth

  // osc 7

  amp7:i = 0.0035                 // amplitude
  fmd7:i = 0.02 * cps             // fm depth
  wsiz7:i = 4.0 / cps             // window size
  ffrq7:i = 12000                 // filter freq
  fbwd7:i = 8000                  // filter bandwidth

  a0:a = a(0)

  aphs:a = unirand:a(1.0)
  atrns:a = trirand:a(1.0)
  atrns = ((fmd1 / cps) * atrns + 1.0) * itrns
  dens1:i = ovrlp / wsiz1
  a1:a = fog(1.0, dens1, atrns, aphs, 0, 0, 0, wsiz1, wsiz1, 64, fnum, 1, 3600, 0, 0)
  a1 = butterbp(a1, ffrq1, fbwd1)
  a1 = butterbp(a1, ffrq1, fbwd1)
  a0 = a0 + a1 * amp1

  aphs = unirand:a(1.0)
  atrns = trirand:a(1.0)
  atrns = ((fmd2 / cps) * atrns + 1.0) * itrns
  dens2:i = ovrlp / wsiz2
  a2:a = fog(1.0, dens2, atrns, aphs, 0, 0, 0, wsiz2, wsiz2, 64, fnum, 1, 3600, 0, 0)
  a2 = butterbp(a2, ffrq2, fbwd2)
  a2 = butterbp(a2, ffrq2, fbwd2)
  a0 = a0 + a2 * amp2

  aphs = unirand:a(1.0)
  atrns = trirand:a(1.0)
  atrns = ((fmd3 / cps) * atrns + 1.0) * itrns
  dens3:i = ovrlp / wsiz3
  a3:a = fog(1.0, dens3, atrns, aphs, 0, 0, 0, wsiz3, wsiz3, 64, fnum, 1, 3600, 0, 0)
  a3 = butterbp(a3, ffrq3, fbwd3)
  a3 = butterbp(a3, ffrq3, fbwd3)
  a0 = a0 + a3 * amp3

  aphs = unirand:a(1.0)
  atrns = trirand:a(1.0)
  atrns = ((fmd4 / cps) * atrns + 1.0) * itrns
  dens4:i = ovrlp / wsiz4
  a4:a = fog(1.0, dens4, atrns, aphs, 0, 0, 0, wsiz4, wsiz4, 64, fnum, 1, 3600, 0, 0)
  a4 = butterbp(a4, ffrq4, fbwd4)
  a4 = butterbp(a4, ffrq4, fbwd4)
  a0 = a0 + a4 * amp4

  aphs = unirand:a(1.0)
  atrns = trirand:a(1.0)
  atrns = ((fmd5 / cps) * atrns + 1.0) * itrns
  dens5:i = ovrlp / wsiz5
  a5:a = fog(1.0, dens5, atrns, aphs, 0, 0, 0, wsiz5, wsiz5, 64, fnum, 1, 3600, 0, 0)
  a5 = butterbp(a5, ffrq5, fbwd5)
  a5 = butterbp(a5, ffrq5, fbwd5)
  a0 = a0 + a5 * amp5

  aphs = unirand:a(1.0)
  atrns = trirand:a(1.0)
  atrns = ((fmd6 / cps) * atrns + 1.0) * itrns
  dens6:i = ovrlp / wsiz6
  a6:a = fog(1.0, dens6, atrns, aphs, 0, 0, 0, wsiz6, wsiz6, 64, fnum, 1, 3600, 0, 0)
  a6 = butterbp(a6, ffrq6, fbwd6)
  a6 = butterbp(a6, ffrq6, fbwd6)
  a0 = a0 + a6 * amp6

  aphs = unirand:a(1.0)
  atrns = trirand:a(1.0)
  atrns = ((fmd7 / cps) * atrns + 1.0) * itrns
  dens7:i = ovrlp / wsiz7
  a7:a = fog(1.0, dens7, atrns, aphs, 0, 0, 0, wsiz7, wsiz7, 64, fnum, 1, 3600, 0, 0)
  a7 = butterbp(a7, ffrq7, fbwd7)
  a7 = butterbp(a7, ffrq7, fbwd7)
  a0 = a0 + a7 * amp7

  aamp:a = linseg:a(1, p3 - 0.2, 1, 0.1, 0, 1, 0)
  aamp = aamp * aamp
  a0x:a = a0 * iamp * aamp

  ga0x = ga0x + a0x               // send to output

  a_:a = a0x

  i_az_:i = azm
  i_el_:i = elv
  i_d_:i = dst

  i_1_:i = wrap:i(i_az_, -180, 180)
  i_1_ = mirror:i(i_1_ * 3.141593 / 180, -1.570796, 1.570796)

  i_2_:i = limit:i(i_d_, 0, 340.0 * 0.95)

  i_3_:i = i_2_ * cos(i_1_)       // Yd
  i_4_:i = i_2_ * sin(i_1_) + 0.18 / 2 // XdL
  i_5_:i = i_2_ * sin(i_1_) - 0.18 / 2 // XdR
  i_4_ = sqrt(i_4_ * i_4_ + i_3_ * i_3_) // dL
  i_5_ = sqrt(i_5_ * i_5_ + i_3_ * i_3_) // dR

  i_2_ = (1 / ((i_4_) + 1 / 10))  // amp. / L
  i_3_ = (1 / ((i_5_) + 1 / 10))  // amp. / R
  i_6_:i = abs(1.4142135 * cos(((i_1_) + 1.570796) / 2)) // high lvl. L
  i_7_:i = abs(1.4142135 * sin(((i_1_) + 1.570796) / 2)) // high lvl. R

  // lock i-rate variables

  k_2_:k = samphold:k(i_2_, -1, i_2_, 0)
  k_3_:k = samphold:k(i_3_, -1, i_3_, 0)
  k_6_:k = samphold:k(i_6_, -1, i_6_, 0)
  k_7_:k = samphold:k(i_7_, -1, i_7_, 0)

  a_4_:a = a_

  // delay

  a_L_:a = delay(a_ * k_2_, (int((((i_4_) / 340.0) + 0.02) * sr + 0.5) + 0.01) / sr)
  a_R_:a = delay(a_ * k_3_, (int((((i_5_) / 340.0) + 0.02) * sr + 0.5) + 0.01) / sr)

  a_ = butterlp(0.333 * a_L_, 500)
  a_1_:a = butterlp(0.533 * a_L_, 4000)
  a_2_:a = tone(0.134 * a_L_, 12000)
  a_2_ = a_ + a_1_ + a_2_

  a_ = butterlp(0.333 * a_R_, 500)
  a_1_ = butterlp(0.533 * a_R_, 4000)
  a_3_:a = tone(0.134 * a_R_, 12000)
  a_3_ = a_ + a_1_ + a_3_

  // mix output

  a_L_ = k_6_ * a_L_ + (1 - k_6_) * a_2_
  a_R_ = k_7_ * a_R_ + (1 - k_7_) * a_3_

  a_ = a_4_

  outs a_L_ / 36818, a_R_ / 36818

endin

instr 90

  ga0x = 0

endin
</CsInstruments>
<CsScore>
t 0 140.00  // tempo

i 1 0.0000 2.0000 60 127 -90
i 1 3.0000 2.0000 67 127 90

i 1 6.0000 4.0000 67 100 60
i 1 6.0000 4.0000 74 100 -60

i 1 12.000 4.0000 60 88 -30
i 1 12.000 4.0000 65 88 30
i 1 12.000 4.0000 67 88 -80
i 1 12.000 4.0000 74 88 80

i 1 18.000 4.0000 38 88 0
i 1 18.000 4.0000 57 80 90
i 1 18.000 4.0000 62 80 -90
i 1 18.000 4.0000 69 80 90
i 1 18.000 4.0000 74 88 40
i 1 18.000 4.0000 76 88 -40
i 1 18.000 4.0000 77 88 -90

#define x1(strt) #

i 1 [ $strt + 0.000 ] 0.1500 62 120 -90
i 1 [ $strt + 0.240 ] 0.1500 62 127 -90
i 1 [ $strt + 0.505 ] 0.3200 62 124 0
i 1 [ $strt + 1.000 ] 0.1500 62 120 90
i 1 [ $strt + 1.240 ] 0.1500 62 127 90
i 1 [ $strt + 1.505 ] 0.3200 62 124 0

#

#define x2(strt'note'p1'p2) #

i 1 [ $strt + 0.000 ] 0.1500
$note 127 p1
i 1 [ $strt + 0.240 ] 0.1500
$note 120 <
i 1 [ $strt + 0.490 ] 0.3200
$note 126 <
i 1 [ $strt + 0.995 ] 0.3400
$note 124 <
i 1 [ $strt + 1.500 ] 0.1250
$note 127 <
i 1 [ $strt + 1.755 ] 0.1250
$note 127 p2

#

$x1(24)
$x1(26)
$x1(28)
$x1(30)
$x1(32)
$x1(34)
$x1(36)
$x1(38)

$x2(24'69'-90'-45)
$x2(26'69'-45' 0)
$x2(28'67' 0'45)
$x2(30'67'45'90)

$x2(32'65'90'90)
$x2(34'65'90'90)
$x2(36'67'90'90)
$x2(38'67'90'90)

$x2(32'70'60'30)
$x2(34'70'30' 0)
$x2(36'72' 0'-40)
$x2(38'72'-40'-80)

i 90 0.0000 42.000

f 1 0 16384 20 3 1  // window
// function
e
</CsScore>
</CsoundSynthesizer>
