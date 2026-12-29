/* A prepared piano string in Csound: weights and dampers at a place of the string, one resonator for each partial. Dr.B & Dr.C, December 2026 */
export const ORC=`opcode Strings, a, aakiiiiiiiii       ; one partial after the other. p1 and p2 are the places of two things
  ain, aham, kage, icps, ivel, iamt, ik1, ip1, ik2, ip2, iclean, in6 xin
  inum   = in6
  if0    = icps*inum*sqrt(1+.00006*2^((icps/500))*inum*inum)
  is1    = sin(3.14159265*inum*ip1)^2 ; 0: a partial with a node here does not feel it at all
  is2    = sin(3.14159265*inum*ip2)^2
  imas   = iamt*(is1*table(ik1, giMu)+is2*table(ik2, giMu))
  idmp   = iamt*(is1*table(ik1, giR)+is2*table(ik2, giR))*2*(icps/220)^.3
  ihz    = if0/sqrt(1+2*imas)        ; a weight makes it lower, and no longer harmonic
  iown   = .28*(icps/110)^.72*(1+.02*inum^1.6) ; how fast it dies away by itself
  isig   = iown+idmp
  iamp   = sin(3.14159265*inum*.125)*exp(-if0/(500+5200*ivel*ivel))/inum^.35
  asum   = ain
  if abs(iamp) > .003 && ihz < 13500 then
    if kage*isig < 9 then            ; what has died away is no longer calculated
      a1   mode aham, ihz, 3.14159265*ihz/isig
      asum = asum+a1*(iamp*(2-.6*iclean)*(1-(ihz/20000)^2))
    endif
    if iclean > 0 && inum < 10 then
      if kage*iown < 9 then
        a2 mode aham, if0*1.0006, 3.14159265*if0/iown
        asum = asum+a2*(iamp*.84*iclean)
      endif
    endif
  endif
  if inum < 20 && if0 < 11000 then
    asum Strings asum, aham, kage, icps, ivel, iamt, ik1, ip1, ik2, ip2, iclean, in6+1
  endif
         xout asum
endop

instr 1                              ; p4 key, p5 how hard, p6 place, p7 soft pedal, p8 to p11 what is in the strings, and where
icps   = cpsmidinn(p4)
iamt   = i(gkAmt)
iall   = max(table(p8, giAll), table(p10, giAll))
iclean = (p7 > 0 || iall > 0 || p4 < 34 ? 0 : 1) ; between strings 2 and 3, the first string stays free
iclean = (p8+p10 == 0 ? 0 : iclean*min(1, iamt))
asum   = a(0)
aham   mpulse 1, 0                   ; the hammer
kage   timeinsts
asum   Strings asum, aham, kage, icps, p5, iamt, p8, p9, p10, p11, iclean, 1
; what is loose, rattles as long as the string swings far enough
irat   = iamt*max(table(p8, giRat), table(p10, giRat))
iwho   = (table(p10, giRat) > table(p8, giRat) ? p10 : p8)
ifr    = table(iwho, giFr)
if irat > 0 then
  ahit = limit(abs(asum)-.25, 0, 2)
  anoi rand 1, 2, 1
  ahit = ahit*(.35+.65*anoi)
  arat butterbp ahit, ifr, ifr*.8
  arat = arat+mode:a(ahit, ifr*1.31, 30)*.02
else
  arat = a(0)
endif
; the thing itself, and the hammer on the wood
irng   = iamt*(table(p8, giRing)+table(p10, giRing))*p5
if2    = (p8 > 0 ? table(p8, giFr) : 1000)
aobj   = poscil(irng, if2)*expon:a(1, .16, .01)+poscil(irng*.6, if2*1.83)*expon:a(1, .1, .01)
anoi2  rand 1, 2, 1
aknk   butterlp anoi2*linseg:a(0, .002, 1, .05, 0, 1, 0), 260+5*p4
asig   = (asum*.3+arat*irat*2.4+aobj*.16+aknk*(.35+.35*iall)*p5)*(.15+.85*p5)*(.62+.006*p4)
asig   = asig*linseg:a(1, max(p3-.09, .01), 1, .09, 0)
asig   = tanh(asig*1.8)*.8
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin`;
