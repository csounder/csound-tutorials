/* The Wheel of Time: drums, a drone, a plucked string and a voice. Dr.B & Dr.C, January 2027 */
export const ST={N:['na','bright, at the rim',1],T:['tin','soft and ringing',1],U:['tun','open and deep',1],G:['ge','the big drum, it bends',1],K:['ke','the flat hand',0],R:['te','short and dry',0]};
export const BOL={dha:'NG',dhin:'TG',na:'N',ta:'N',tin:'T',tun:'U',tu:'U',ge:'G',ke:'K',kat:'K',te:'R',ti:'R',ka:'K',dhi:'TG',dhage:'N,G',tirakita:'R,K,R,K'};
/* name: [parts of the cycle, which part is the empty one, the words, how it is called] */
export const TALA={tintal:['Tintal',[4,4,4,4],[2],'dha dhin dhin dha dha dhin dhin dha dha tin tin ta ta dhin dhin dha','Sixteen beats. The one that everybody learns first.'],jhaptal:['Jhaptal',[2,3,2,3],[2],'dhi na dhi dhi na ti na dhi dhi na','Ten beats. It limps, and it is proud of it.'],rupak:['Rupak',[3,2,2],[0],'tin tin na dhi na dhi na','Seven beats. Here the empty place comes first, on the One.'],ektal:['Ektal',[2,2,2,2,2,2],[1,3],'dhin dhin dhage tirakita tun na kat ta dhage tirakita dhin na','Twelve beats, often very slow.'],keherva:['Keherva',[4,4],[1],'dha ge na ti na ke dhi na','Eight beats. Songs, films, weddings.'],dadra:['Dadra',[3,3],[1],'dha dhin na dha tin na','Six beats. It sways.'],own:['My own wheel',[4,3,4],[1],'','You say how it is divided.']};
export const RAGA={yaman:['Yaman, for the evening',[0,2,4,6,7,9,11]],bhupali:['Bhupali, five tones',[0,2,4,7,9]],bhairav:['Bhairav, for the early morning',[0,1,4,5,7,8,11]],kafi:['Kafi, for spring',[0,2,3,5,7,9,10]],bhairavi:['Bhairavi, for the end',[0,1,3,5,7,8,10]]};
export const NUMS=[1,2,3,4];
export const ORC=`opcode Put, 0, aii                       ; out, and into the room
asig, ipan, ig xin
aL, aR  pan2 asig*ig*.62, ipan
gaL     = gaL+aL
gaR     = gaR+aR
endop

instr 1                                ; the drums. p4: which stroke (1 na, 2 tin, 3 tun, 4 ge, 5 ke, 6 te), p5: loudness, p6: the tone of the small drum
icps    = cpsmidinn(p6)
if p4 <= 3 then                        ; the small drum is tuned. The black spot in its skin makes its partials harmonic
  p3    = .9
  i1    = (p4 == 1 ? .12 : (p4 == 2 ? .5 : 1))
  i2    = (p4 == 1 ? .75 : (p4 == 2 ? .8 : .35))
  i3    = (p4 == 1 ? .9 : (p4 == 2 ? .25 : .12))
  idec  = (p4 == 3 ? .5 : .38)
  ab    = expseg:a(1, .0025, .4, .01, .001, p3, .001)*pinker()
  a1    = poscil:a(i1, icps*expon:k(1.02, .06, 1))*expon:a(1, idec, .05)
  a2    = poscil:a(i2, icps*2.0)*expon:a(1, idec*.8, .05)
  a3    = poscil:a(i3, icps*3.01)*expon:a(1, idec*.6, .05)
  a4    = poscil:a(i3*.5, icps*4.03)*expon:a(1, idec*.4, .05)
  asig  = (a1+a2+a3+a4)*.42+butterhp(ab, 1800)*.9
  Put asig*linseg:a(0, .0008, 1, p3-.05, 1, .04, 0), .42, p5*.62
elseif p4 == 4 then                    ; the big drum: the heel of the hand pushes, and the tone goes up
  p3    = .95
  kf    = 62+46*p5*(1-expon:k(1, .22, .02))
  a1    = poscil:a(1, kf)*expon:a(1, .55, .08)+poscil:a(.3, kf*2.02)*expon:a(1, .2, .05)
  ab    = butterlp(pinker(), 900)*expon:a(1, .012, .01)
  asig  = tanh((a1+ab)*1.6)*.62
  Put asig*linseg:a(0, .0015, 1, p3-.06, 1, .05, 0), .58, p5*.95
else                                   ; the flat hand, and the dry fingers
  p3    = .14
  ab    = pinker()*expon:a(1, (p4 == 5 ? .05 : .03), .01)
  asig  = butterbp(ab, (p4 == 5 ? 420 : 1100), (p4 == 5 ? 500 : 900))*3.2
  Put asig*linseg:a(0, .0008, 1, p3-.03, 1, .02, 0), (p4 == 5 ? .6 : .44), p5*.8
endif
endin

instr 2                                ; a string that buzzes: its bridge is curved, so the partials run down one after another. p4: tone, p5: loudness, p6: from which tone it is pulled
icps    = cpsmidinn(p4)
kcps    = icps*semitone((p6-p4)*linseg:k(1, .05, 1, .09, 0, p3, 0))
idur    = p3
kmul    = .35+.5*expon:k(1, idur*.7+.1, .12)
a1      gbuzz .5, kcps, limit(int(8000/icps), 4, 50), 1, kmul, -1
a2      gbuzz .3, kcps*1.0015, limit(int(8000/icps), 4, 50), 1, kmul*.9, -1
asig    = butterhp(a1+a2, 120)*expon:a(1, idur+.25, .03)*linseg:a(0, .002, 1, idur-.03, 1, .025, 0)
        Put asig, .62, p5*.5
endin

instr 3                                ; the drone: four strings, one after another, without end. p4: tone, p5: loudness, p6: left to right
icps    = cpsmidinn(p4)
ksw     = expseg:k(.25, .25, .88, p3*.55, .6, p3, .3)
a1      gbuzz .5, icps, limit(int(7000/icps), 4, 60), 1, ksw, -1
a2      gbuzz .35, icps*1.0011, limit(int(7000/icps), 4, 60), 1, ksw*.96, -1
asig    = (a1+a2)*linseg:a(0, .03, 1, p3*.35, .55, p3*.6, 0)
        Put asig, p6, p5*.3
endin

instr 4                                ; a voice that slides, before time begins. p4: to which tone, p5: loudness, p6: from which tone
kline   = linseg:k(p6, min(.35, p3*.35), p4, p3, p4)+.22*poscil:k(1, 5)*linseg:k(0, p3*.5, 0, p3*.3, 1, p3*.2, 1)
kcps    = cpsmidinn(kline)
a1      vco2 .4, kcps
an      pinker
asig    = butterbp(a1, 640, 260)*1.2+butterbp(a1, 1180, 340)*1+butterbp(a1, 2600, 500)*.5+butterbp(an, 2500, 2000)*.03
asig    = asig*linseg:a(0, min(.15, p3*.3), 1, p3*.4, .8, p3*.3, 0)
        Put asig, .45, p5*.62
endin
`;
