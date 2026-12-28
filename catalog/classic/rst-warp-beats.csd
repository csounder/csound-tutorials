<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-warp-beats.csd: Warp Beats
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Warp Beats: a new tempo for a drum loop, without a new pitch
; made for this library by Dr.B & Dr.C, December 2026
; The way a sampler does it: cut the loop at the sixteenths, and give each slice a new place.
; When the tempo is slower there is a gap, and the end of the slice fills it, forward and back.

          seed      0
giDrum    ftgen     1, 0, 0, 1, "drumsMlp.wav", 0, 0, 1 ; two seconds, one bar

          instr     1
icps      =         p4                      ; Pitch: 261.63 is the pitch of the recording
iamp      =         p5                      ; Loudness
ktempo    init      .7                      ; Tempo, .25 to 2
kgrid     init      16                      ; Slices in a bar, 4 to 32
kfill     init      2                       ; The gap, 0 to 2: silence | loop | forward and back
kshuf     init      0                       ; Shuffle the slices, 0 to 1
kback     init      0                       ; Some slices backwards, 0 to 1
irate     =         icps / 261.6256
ilen      =         ftlen(giDrum)
kbeat     init      0
kold      init      -1
kenv      linsegr   0, .003, 1, .05, 0
kbeat     =         (kbeat + ktempo * ksmps / ilen) % 1
know      =         int(kbeat * int(kgrid))
          if know != kold then
kold      =         know
kdice1    random    0, 1
kdice2    random    0, int(kgrid)
kdice3    random    0, 1
kwhich    =         (kdice1 < kshuf ? int(kdice2) : know)
kback2    =         (kdice3 < kback ? 1 : 0)
kslice    =         ilen / int(kgrid)
          event     "i", 2, 0, ilen / sr / int(kgrid) / ktempo + .004, kwhich * kslice, kslice, irate, iamp * kenv, int(kfill), kback2
          endif
          endin

          instr     2                       ; one slice
ifrom     =         p4
isize     =         p5
irate     =         p6
ifill     =         p8
aidx      line      0, p3, p3 * irate * sr  ; how many samples have gone by
ihalf     =         isize * .5
aover     =         aidx - isize            ; past the end of the slice?
aloop     =         aover % ihalf
aturn     =         (aover / ihalf) % 2     ; which way: back first, and then forward
kover     downsamp  aover
kturn     downsamp  aturn
          if kover < 0 then
aread     =         aidx
amul      =         1
          elseif ifill == 0 then
aread     =         isize
amul      =         0
          elseif ifill == 1 then
aread     =         ihalf + aloop
amul      =         .8
          else
aread     =         (kturn < 1 ? isize - aloop : ihalf + aloop)
amul      =         .8
          endif
aread     =         (p9 == 1 ? isize - aread : aread)
asig      table3    ifrom + aread, giDrum
kfade     linseg    0, .001, 1, p3 - .005, 1, .004, 0
asig      *=        amul * tonek:k(kfade, 2000) * p7
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0   8   261.63 .8
i 1 8.2 5.7 196    .8
i 1 14  5.7 392    .7
e
</CsScore>
</CsoundSynthesizer>
