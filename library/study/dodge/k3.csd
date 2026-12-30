<CsoundSynthesizer>
; Dice, 28 sides
; No data: a random number each time
; 28 different numbers, and 28 tones: four octaves of a major scale. Each number is a tone
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giKp    ftgen 0, 0, -320, -2, 27, 20, 2, 10, 25, 1, 26, 2, 27, 4, 20, 25, 11, 26, 2, 26, 7, 23, 1, 19, 25, 10, 7, 9, 23, 11, \
             10, 2, 16, 3, 23, 19, 11, 13, 5, 5, 8, 12, 4, 13, 23, 25, 2, 3, 17, 7, 2, 9, 5, 10, 23, 6, 3, 1, \
             1, 17, 25, 23, 5, 26, 5, 17, 20, 10, 9, 7, 23, 16, 15, 3, 18, 22, 2, 4, 23, 4, 7, 10, 6, 13, 5, \
             5, 4, 24, 14, 1, 22, 14, 18, 21, 19, 9, 13, 26, 13, 18, 21, 23, 11, 22, 18, 22, 15, 27, 11, 23, \
             27, 24, 16, 5, 9, 8, 21, 15, 26, 4, 26, 26, 8, 15, 20, 16, 17, 25, 16, 9, 25, 6, 18, 16, 12, 24, \
             4, 26, 15, 20, 15, 3, 9, 12, 1, 1, 27, 11, 16, 9, 11, 12, 22, 0, 19, 4, 26, 22, 0, 2, 26, 5, 14, \
             18, 4, 24, 26, 13, 18, 20, 18, 3, 11, 16, 1, 19, 22, 20, 11, 11, 3, 10, 20, 3, 15, 26, 5, 20, 7, \
             15, 11, 18, 11, 11, 24, 25, 13, 11, 23, 20, 21, 1, 23, 4, 22, 21, 20, 10, 1, 1, 7, 16, 11, 15, \
             11, 15, 17, 5, 9, 4, 20, 8, 25, 0, 25, 14, 23, 9, 18, 21, 8, 14, 26, 9, 9, 12, 27, 15, 14, 21, \
             20, 2, 15, 20, 14, 10, 4, 18, 23, 3, 11, 22, 19, 21, 14, 11, 15, 18, 12, 6, 17, 16, 22, 18, 5, \
             25, 4, 16, 26, 1, 2, 17, 25, 21, 24, 9, 6, 4, 20, 12, 8, 25, 6, 3, 0, 1, 14, 22, 26, 6, 10, 10, \
             0, 0, 23, 0, 23, 4, 18, 9, 20, 9, 0, 1, 26, 6, 10, 10, 27, 2, 13, 7, 27, 0, 27, 21, 3, 16, 16, \
             6, 15, 24, 22, 26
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
