<CsoundSynthesizer>
; 1961, from 1961-06-18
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

giKp    ftgen 0, 0, -320, -2, 4, 5, 6, 9, 8, 10, 10, 13, 7, 9, 6, 5, 3, 2, 6, 5, 5, 7, 7, 5, 1, 6, 10, 12, 15, 14, 13, 17, 17, \
             13, 15, 21, 21, 17, 14, 15, 12, 15, 16, 15, 11, 5, 3, 2, 5, 8, 6, 7, 7, 6, 3, 3, 4, 4, 5, 4, 5, \
             5, 4, 9, 6, 6, 6, 10, 4, 3, 1, 1, 9, 6, 6, 2, 1, 5, 9, 9, 8, 4, 1, 1, 1, 3, 4, 5, 5, 4, 2, 3, \
             10, 19, 14, 10, 8, 6, 6, 5, 7, 4, 2, 1, 1, 1, 3, 4, 8, 8, 8, 9, 6, 8, 1, 3, 4, 7, 8, 7, 5, 10, \
             11, 9, 5, 6, 10, 12, 13, 12, 7, 4, 7, 4, 5, 7, 9, 8, 9, 16, 18, 19, 12, 12, 15, 14, 9, 12, 9, \
             12, 8, 7, 6, 14, 8, 7, 12, 8, 10, 9, 10, 8, 5, 2, 5, 6, 8, 8, 8, 7, 5, 8, 7, 7, 11, 6, 4, 8, 3, \
             2, 8, 12, 11, 8, 8, 10, 5, 6, 9, 6, 4, 4, 4, 8, 8, 7, 5, 3, 8, 3, 3, 1, 4, 1, 1, 3, 2, 19, 24, \
             25, 23, 19, 14, 9, 20, 25, 22, 20, 19, 12, 9, 14, 9, 9, 13, 7, 14, 14, 17, 12, 8, 7, 10, 10, 11, \
             8, 9, 8, 7, 11, 13, 7, 19, 19, 15, 19, 18, 15, 23, 21, 17, 19, 18, 14, 4, 1, 5, 3, 3, 4, 6, 9, \
             10, 6, 5, 9, 12, 16, 15, 17, 17, 8, 10, 12, 12, 8, 8, 8, 11, 9, 8, 8, 2, 3, 3, 3, 5, 10, 11, 15, \
             11, 9, 6, 10, 10, 10, 10, 7, 4, 7, 12, 10, 10, 9, 7, 5, 6, 7, 12, 11, 5, 6, 5, 3, 16, 16, 12, \
             13, 25, 25, 18, 16, 19, 22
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
