<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1503-modern.csd: The Fast Wavelet Transform
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 512
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Signal@global:i = ftgen(10, 0, 512, -7, 0, 512, 0)  // a window of the signal

// standard 4: daubechies
giF1@global:i = ftgen(1, 0, 4, -2, 0.4829629131445341, 0.8365163037378079, 0.2241438680420134, -0.1294095225512604)
// standard 10
giF2@global:i = ftgen(2, 0, 16, -2, 0.160102397974, 0.603829269797, 0.724308528438, 0.138428145901, -0.242294887066, -0.032244869585, 0.077571493840, -0.006241490213, -0.012580751999, 0.003335725285)
// standard 12
giF3@global:i = ftgen(3, 0, 16, -2, 0.111540743350, 0.494623890398, 0.751133908021, 0.315250351709, -0.226264693965, -0.129766867567, 0.097501605587, 0.027522865530, -0.031582039318, 0.000553842201, 0.004777257511, -0.001077301085)
// the mirror of the filter
giF4@global:i = ftgen(4, 0, 16, -7, 0, 16, 0)
// the size of each filter
giF5@global:i = ftgen(5, 0, 4, -2, 4, 10, 12)
gfilt@global:i = 0
gmirr@global:i = 0
gfsz@global:i = 0
gstr@global:i = 0
zakinit 1, 1535

instr 1             // initialize filters
  filter:i = p4
  imirror:i = 4
  sztab:i = 5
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

instr 2             // reads the sound
  vector:i = p4
  sig:a = diskin2:a("wave1.aif", 1)
  ndx:k = 0
  ndx = tablewa(vector, sig, 0)
endin

instr 3             // convolve and decimate: the wavelet transform
  vector:i = p4
  vectsz:i = p5
  filter:i = gfilt  // filter table number
  imirror:i = gmirr // mirror table number
  filtsz:i = gfsz   // filter table size
  wavsz:i = p6      // lowest wavelet size
  istart:i = gstr   // start of storage area
  igoto perf
ini:
  ndx:i = 0
dump:
  sig:i = table:i(ndx, vector)
  ziw sig, istart + ndx
  ndx = ndx + 1
  if ndx < vectsz igoto dump
  vlen:i = vectsz
  ivec:i = istart
  ovec:i = ivec + vlen
main:
  ii:i = 0
loop1:
  ij:i = 0
  sumh:i = 0
  sumg:i = 0
loop2:
  pos:i = 2 * ii + ij - int((2 * ii + ij) / vlen) * vlen
  i_h:i = table:i(ij, filter)
  i_g:i = table:i(ij, imirror)
  i_v:i = zir(ivec + pos)
  sumh = sumh + i_h * i_v
  sumg = sumg + i_g * i_v
  ij = ij + 1
  if ij < filtsz igoto loop2
  ziw sumh, ovec + ii
  ziw sumg, ovec + (vlen / 2) + ii
  ii = ii + 1
  if ii < vlen / 2 igoto loop1
  ivec = ovec
  ovec = ivec + vlen
  vlen = vlen / 2
  if vlen >= wavsz igoto main
  glen@global:i = vlen
  gvec@global:i = ovec - vlen * 2
  rireturn
perf:
  reinit ini
endin

instr 5             // anticonvolve: the inverse transform
  vector:i = p4
  vectsz:i = p5
  filter:i = gfilt  // filter table number
  imirror:i = gmirr // mirror table number
  filtsz:i = gfsz   // filter table size
  istart:i = gstr   // start of storage area
  igoto perf
ini:
  ovec:i = gvec
  vlen:i = glen
main:
  ivec:i = ovec
  ovec = ivec - vlen * 4
  ovec = (ovec < istart ? istart : ovec)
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
  i_h:i = table:i(ii, filter)
  i_g:i = table:i(ii, imirror)
  i_v1:i = zir(ivec + ij)
  i_v2:i = zir(ivec + ij + vlen)
  i_vv:i = zir(ovec + pos)
  i_vv = i_vv + i_v1 * i_h + i_v2 * i_g
  ziw i_vv, ovec + pos
  ii = ii + 1
  if ii < filtsz igoto loop2
  ij = ij + 1
  if ij < vlen igoto loop1
  vlen = vlen * 2
  if vlen < vectsz igoto main
  ndx:i = 0
load:
  sig:i = zir(istart + ndx)
  tablew sig, ndx, vector
  ndx = ndx + 1
  if ndx < vectsz igoto load
  rireturn
perf:
  reinit ini
endin

instr 6             // plays the sound
  vector:i = p4
  sig:a = tablera(vector, 0, 0)
  outall sig
endin

instr 7             // the original sound, for comparison
  sig:a = diskin2:a("wave1.aif", 1)
  outall sig
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 7    0     .5
//ins  strt  dur  filter
i 1    .9    0    1
//ins  strt  dur  vectab
i 2    1     .55  10
//ins  strt  dur  vectab  vecsz  wavsz
i 3    1     .55  10      512    2
//ins  strt  dur  vectab  vecsz
i 5    1     .55  10      512
//ins  strt  dur  vectab
i 6    1     .55  10
</CsScore>
</CsoundSynthesizer>
