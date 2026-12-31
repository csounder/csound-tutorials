<CsoundSynthesizer>
; Forty seconds in a few hundred letters. Dr.B & Dr.C
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
seed 7
gaL init 0
gaR init 0
giS ftgen 0,0,64,-2,0,2,3,5,7,9,10,12,14,15,17,19
instr 1
kt metro 5.5
if kt == 1 then
 event "i",2,0,2.5,table:k(int(random:k(0,11.9)),giS)+59+int(oscil:k(1.99,.05))*5,random:k(.09,.26)
endif
if metro(.2) == 1 then
 event "i",3,0,7,table:k(int(random:k(0,6)),giS)+35
endif
endin
instr 2
a1 pluck p5,cpsmidinn(p4),cpsmidinn(p4),0,1
a1 *= linseg:a(1,p3-.1,1,.1,0)
aL,aR pan2 a1,random:i(.1,.9)
gaL += aL
gaR += aR
endin
instr 3
a1 vco2 linseg:k(0,3,.08,p3-3,0),cpsmidinn(p4)
a1 moogladder a1,linseg:k(200,3,1300,p3-3,200),.3
gaL += a1
gaR += a1
endin
instr 9
aL,aR reverbsc gaL,gaR,.88,9000
kf linseg 1,p3-6,1,6,0
outs (gaL+aL*.35)*kf,(gaR+aR*.35)*kf
clear gaL,gaR
endin
</CsInstruments>
<CsScore>
i1 0 34
i9 0 40
</CsScore>
</CsoundSynthesizer>
