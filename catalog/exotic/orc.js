/* Auto-Tuned Voice, and Other Exotic Vocal Processing: fourteen ways to change a voice. Dr.B & Dr.C, January 2027 */
/* key, name, what it is, knob: name, from, to, start, unit */
export const FX=[['tune','Hard tuning','Each moment jumps to the nearest tone of the scale.','Strict',0,1,1],
['robot','One single tone','No melody any more. Hold a key, and the voice sings this key.','Which tone',33,69,45],
['mouth','Giant or child','The tone stays. Only the mouth grows or shrinks.','Small or large',-1,1,-.7],
['choir','A choir from one person','Two more voices, in the scale or on the keys that you hold.','How many people',0,1,.7],
['voc','The synthesizer speaks','A chord borrows the mouth of the voice: the vocoder.','How bright',0,1,.6],
['whis','Whisper','The same words, without a tone.','How close',0,1,.6],
['hold','Freeze','This one moment stands still, as long as you hold.','Shimmer',0,1,.4],
['stut','Stutter','A small piece, again and again.','How short',0,1,.5],
['back','Backward','The tape turns round.','How fast',.5,2,1],
['slow','Slow and low','As if somebody held the record with a thumb.','How slow',.25,.9,.5],
['phone','Telephone','A very small loudspeaker, and too much of it.','How broken',0,1,.5],
['metal','Metal','The voice is multiplied with a tone.','Which tone',0,1,.4],
['cloud','Cloud','The edges run into each other, and the room has no end.','How large',0,1,.7],
['echo','Throw','The last word flies away.','How long',0,1,.6]];
export const N=FX.length,NUMS=[1,2,3,4,5,6],L=3300;
const row=i=>`kx${i+1}    tablei ksc+${i*129}, 410`;
export const ORC=`giVoice ftgen 401, 0, 0, 1, "voice.wav", 0, 0, 1
giCurve ftgen 402, 0, 0, -1, "tune.wav", 0, 0, 1   ; four curves, one number for each hundredth of a second: how far to the scale, which tone it was, and two more voices
giHands ftgen 410, 0, -${N*129}, -2, 0        ; your hands: ${N} rows with 129 numbers
giChord ftgen 411, 0, -64, -2, 0             ; the chords of the song: four tones for each bar
gaEcho init 0
gaCloud init 0

opcode Hand, k, iki                  ; how much of an effect is on: from the paper, or from your finger
inum, kpos, iglide xin
kx     tablei kpos+inum*129, 410
Sch    sprintf "x%d", inum+1
kl     chnget Sch
kx     portk max(kx, kl), iglide
       xout kx
endop

instr 1                              ; the voice. p4: where we begin, p5: how long it is, p6: how long a bar is
ktb    = p4+timeinsts:k()
ksc    = limit(ktb/p5, 0, 1)*127.999
k1     Hand 0, ksc, .01
k2     Hand 1, ksc, .008
k3     Hand 2, ksc, .03
k4     Hand 3, ksc, .03
k5     Hand 4, ksc, .015
k6     Hand 5, ksc, .015
k7     Hand 6, ksc, .002
k8     Hand 7, ksc, .001
k9     Hand 8, ksc, .001
k10    Hand 9, ksc, .001
k11    Hand 10, ksc, .01
k12    Hand 11, ksc, .01
k13    Hand 12, ksc, .05
k14    Hand 13, ksc, .01
kK1    chnget "key1"                 ; the keys that you hold. 0: nobody plays
kK2    chnget "key2"
kK3    chnget "key3"
; ---- 1. which place of the recording do we hear?
kmode  = (k8 > .5 ? 1 : (k9 > .5 ? 2 : (k10 > .5 ? 3 : 0)))
kpos   init p4
kp0    init p4
kt0    init p4
knew   changed2 kmode
if knew == 1 then
  kp0  = kpos
  kt0  = ktb
endif
kbit   = p6/(kmode == 1 ? 2^(1+int(gkN8*4.99)) : 1)
if kmode == 0 then
  kpn  = ktb
elseif kmode == 1 then
  kpn  = max(kp0-kbit, 0)+frac((ktb-kt0)/kbit)*kbit   ; what has just been said
elseif kmode == 2 then
  kpn  = kp0-(ktb-kt0)*gkN9
else
  kpn  = kp0+(ktb-kt0)*gkN10
endif
kjump  = (abs(kpn-kpos) > .006 ? 1 : 0)
kpos   = limit(kpn, 0, p5)
kage   init 1
kage   = (kjump == 1 ? 0 : kage+ksmps/sr)
aduck  = a(portk((kage < .005 ? 0 : 1), .0016, 1))   ; at each jump, the voice is shut for five milliseconds: no click
apos   interp kpos
asrc   table3 apos*sr, 401
asrc   delay asrc, .004
asrc   = asrc*aduck
; ---- 2. what does it sing?
kn     = limit(kpos*100, 0, ${L-1})
kmov   table kn, 402
kmidi  table kn+${L}, 402
kh1    table kn+${2*L}, 402
kh2    table kn+${3*L}, 402
kmov   = kmov*48
kmidi  = kmidi*128
kvoi   = (kmidi > 20 ? 1 : 0)
kmidi  samphold kmidi, kvoi
kto    = (kK1 > 0 ? kK1 : gkN2)
ksem   = kmov*k1*gkN1
ksem   = ksem*(1-k2)+(kmidi > 20 ? kto-kmidi : 0)*k2
ksem   = limit(ksem, -30, 30)
ksem   portk ksem, .001+gkGlide*.09
fs     pvsanal asrc, 1024, 256, 1024, 1
ft     pvscale fs, semitone(ksem), 1               ; the 1 keeps the mouth: only the tone moves
fm     pvswarp ft, 2^(gkN3*.75*k3), 0              ; and here, only the mouth gets larger or smaller
fm     pvsbandp fm, 60, 90, 7000, 8500             ; above that, only noise of the analysis is left
ff     pvsfreeze fm, (k7 > .5 ? 1 : 0), (k7 > .5 ? 1 : 0)
amain  pvsynth ff
ksh    = k7*gkN7
amain  = amain*(1+ksh*.6*poscil:k(1, 6.5))
; consonants have no tone. They come past all this, straight from the recording
ahi    butterhp delay(asrc, .0232), 6200
amain  = amain+ahi*(1-k7)*.8
; ---- 3. more people
kq1    = (kK2 > 0 ? kK2-kmidi : (kK1 > 0 ? kK1+12-kmidi : ksem+kh1*48))
kq2    = (kK3 > 0 ? kK3-kmidi : (kK1 > 0 ? kK1-12-kmidi : ksem+kh2*48))
fa     pvscale fs, semitone(portk(limit(kq1, -30, 30), .012)), 1
fb     pvscale fs, semitone(portk(limit(kq2, -30, 30), .018)), 1
fa     pvsbandp fa, 60, 90, 6500, 8000
fb     pvswarp fb, .9, 0
fb     pvsbandp fb, 60, 90, 5500, 7000
aa     pvsynth fa
ab     pvsynth fb
aa     vdelay3 aa, 14+3*poscil:a(1, .31), 40
ab     vdelay3 ab, 21+4*poscil:a(1, .23), 40
; ---- 4. the synthesizer speaks, and somebody whispers
kbar   = int(ktb/p6)%16
kc1    table kbar*4, 411
kc2    table kbar*4+1, 411
kc3    table kbar*4+2, 411
kc4    table kbar*4+3, 411
if kK1 > 0 then
  kc1  = kK1-12
  kc2  = kK1
  kc3  = (kK2 > 0 ? kK2 : kK1)
  kc4  = (kK3 > 0 ? kK3 : kK1+12)
endif
ac1    vco2 .25, cpsmidinn(kc1)
ac2    vco2 .25, cpsmidinn(kc2)*1.003
ac3    vco2 .25, cpsmidinn(kc3)*.998
ac4    vco2 .25, cpsmidinn(kc4)*1.001
ano    rand .5
acar   = butterhp((ac1+ac2+ac3+ac4)+ano*.05, 90)+butterhp(ac1+ac2+ac3+ac4, 2200)*gkN5*2
fcar   pvsanal acar*k5, 1024, 256, 1024, 1
fno    pvsanal ano*k6, 1024, 256, 1024, 1
fvo    pvsvoc fs, fcar, 1, 1
fwh    pvsvoc fs, fno, 1, 1
avo    pvsynth fvo
awh    pvsynth fwh
awh    = butterhp(awh, 300)*(1.4+2.2*gkN6)
avo    = avo+ahi*.5
; ---- 5. together
kdry   = (1-k5)*(1-k6)
amid   = amain*kdry+avo*k5*1.5+awh*k6*1.3
aph    = butterhp(butterhp(butterlp(butterlp(amid, 3100), 3100), 480), 480)
aph    = tanh(aph*(3+26*gkN11))*.34
amid   = amid*(1-k11)+aph*k11
amet   = amid*poscil:a(1, 40*2^(gkN12*5))*1.5
amid   = amid*(1-k12*.9)+amet*k12
aside1 = aa*k4*gkN4*.85*(1-k11)
aside2 = ab*k4*gkN4*.85*(1-k11)
amid   = amid*.9
aL     = amid+aside1*.9+aside2*.35
aR     = amid+aside1*.35+aside2*.9
gaL    = gaL+aL
gaR    = gaR+aR
asend  = aL+aR
gaEcho = gaEcho+asend*k14*.5
gaCloud = gaCloud+asend*k13*.5
gaL    = gaL-amid*k13*.5
gaR    = gaR-amid*k13*.5
endin

instr 6                              ; the cloud and the echo. p6: how long a bar is
aec1   init 0
aec2   init 0
aec1   vdelay3 butterlp(butterhp(gaEcho+aec2*(.35+.5*gkN14), 250), 3800), a(p6/4*.75*1000*2), 4000
aec2   vdelay3 butterlp(aec1, 3300), a(p6/4*.75*1000*2), 4000
aco    = gaCloud
fc     pvsanal aco, 2048, 512, 2048, 1
fbl    pvsblur fc, .12+.5*gkN13, .7
abl    pvsynth fbl
aw1, aw2 reverbsc abl*1.6+aco*.2, abl*1.6+aco*.2, .8+.17*gkN13, 7000
gaL    = gaL+aec1*.8+aec2*.25+aw1*1.1
gaR    = gaR+aec1*.25+aec2*.8+aw2*1.1
gaEcho = 0
gaCloud = 0
endin

; ---- a small band below. p4: the tone, p5: how loud
instr 2
as     = poscil:a(1, 47+150*expon:k(1, .035, .01))*expseg:a(1, .25, .001, 1, .001)
gaL    = gaL+as*p5*gkBeat
gaR    = gaR+as*p5*gkBeat
endin
instr 3
as     = butterbp(rand:a(1), 1900, 1500)*expon:a(1, .16, .001)+butterhp(rand:a(.5), 6000)*expon:a(1, .1, .001)
gaL    = gaL+as*p5*gkBeat
gaR    = gaR+as*p5*gkBeat
endin
instr 4
as     = butterhp(rand:a(1), 8500)*expon:a(1, p4, .001)
gaL    = gaL+as*p5*gkBeat*.8
gaR    = gaR+as*p5*gkBeat
endin
instr 5                              ; bass and keys
if p4 < 48 then
  as   = butterlp(vco2(1, cpsmidinn(p4)), 380)*linseg:a(0, .006, 1, p3-.06, .6, .05, 0)
else
  as   = (poscil:a(1, cpsmidinn(p4))+poscil:a(.35, cpsmidinn(p4)*2)*expon:a(1, .5, .05))*linseg:a(0, .01, 1, p3-.2, .25, .19, 0)
endif
aL, aR pan2 as*p5*gkBeat, .5+(p4 < 48 ? 0 : (p4%5-2)*.14)
gaL    = gaL+aL
gaR    = gaR+aR
endin
`;
export const RC=`instr 90                             ; the room, and out
awL, awR reverbsc gaL, gaR, .72, 7000
a1     = (gaL+awL*gkRoom*.35)*gkVol
a2     = (gaR+awR*gkRoom*.35)*gkVol
kpk    max_k abs(a1)+abs(a2), 1, 1
kg     init 1
kto    = (kpk > 1.3 ? 1.3/kpk : 1)
kg     = (kto < kg ? kg+(kto-kg)*.35 : kg+(kto-kg)*.004)
       outs tanh(delay(a1, .005)*a(kg)), tanh(delay(a2, .005)*a(kg))
gaL    = 0
gaR    = 0
endin`;
/* what a voice sings, as four curves in one file */
export const curve4=({P,F},y,a,b)=>{const o=new Float32Array(L*4);for(let i=0;i<L&&i<F;i++){o[i]=(y[i]||0)/4;o[L+i]=P[i]/128;o[2*L+i]=(a[i]||0)/48;o[3*L+i]=(b[i]||0)/48}return o};
