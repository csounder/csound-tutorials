<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1502-modern.csd: A Dynamic Wave-Packet Synthesizer
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Burst@global:i = ftgen(10, 0, 8192, -7, 0, 8192, 0)  // the tone burst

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
// the sequence of filters
giF8@global:i = ftgen(8, 0, 16, -7, 0, 16, 0)
gfilt@global:i = 0
gmirr@global:i = 0
gfsz@global:i = 0
gstr@global:i = 0          // start of storage area
gseq@global:i = 8          // seq table number
gktr@global:k init 0
zakinit 1, 16384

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
  gktr init 1
endin

instr 2                    // sequence of filters
  iv0:i = p4
  iv1:i = p5
  iv2:i = p6
  iv3:i = p7
  iv4:i = p8
  iv5:i = p9
  iv6:i = p10
  iv7:i = p11
  iv8:i = p12
  iv9:i = p13
  v10:i = p14
  v11:i = p15
  seq:i = gseq
  tablew iv0, 0, seq
  tablew iv1, 1, seq
  tablew iv2, 2, seq
  tablew iv3, 3, seq
  tablew iv4, 4, seq
  tablew iv5, 5, seq
  tablew iv6, 6, seq
  tablew iv7, 7, seq
  tablew iv8, 8, seq
  tablew iv9, 9, seq
  tablew v10, 10, seq
  tablew v11, 11, seq
  gktr init 1
endin

instr 3                    // tone burst and anticonvolve
  vector:i = p4
  vectsz:i = p5
  seqtab:i = gseq
  wavlen:i = p6            // length of wavelet
  i1pos:i = p7             // position of the single '1'
  igoto perf
ini:
  istart:i = gstr          // start of storage area
  pass:i = -1
  ovec:i = istart
  vlen:i = vectsz
main0:
  ivec:i = ovec
  ovec = ivec + vlen
  vlen = vlen / 2
  pass = pass + 1
  if vlen > wavlen igoto main0
  ii:i = 0
loop01:
  ziw (ii == i1pos ? 1 : 0), ovec + ii
  ii = ii + 1
  if ii < vlen igoto loop01
  filtsz:i = gfsz          // filter table size
  istart = 0
main:
  stp:i = table:i(pass, seqtab)
  pass = pass - 1
  filter:i = (stp == 0 ? gfilt : gmirr)
  ivec = ovec
  ovec = ivec - vlen * 2
  ii = 0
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
  rireturn
perf:
  if gktr == 0 kgoto end
  gktr = 0
  reinit ini
end:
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
//ins  strt  dur  filter
i 1    0     0    1
i 1    1     0    5
i 1    3     0    3
i 1    4     0    5
i 1    5     0    1
i 1    6     0    5
i 1    7     0    1
//ins  strt  dur  4096  2048  1024  512  256  128  64  32  16  8  4  2
i 2    0     2    0     1     0     0    0    0    0   0   0   0  0  0
i 2    2     2    0     0     0     0    0    0    0   1   1   1  1  1
i 2    4     1    0     0     1     0    0    0    1   0   1   0  1  0
i 2    5     1    1     1     0     0    0    0    0   0   0   0  1  1
i 2    6     2    0     0     0     0    0    0    0   0   0   1  1  1
//ins  strt  dur  vectab  vecsz  wavsz  1pos
i 3    0     8    10      8192   2      0
//ins  strt  dur  vectab  amp  frq0  frq1
i 5    0     1.8  10      .5   44    22
i 5    2     1.8  10      .5   8     16
i 5    4     0.8  10      .5   10    6
i 5    5     0.8  10      .5   2     8
i 5    6     0.8  10      .5   11    22
i 5    7     1.3  10      .5   33    1
</CsScore>
</CsoundSynthesizer>
