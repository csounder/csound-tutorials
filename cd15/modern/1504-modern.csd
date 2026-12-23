<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1504-modern.csd: A Modest Denoiser
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 8192
nchnls = 2
0dbfs = 1

// standard 4: daubechies
giF1@global:i = ftgen(1, 0, 4, -2, 0.4829629131445341, 0.8365163037378079, 0.2241438680420134, -0.1294095225512604)
// standard 10
giF2@global:i = ftgen(2, 0, 16, -2, 0.160102397974, 0.603829269797, 0.724308528438, 0.138428145901, -0.242294887066, -0.032244869585, 0.077571493840, -0.006241490213, -0.012580751999, 0.003335725285)
// standard 12
giF3@global:i = ftgen(3, 0, 16, -2, 0.111540743350, 0.494623890398, 0.751133908021, 0.315250351709, -0.226264693965, -0.129766867567, 0.097501605587, 0.027522865530, -0.031582039318, 0.000553842201, 0.004777257511, -0.001077301085)
// the mirror of the filter
giF4@global:i = ftgen(4, 0, 16, -7, 0, 16, 0)
gmirr@global:i = 4
// the size of each filter
giF5@global:i = ftgen(5, 0, 4, -2, 4, 10, 12)
gszt@global:i = 5
// the signal
giF6@global:i = ftgen(6, 0, 8192, -7, 0, 8192, 0)
gvect@global:i = 6
gvecsz@global:i = 8192
gstrw@global:i = 0
zakinit 1, 8192

instr 1  // initialize filters
  filter:i = p4
  filtsz:i = table:i(filter - 1, gszt)
  ndx:i = 0
loop:
  fil:i = table:i(filtsz - ndx - 1, filter)
  tablew (frac((ndx + 1) / 2) == 0 ? 1 : -1) * fil, ndx, gmirr
  ndx = ndx + 1
  if ndx < filtsz igoto loop
  gfilt@global:i = filter
  gfilsz@global:i = filtsz
endin

instr 2  // reads the sound
  sig:a = diskin2:a("wave2.aif", 1)
  ndx:k = 0
  ndx = tablewa(gvect, sig, 0)
endin

instr 3  // convolve and decimate
  wavsz:i = p4
  igoto perf
ini:
  vector:i = gvect
  vlen:i = gvecsz
main:
  ii:i = 0
loop1:
  ij:i = 0
  sumh:i = 0
  sumg:i = 0
loop2:
  pos:i = 2 * ii + ij - int((2 * ii + ij) / vlen) * vlen
  i_h:i = table:i(ij, gfilt)
  i_g:i = table:i(ij, gmirr)
  i_v:i = table:i(pos, vector)
  sumh = sumh + i_h * i_v
  sumg = sumg + i_g * i_v
  ij = ij + 1
  if ij < gfilsz igoto loop2
  ziw sumh, gstrw + ii
  ziw sumg, gstrw + (vlen / 2) + ii
  ii = ii + 1
  if ii < vlen / 2 igoto loop1
  ndx:i = 0
load:
  sig:i = zir(gstrw + ndx)
  tablew sig, ndx, vector
  ndx = ndx + 1
  if ndx < vlen igoto load
  vlen = vlen / 2
  if vlen >= wavsz igoto main
  glen@global:i = vlen
  rireturn
perf:
  reinit ini
endin

instr 4  // shrinks the coefficients
  sigma:i = p4
  vector:i = gvect
  thrsh:i = sqrt(2 * log(gvecsz)) * (sigma / sqrt(gvecsz))
  ndx:k = 0
loop:
  coef:k = table:k(ndx, vector)
  new:k = (coef == 0 ? 1 : coef / abs(coef))
  new = new * (abs(coef) > thrsh ? abs(coef) - thrsh : 0)
  tablew new, ndx, vector
  ndx = ndx + 1
  if ndx < gvecsz kgoto loop
endin

instr 5  // anticonvolve
  igoto perf
ini:
  vector:i = gvect
  vlen:i = glen
main:
  ii:i = 0
loop0:
  ziw 0, gstrw + ii
  ii = ii + 1
  if ii < vlen * 2 igoto loop0
  ij:i = 0
loop1:
  ii = 0
loop2:
  pos:i = 2 * ij + ii - int((2 * ij + ii) / (2 * vlen)) * 2 * vlen
  i_h:i = table:i(ii, gfilt)
  i_g:i = table:i(ii, gmirr)
  i_v1:i = table:i(ij, vector)
  i_v2:i = table:i(ij + vlen, vector)
  i_vv:i = zir(gstrw + pos)
  i_vv = i_vv + i_v1 * i_h + i_v2 * i_g
  ziw i_vv, gstrw + pos
  ii = ii + 1
  if ii < gfilsz igoto loop2
  ij = ij + 1
  if ij < vlen igoto loop1
  ndx:i = 0
load:
  sig:i = zir(gstrw + ndx)
  tablew sig, ndx, vector
  ndx = ndx + 1
  if ndx < vlen * 2 igoto load
  vlen = vlen * 2
  if vlen < gvecsz igoto main
  rireturn
perf:
  reinit ini
endin

instr 6  // plays the sound
  sig:a = tablera(gvect, 0, 0)
  outall sig
endin

instr 7  // the original sound, for comparison
  sig:a = diskin2:a("wave2.aif", 1)
  outall sig
endin
</CsInstruments>
<CsScore>
// THE NOISY SOUND
//ins  strt  dur
i 7    0     .5
//ins  strt  dur  filter
i 1    .5    0    3

// THE SOUND WITHOUT THE NOISE
//ins  strt  dur
i 2    1     .7
//ins  strt  dur  wavsz
i 3    1     .7   2
//ins  strt  dur  sigma
i 4    1     .7   0.55
//ins  strt  dur
i 5    1     .7
//ins  strt  dur
i 6    1     .7
</CsScore>
</CsoundSynthesizer>
