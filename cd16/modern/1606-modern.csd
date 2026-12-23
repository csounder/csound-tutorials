<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1606-modern.csd: Three Encodings of a Sound
// Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

instr 1                          // encodes a sound, adds the error of the net, and decodes it
  code:i = p4                    // encoding 1, 2 or 3
  error:i = 0.99 / p5 / 2        // error for this number of steps
  drum:k = downsamp(diskin2:a("drum.wav", 1) * 32768)
  hat:k = downsamp(diskin2:a("hat.wav", 1) * 32768)
  err:k = rand:k(error)
  if code == 1 then              // linear
    val:k = (drum + 32768) / 65536 + err
    out:k = val * 65536 - 32768
  elseif code == 2 then          // in decibels
    val = dbamp(drum + 32768) / 96 + err
    out = ampdb(val * 96) - 32768
  else                           // the range between the smallest and the largest pattern
    top:k = max:k(drum, hat)
    low:k = min:k(drum, hat)
    if top == low then
      low = -32768
      top = 32768
    endif
    val = (drum - low) / (top - low) + err
    out = val * (top - low) + low
  endif
  outall a(out) / 32768 * p6
endin
</CsInstruments>
<CsScore>
// LINEAR, WITH ALMOST NO ERROR
//ins  strt  dur  code  steps  amp
i 1    0     1.5  1     1000   .7

// LINEAR, TEN STEPS
//ins  strt  dur  code  steps  amp
i 1    2     1.5  1     10     .5

// IN DECIBELS, TEN STEPS. IT IS SO NOISY THAT THE LEVEL IS LOWER
//ins  strt  dur  code  steps  amp
i 1    4     1.5  2     10     .1

// WITH THE RANGE OF THE PATTERNS, TEN STEPS
//ins  strt  dur  code  steps  amp
i 1    6     1.5  3     10     .7
</CsScore>
</CsoundSynthesizer>
