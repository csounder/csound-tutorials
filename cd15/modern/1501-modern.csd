<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1501-modern.csd: A Wave-Packet Synthesizer
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Burst1@global:i = ftgen(8, 0, 512, -7, 0, 512, 0)  // the first tone burst
Burst2@global:i = ftgen(18, 0, 512, -7, 0, 512, 0)  // the second tone burst
Burst3@global:i = ftgen(28, 0, 512, -7, 0, 512, 0)  // the third tone burst
Seq1@global:i   = ftgen(9, 0, 16, -2, 0, 1, 0, 1, 1, 0, 0, 0, 0)  // sequence of filters for table sizes 512 256 128 64 32 16 8 4 2: 0 is H, 1 is G
Seq2@global:i   = ftgen(19, 0, 16, -2, 0, 0, 1, 0, 0, 0, 0, 0, 0)  // another sequence
Seq3@global:i   = ftgen(29, 0, 16, -2, 0, 0, 0, 0, 0, 0, 1, 0, 0)  // another sequence

// standard 4: daubechies
giF1@global:i = ftgen(1, 0, 4, -2, 0.4829629131445341, 0.8365163037378079, 0.2241438680420134, -0.1294095225512604)
// standard 10
giF2@global:i = ftgen(2, 0, 16, -2, 0.160102397974, 0.603829269797, 0.724308528438, 0.138428145901, -0.242294887066, -0.032244869585, 0.077571493840, -0.006241490213, -0.012580751999, 0.003335725285)
// standard 12
giF3@global:i = ftgen(3, 0, 16, -2, 0.111540743350, 0.494623890398, 0.751133908021, 0.315250351709, -0.226264693965, -0.129766867567, 0.097501605587, 0.027522865530, -0.031582039318, 0.000553842201, 0.004777257511, -0.001077301085)
// coifman 12
giF4@global:i = ftgen(4, 0, 16, -2, 0.0115875967387, -0.02932013798, -0.04763959031, 0.273021046535, 0.574682393857, 0.294867193696, -0.0540856070917, -0.0420264804608, 0.0167444101633, 0.00396788361296, -0.00128920335614, -0.000509505399)
// coifman 6
giF5@global:i = ftgen(5, 0, 8, -2, (sqrt(15) - 3.0) / 32.0, (1.0 - sqrt(15)) / 32.0, (3.0 - sqrt(15)) / 16.0, (sqrt(15) + 3.0) / 16.0, (sqrt(15) + 13.0) / 32.0, (9.0 - sqrt(15)) / 32.0)
// the mirror of the filter
giF6@global:i = ftgen(6, 0, 16, -7, 0, 16, 0)
// the size of each filter
giF7@global:i = ftgen(7, 0, 8, -2, 4, 10, 12, 12, 6)
gfilt@global:i = 0
gmirr@global:i = 0
gfsz@global:i = 0
zakinit 1, 1022

instr 1                    // mirror filter
  filter:i = p4
  imirror:i = 6
  sztab:i = 7
  filtsz:i = table:i(filter - 1, sztab)
  ndx:i = 0
loop:
  fil:i = table:i(filtsz - ndx - 1, filter)
  tablew (frac((ndx + 1) / 2) == 0 ? 1 : -1) * fil, ndx, imirror
  ndx = ndx + 1
  if ndx < filtsz igoto loop
  gfilt = filter
  gmirr = imirror
  gfsz = filtsz
endin

instr 3                    // tone burst: a single one among zeros
  vectsz:i = p4            // audio table size
  wavlen:i = p5            // length of wavelet
  i1pos:i = p6             // position of the single '1'
  istart:i = 0             // start of storage area
  pass:i = 0
  ovec:i = istart
  vlen:i = vectsz
main:
  ivec:i = ovec
  ovec = ivec + vlen
  vlen = vlen / 2
  pass = pass + 1
  if vlen > wavlen igoto main
  ii:i = 0
loop1:
  ziw (ii == i1pos ? 1 : 0), ovec + ii
  ii = ii + 1
  if ii < vlen igoto loop1
  gvec@global:i = ovec
  glen@global:i = vlen
  gseq@global:i = pass
endin

instr 4                    // anticonvolve
  vector:i = p4
  vectsz:i = p5
  seqtab:i = p6
  filter:i = gfilt         // filter table number
  imirror:i = gmirr        // mirror table number
  filtsz:i = gfsz          // filter table size
  istart:i = 0
  ovec:i = gvec
  vlen:i = glen
  pass:i = gseq
main:
  stp:i = table:i(pass, seqtab)
  pass = pass - 1
  filter = (stp == 0 ? gfilt : gmirr)
  ivec:i = ovec
  ovec = ivec - vlen * 2
  ii:i = 0
loop0:
  ziw 0, ovec + ii
  ii = ii + 1
  if ii < vlen * 2 igoto loop0
  ij:i = 0
loop1:
  ii = 0
loop2:
  pos:i = 2 * ij + ii - int((2 * ij + ii) / (2 * vlen)) * 2 * vlen
  i_f:i = table:i(ii, filter)
  i_v:i = zir(ivec + ij)
  i_vv:i = zir(ovec + pos)
  i_vv = i_vv + i_v * i_f
  ziw i_vv, ovec + pos
  ii = ii + 1
  if ii < filtsz igoto loop2
  ij = ij + 1
  if ij < vlen igoto loop1
  vlen = vlen * 2
  if vlen < vectsz igoto main
  ndx:i = 0
  imin:i = 32767
  imax:i = -32768
load:
  sig:i = zir(istart + ndx)
  if sig <= imax igoto next1 // find maximum and minimum
  imax = sig               // to perform normalization
  igoto next2
next1:
  if sig >= imin igoto next2
  imin = sig
next2:
  tablew sig, ndx, vector
  ndx = ndx + 1
  if ndx < vectsz igoto load
  ndx = 0
norm:
  sig = table:i(ndx, vector)
  sig = (sig - imin) / (imax - imin) - 0.5 // scale the table to the
  tablew sig, ndx, vector  // range [-.5, +.5]
  ndx = ndx + 1
  if ndx < vectsz igoto norm
endin

instr 5                    // plays the table
  vector:i = p4
  iamp:i = p5
  frq0:i = p6
  frq1:i = p7
  kamp:k = linseg:k(0, p3 / 8, iamp, 3 * p3 / 4, iamp, p3 / 8, 0)
  frq:k = linseg:k(frq0, p3, frq1)
  sig:a = oscil:a(kamp, frq, vector)
  outall sig
endin
</CsInstruments>
<CsScore>
// FILTER 1, THE SEQUENCE IN THE TEXT
//ins  strt  dur  filter
i 1    0     0    1
//ins  strt  dur  vecsz  wavsz  1pos
i 3    0     0    512    4      0
//ins  strt  dur  vectab  vecsz  seqtab
i 4    0     0    8       512    9
//ins  strt  dur  vectab  amp  frq0  frq1
i 5    0     5    8       .5   1     55

// FILTER 5
//ins  strt  dur  filter
i 1    5.5   0    5
//ins  strt  dur  vecsz  wavsz  1pos
i 3    5.5   0    512    4      0
//ins  strt  dur  vectab  vecsz  seqtab
i 4    5.5   0    18      512    19
//ins  strt  dur  vectab  amp  frq0  frq1
i 5    5.5   5    18      .5   1     55

// FILTER 4
//ins  strt  dur  filter
i 1    11    0    4
//ins  strt  dur  vecsz  wavsz  1pos
i 3    11    0    512    4      0
//ins  strt  dur  vectab  vecsz  seqtab
i 4    11    0    28      512    29
//ins  strt  dur  vectab  amp  frq0  frq1
i 5    11    5    28      .5   1     55
</CsScore>
</CsoundSynthesizer>
