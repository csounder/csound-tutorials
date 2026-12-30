<CsoundSynthesizer>
; The same numbers of 1961, shuffled
; Kp index, GFZ Helmholtz Centre for Geosciences, CC BY 4.0. In thirds, as whole numbers from 0 to 27
; 28 different numbers, and 28 tones: four octaves of a major scale. Each number is a tone
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giKp    ftgen 0, 0, -320, -2, 7, 9, 6, 10, 4, 16, 12, 11, 3, 7, 4, 2, 12, 9, 14, 8, 5, 4, 6, 12, 15, 25, 25, 14, 1, 14, 8, 11, \
             8, 10, 9, 6, 2, 8, 10, 12, 15, 10, 8, 8, 11, 13, 6, 20, 6, 11, 19, 3, 13, 23, 2, 7, 11, 13, 8, \
             10, 10, 10, 5, 9, 17, 4, 5, 24, 14, 11, 1, 3, 14, 6, 6, 13, 7, 12, 12, 19, 6, 4, 3, 8, 8, 8, 2, \
             7, 8, 12, 16, 5, 1, 5, 7, 4, 7, 19, 10, 15, 12, 10, 4, 1, 15, 12, 12, 19, 22, 9, 14, 5, 10, 4, \
             18, 12, 10, 5, 5, 1, 10, 15, 6, 8, 6, 16, 1, 4, 14, 7, 4, 5, 1, 17, 7, 3, 3, 2, 9, 22, 9, 1, 3, \
             12, 7, 4, 11, 7, 4, 21, 10, 16, 6, 8, 5, 9, 19, 11, 7, 1, 2, 10, 17, 6, 8, 6, 6, 4, 4, 4, 6, 5, \
             19, 10, 15, 8, 14, 7, 19, 2, 8, 7, 5, 10, 16, 13, 21, 15, 8, 9, 8, 17, 17, 6, 19, 15, 6, 5, 7, \
             8, 1, 12, 3, 8, 9, 8, 15, 9, 3, 12, 13, 5, 4, 3, 19, 7, 7, 10, 5, 3, 3, 10, 17, 7, 3, 5, 10, 8, \
             3, 8, 8, 20, 4, 7, 3, 6, 7, 9, 19, 3, 12, 9, 12, 6, 10, 5, 12, 8, 12, 4, 9, 8, 9, 7, 7, 5, 9, \
             16, 10, 8, 5, 1, 9, 6, 5, 5, 9, 3, 6, 9, 5, 8, 7, 8, 9, 1, 4, 5, 11, 1, 8, 15, 3, 5, 5, 8, 13, \
             4, 3, 1, 21, 6, 9, 4, 8, 18, 14, 17, 18, 6, 9, 18, 8, 23, 25, 7, 3, 1, 9, 14, 11, 5, 25, 9, 6, \
             7, 6, 2, 10, 2, 4, 5, 8, 5
giScale ftgen 0, 0, -7, -2, 0, 2, 4, 5, 7, 9, 11
gaRoom  init 0

instr 1                                 ; reads number after number. The same number again: the tone is held
ipos   = p4
if ipos < 320 then
inum   table ipos, giKp
ilong  = 1
while ipos+ilong < 320 && table:i(ipos+ilong, giKp) == inum do
ilong  = ilong+1
od
ikey   = 40+12*int(inum/7)+table(inum % 7, giScale)
       event_i "i", 2, 0, ilong*.125+.4, ikey, inum/27
       event_i "i", 1, ilong*.125, .1, ipos+ilong
endif
endin

instr 2
ihz    = cpsmidinn(p4)
aenv   expsegr .001, .004, 1, 1.6, .05, .15, .001
asig   = poscil:a(.8, ihz)+poscil:a(expon:a(.35, .5, .001), ihz*4)+poscil:a(expon:a(.12, .12, .001), ihz*10)
asig   = asig*aenv*(.13+.14*p5)
aL, aR pan2 asig, .3+.4*p5
       outs aL, aR
gaRoom = gaRoom+asig*.35
endin

instr 99
aL, aR reverbsc gaRoom, gaRoom, .82, 8000
       outs aL*.8, aR*.8
gaRoom = 0
endin
</CsInstruments>
<CsScore>
i 1  0 .1 0
i 99 0 43
</CsScore>
</CsoundSynthesizer>
