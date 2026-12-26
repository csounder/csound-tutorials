<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-glass-break.csd: Vitreous Intermission
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; GENERAL SETTINGS
giRtmUnrein =         .5                   ; unpreciseness of rhythm (always < 1!)
giGrundtonMin =         8                  ; minimal base pitch (8 = middle c)
giGrundtonMax =         9                  ; maximal base pitch
giMinAnzEreignisse =         25            ; minimal and ..
giMaxAnzEreignisse =         35            ; ... maximal number of notes in base states
giFqsUnrein =         .5                   ; maximal possible frequency deviation of partials (1 = '100%')
giDbEreigMin =         -18                 ; minimal and ...
giDbEreigMax =         -6                  ; ...maximal volume (dB)
giOktStreu =         1/2                   ; deviation arond central tone
giDbStreu =         12                     ; maximal spread of volume (dB) in one group
giMinParts =         3                     ; minimal number of partials
giMaxOffset =         5                    ; maximale offset of partials
giKurvMin =         -9                     ; minimal and ...
giKurvMax =         -3                     ; maximal value for shape of envelope curve
giAttMin  =         .006                   ; minimal and ...
giAttMax  =         .01                    ; maximal duration of attack
giMaxAbwEinsatz =         1/2              ; maximal deviation of pauses between events (1/2 = a pause of 60 seconds can deviate between 30 und 90 seconds)

giKlngFq  ftgen     0, 0, -10, -2, 1.89, 2.76, 4.84, 1.38, 3.91, 1.94, 2.96, 13.07, 17.52, 12.51
giKlngFqA ftgen     0, 0, -10, -2, 0       ; fuer klangfarbe A
giKlngFqB ftgen     0, 0, -10, -2, 0       ; fuer klangfarbe B
giSpielFq ftgen     0, 0, -10, -2, 0       ; der ftab der aktuell gespielt wird
giKlngAmp ftgen     0, 0, -10, -2, 1, .67, 1, 1.8, 2.67, 1.67, 1.46, .5, .5, .3

; ftables fÃ¼r ereignisse
giEinsAbst ftgen     0, 0, -7, -2, 3/2, 1, 1/2, 1/3, 1/4, 1/6, 1/8
giDauern  ftgen     0, 0, -8, -2, 6, 4, 3, 2, 3/2, 1, 2/3, 1/2
giRtmTabA ftgen     0, 0, 32, 2, 0         ; an index 0 die anzahl der toene
giRtmTabB ftgen     0, 0, 32, 2, 0         ; an index 0 die anzahl der toene
giSchritteAB ftgen     0, 0, -7, -2, 6, 8, 12, 16, 20, 24, 28 ; anzahl der moeglichen schritte zwischen A und B
giSpielRtm ftgen     0, 0, 64, 2, 0        ; rhythmus enthaelt den aktuellen rtm (index 0 = laenge)

; der text der im anzeigenspiel permutiert wird
gS_AnzText =         "another space"

giSin     ftgen     0, 0, 1024, 10, 1
          seed      0

          opcode    TabPermRand_i, i, i
; permuts randomly the values of the input table and creates an output table for the result
iTabin    xin
itablen   =         ftlen(iTabin)
iTabout   ftgen     0, 0, -itablen, 2, 0   ; create empty output table
iCopy     ftgen     0, 0, -itablen, 2, 0   ; create empty copy of input table
          tableicopy iCopy, iTabin         ; write values of iTabin into iCopy
icplen    init      itablen                ; number of values in iCopy
indxwt    init      0                      ; index of writing in iTabout
loop:
indxrd    random    0, icplen - .0001      ; random read index in iCopy
indxrd    =         int(indxrd)
ival      tab_i     indxrd, iCopy          ; read the value
          tabw_i    ival, indxwt, iTabout  ; write it to iTabout
shift:                                     ; shift values in iCopy larger than indxrd one position to the left
          if indxrd < icplen-1 then        ; if indxrd has not been the last table value
ivalshft  tab_i     indxrd+1, iCopy        ; take the value to the right ...
          tabw_i    ivalshft, indxrd, iCopy ; ... and write it to indxrd position
indxrd    =         indxrd + 1             ; then go to the next position
          igoto shift                      ; return to shift and see if there is anything left to do
          endif
indxwt    =         indxwt + 1             ; increase the index of writing in iTabout
          loop_gt   icplen, 1, 0, loop     ; loop as long as there is a value in iCopy
          ftfree    iCopy, 0               ; delete the copy table
          xout      iTabout                ; return the number of iTabout
          endop

          opcode    TbDmpSmpS, 0, iiSo
; prints the content of a table in a simple way, with an additional string as 'introduction'
ifn, iprec, String, ippr xin               ; function table, float precision while printing, String, parameters per row (maximum =32)
ippr      =         (ippr == 0 ? 10 : ippr)
iend      =         ftlen(ifn)
indx      =         0
Sformat   sprintf   "%%.%df, ", iprec
Sdump     sprintf   "%s[", String
loop:
ival      tab_i     indx, ifn
Snew      sprintf   Sformat, ival
Sdump     strcat    Sdump, Snew
imod      =         (indx+1) % ippr
          if imod == 0 && indx != iend-1 then
Sdump     =         ""
          endif
          loop_lt   indx, 1, iend, loop
ilen      strlen    Sdump
Slast     strsub    Sdump, 0, ilen-2
          endop

          opcode    TbDmpS, 0, iSojjo
; prints the content of a table in a simple way, with an additional string as 'introduction'
ifn, String, istart, iend, iprec, ippr xin ; function table, first index to print, first index not to be printed (-1 =whole table), float precision while printing, String, parameters per row (maximum = 32)
ippr      =         (ippr == 0 ? 10 : ippr)
iend      =         (iend == -1 ? ftlen(ifn) : iend)
iprec     =         (iprec == -1 ? 3 : iprec)
indx      =         istart
Sformat   sprintf   "%%.%df, ", iprec
Sdump     sprintf   "%s[", String
loop:
ival      tab_i     indx, ifn
Snew      sprintf   Sformat, ival
Sdump     strcat    Sdump, Snew
imod      =         (indx+1-istart) % ippr
          if imod == 0 && indx != iend-1 then
Sdump     =         ""
          endif
          loop_lt   indx, 1, iend, loop
ilen      strlen    Sdump
Slast     strsub    Sdump, 0, ilen-2
          endop

          opcode    TbRndEl_i, i, ii
; holt ein zufÃ¤lliges element von ift bei der initialisierung
ift, iftlen xin
indx      rnd31     iftlen/2, 0
indx      =         int(indx + iftlen/2 - .001)
iel       tab_i     indx, ift
          xout      iel
          endop

          opcode    TabSer, i, iopo
; erzeugt eine tabelle mit iSiz elementen, wie python range()
iSiz, iStart, iIncr, iTabNum xin
iTab      ftgen     iTabNum, 0, -iSiz, 2, 0
indx      =         0
fill:
          tabw_i    iStart, indx, iTab
iStart    =         iStart + iIncr
          loop_lt   indx, 1, iSiz, fill
          xout      iTab
          endop

          opcode    PermSer, i, iopo
; TabSer mit zufaellig permutierten elementen
iSiz, iStart, iIncr, iTabNum xin
iCopy     ftgen     iTabNum, 0, -iSiz, 2, 0
indx      =         0
fill:
          tabw_i    iStart, indx, iCopy
iStart    =         iStart + iIncr
          loop_lt   indx, 1, iSiz, fill
itablen   =         iSiz
iTabout   ftgen     0, 0, -itablen, 2, 0   ; create empty output table
icplen    init      itablen                ; number of values in iCopy
indxwt    init      0                      ; index of writing in iTabout
loop:
indxrd    random    0, icplen - .0001      ; random read index in iCopy
indxrd    =         int(indxrd)
ival      tab_i     indxrd, iCopy          ; read the value
          tabw_i    ival, indxwt, iTabout  ; write it to iTabout
shift:                                     ; shift values in iCopy larger than indxrd one position to the left
          if indxrd < icplen-1 then        ; if indxrd has not been the last table value
ivalshft  tab_i     indxrd+1, iCopy        ; take the value to the right ...
          tabw_i    ivalshft, indxrd, iCopy ; ... and write it to indxrd position
indxrd    =         indxrd + 1             ; then go to the next position
          igoto shift                      ; return to shift and see if there is anything left to do
          endif
indxwt    =         indxwt + 1             ; increase the index of writing in iTabout
          loop_gt   icplen, 1, 0, loop     ; loop as long as there is a value in iCopy
          ftfree    iCopy, 0               ; delete the copy table
          xout      iTabout                ; return the number of iTabout
          endop

          opcode    TabMemk, k, kikk
; ob kval in ift vorkommt
kval, ift, kndxstrt, kndxend xin
kpos      =         -1
          if kndxend == 0 kgoto end
loop:
kftel     tab       kndxstrt, ift
          if kftel == kval then
kpos      =         kndxstrt
          kgoto end
          endif
          loop_lt   kndxstrt, 1, kndxend, loop
end:
          xout      kpos
          endop

          opcode    TabUnrein, 0, iii
; veraendert die werte in iTabSrc nach massgabe von iUnrein und schreibt sie in iTabDst
iTabSrc, iTabDst, iUnrein xin
iLen      tableng   iTabSrc
indx      =         0
loop:
iVal      tab_i     indx, iTabSrc
iFac      random    -iUnrein, iUnrein
iValNeu   =         iVal * 2^iFac
          tabw_i    iValNeu, indx, iTabDst
          loop_lt   indx, 1, iLen, loop
          endop

          opcode    TabLinIntpk, 0, kkiii
; interpoliert linear zwischen den werten in iftin1 und iftin2 und schreibt das resultat in iftout
knschritte, kschrittnr, iftin1, iftin2, iftout xin
ilen      tableng   iftout                 ; alle drei tabellen muessen gleich lang sein
kndx      =         0
loop:
kval1     tab       kndx, iftin1
kval2     tab       kndx, iftin2
kvalout   =         kval1+ kschrittnr * (kval2-kval1) / knschritte
          tabw      kvalout, kndx, iftout
          loop_lt   kndx, 1, ilen, loop
          endop

          opcode    ToAsciiTab, ii, S
; creates a table containg the ASCII numbers of the input string
Sin       xin
ilen      strlen    Sin
iFtOut    ftgen     0, 0, -ilen, -2, 0
ipos      =         0
loop:
ichr      strchar   Sin, ipos
          tabw_i    ipos, ichr, iFtOut
          loop_lt   ipos, 1, ilen, loop
          xout      iFtOut, ilen
          endop
          instr     1999                   ; the end
          event_i   "e", 0, 36
          endin

          instr     Init

iAnzEreigA random    giMinAnzEreignisse, giMaxAnzEreignisse+.999 ; anzahl ereignisse A
iAnzEreigA =         int(iAnzEreigA)

; den rtm der ereignisse in tabelle giRtmTabA schreiben, an index 0 die anzahl der ereignisse
          tableiw   iAnzEreigA, 0, giRtmTabA
indx      =         1
write_rtmtabA:
iel       TbRndEl_i giEinsAbst, ftlen(giEinsAbst)
          tableiw   iel, indx, giRtmTabA
          loop_le   indx, 1, iAnzEreigA, write_rtmtabA

; den grundton fuer A ermitteln
iGrundtonA random    giGrundtonMin, giGrundtonMax

; die teiltonversion fuer A ermitteln
          TabUnrein giKlngFq, giKlngFqA, giFqsUnrein

; steuerung und machtab rufen
          event_i   "i", "Steuerung", 1, 99999
          event_i   "i", "MachTab", 1, 99999, iGrundtonA
          event_i   "i", "AnzeigeSpiel", 0, 99999

          endin

          instr     Steuerung

; die gewÃ¼nschte intervallzeit in Minuten von dem widget empfangen
kIntvMin  init      0.5                    ; Minutes, 0.5 to 20
kIntvSek  init      i(kIntvMin) * 60

; nach dieser zeit instr Ereignis auslÃ¶sen und unregelmaessigkeit setzen
gkTrig    metro     1 / (kIntvSek)
          if gkTrig == 1 then
kIntAbw   random    -giMaxAbwEinsatz, giMaxAbwEinsatz
kIntvSek  =         2^kIntAbw * kIntvMin * 60
          endif

          endin

          instr     MachTab
; zustand A wird uebergeben, zustand B wird ermittelt, und der weg dazwischen
; das instr beendet sich wenn B erreicht ist und ruft sich wieder mit neuem A = altes B

; ;grundtoene
iGrundtonA =         p4
iGrundtonB random    giGrundtonMin, giGrundtonMax
iGrundtonAbst =         iGrundtonB - iGrundtonA

; ;frequenztabellen
          TabUnrein giKlngFq, giKlngFqB, giFqsUnrein
          TbDmpSmpS giKlngFqA, 3, "Freqs A:"
          TbDmpSmpS giKlngFqB, 3, "Freqs B:"

; ;rhythmen (einsatzabstaende)
; giRtmTabB erzeugen
iLenRtmA  table     0, giRtmTabA           ; wieviele werte in rtmA
iLenRtmB  random    giMinAnzEreignisse, giMaxAnzEreignisse+.999 ; anzahl ereignisse B
iLenRtmB  =         int(iLenRtmB)
          tableiw   iLenRtmB, 0, giRtmTabB
indx      =         1
write_rtmtabB:
iel       TbRndEl_i giEinsAbst, ftlen(giEinsAbst)
          tableiw   iel, indx, giRtmTabB
          loop_le   indx, 1, iLenRtmB, write_rtmtabB

; der weg von A nach B
; anzahl der schritte zwischen A und B holen (immer durch 2 teilbar)
iSchritteAB TbRndEl_i giSchritteAB, ftlen(giSchritteAB)
; zwei tabellen mit den teilungsreihenfolgen der elemente in A und B schreiben
iTeilOrdA PermSer   iLenRtmA, 1            ; beginn bei index 1
iTeilOrdB PermSer   iLenRtmB, 1
          ftfree    iTeilOrdA, 1           ; kein tabellenmuell
          ftfree    iTeilOrdB, 1
; anzahl der nun folgenden loops ist das minimum aus laenge des rtm und iSchritteAB/2
iLoopLenA =         (iLenRtmA < iSchritteAB/2 ? iLenRtmA : iSchritteAB/2)
iLoopLenB =         (iLenRtmB < iSchritteAB/2 ? iLenRtmB : iSchritteAB/2)
iSchritteReal =         iLoopLenA + iLoopLenB

; setzt den eigenen zaehler auf null
kZaehl    init      0

; ;wenn ein tick kommt:
          if gkTrig == 1 then

; eine neue version der giSpielRtm tabelle machen

; fuer die erste haelfte (ausweitung)
          if kZaehl < iLoopLenA then
; fuer die ersten kZaehl elemente aus iTeilOrdA den rtm spalten
kReadIndx =         1                      ; Lesen aus gi rtm tab A
kWriteIndx =         1                     ; an pos 0 kommt anzahl der zu lesenden elemente
varianteA:
kRtmVal   table     kReadIndx, giRtmTabA
; ist diese position in der aktuellen teilmenge von iTeilOrdA?
kSplitThis TabMemk   kReadIndx, iTeilOrdA, 0, kZaehl
; wenn ja, spalten
          if kSplitThis != -1 then
          tablew    kRtmVal/2, kWriteIndx, giSpielRtm
kWriteIndx =         kWriteIndx + 1
          tablew    kRtmVal/2, kWriteIndx, giSpielRtm
; wenn nein, einfach so schreiben
          else
          tablew    kRtmVal, kWriteIndx, giSpielRtm
          endif
; den schreibindex inkrementieren
kWriteIndx =         kWriteIndx + 1
          loop_le   kReadIndx, 1, iLenRtmA, varianteA

; fuer die zweite haelfte (zusammenziehung)
          else
; fuer die ersten iSchritteReal-kZaehl elemente aus iTeilOrdB den rtm spalten
kReadIndx =         1                      ; Lesen aus gi rtm tab B
kWriteIndx =         1
varianteB:
kRtmVal   table     kReadIndx, giRtmTabB
; ist diese position in der aktuellen teilmenge von iTeilOrdB?
kSplitThis TabMemk   kReadIndx, iTeilOrdB, 0, iSchritteReal-kZaehl
; wenn ja, spalten
          if kSplitThis != -1 then
          tablew    kRtmVal/2, kWriteIndx, giSpielRtm
kWriteIndx =         kWriteIndx + 1
          tablew    kRtmVal/2, kWriteIndx, giSpielRtm
; wenn nein, einfach so schreiben
          else
          tablew    kRtmVal, kWriteIndx, giSpielRtm
          endif
; den schreibindex inkrementieren
kWriteIndx =         kWriteIndx + 1
          loop_le   kReadIndx, 1, iLenRtmB, varianteB

          endif

; an pos 0 der rtm tabelle die laenge schreiben (letzter zu lesender index)
kThisThisIndex =         0
          tablew    kWriteIndx-1, kThisThisIndex, giSpielRtm

; neuen grundton bestimmen
iGrundtonSchrittDiff =         iGrundtonAbst / iSchritteReal ; zb bei abstand 5 und 10 schritten 0.5 pro schritt
kGrundton =         iGrundtonA + kZaehl * iGrundtonSchrittDiff

; neue teiltontabelle bestimmen
          TabLinIntpk iSchritteReal, kZaehl, giKlngFqA, giKlngFqB, giSpielFq

; das instrument SpielSeq rufen
          event     "i", "SpielSeq", 0, 1, kZaehl, kGrundton

; den zaehler einen raufsetzen
kZaehl    =         kZaehl + 2

; wenn dies der letzte schritt vor B war:
          if kZaehl == iSchritteReal then
; tabelle giRtmTabB in tabelle giRtmTabA kopieren
          tablecopy giRtmTabA, giRtmTabB
; tabelle giKlngFqB in tabelle giKlngFqA kopieren
          tablecopy giKlngFqA, giKlngFqB
; eine neue instanz dieses instruments rufen
          event     "i", "MachTab", 0, 99999, iGrundtonB
; diese instanz beenden
          turnoff
          endif

          endif

          endin

          instr     SpielSeq

; oktavbreite fuer dieses ereignis bestimmen
iOktStreu random    -giOktStreu, giOktStreu
iOktStreu =         abs(iOktStreu)

; info herausgeben
iSchritt  =         p4
iOkt      =         p5                     ; grundton als oct notation
idB       random    giDbEreigMin, giDbEreigMax
iAnzahl   table     0, giSpielRtm
Smess     sprintf   "Schritt %d (%d) - Rhythmus =  ", iSchritt, iSchritt/2
; TbDmpS         giSpielRtm, 1, iAnzahl+1, 3, Smess, iAnzahl
; TbDmpS         giSpielRtm, Smess , 1 , iAnzahl+1, 3, iAnzahl
; TbDmpSmpS      giSpielFq, 3, "\tTeiltoene =  "

; arbeit machen
indx      =         1
iStart    =         0
iLastIndx table     0, giSpielRtm          ; letzter zu lesender wert
read:
; einen wert fuer dauer ermitteln
indxDauer random    0, ftlen(giDauern)-0.001
iDauer    tab_i     int(indxDauer), giDauern
; einen wert fÃ¼r tonhÃ¶he und lautstÃ¤rke ermitteln
iOktAbweich random    -iOktStreu, iOktStreu
iFreq     =         cpsoct(iOkt + iOktAbweich)
iDbAbweich random    -giDbStreu, 0         ; nur nach unten
iDbTon    =         idB + iDbAbweich
; einen wert fÃ¼r anzahl der teiltÃ¶ne und teilton-offset ermitteln
iParts    random    giMinParts, 10.999
iParts    =         int(iParts)
iOffset   random    0, giMaxOffset+.999
iOffset   =         int(iOffset)
; einen wert fÃ¼r die kurvenform und die dauer des anschlags ermitteln
iKurv     random    giKurvMin, giKurvMax
; iAttDur        random         giAttMin, giAttMax
; dauer des anschlags jetzt mit ungleicher rnd so dass niedrige werte wahrscheinlicher
iAttDur   rnd31     giAttMax-giAttMin, 3
iAttDur   =         giAttMin + abs(iAttDur)
; instr Glas damit rufen
          event_i   "i", "Glas", iStart, iDauer, iFreq, iDbTon, iParts, iOffset, iKurv, iAttDur
; naechster einsatzabstand
iStartNeu table     indx, giSpielRtm
; diesen verunreinigen
iStartUnrein random    -giRtmUnrein, giRtmUnrein
iStartNeu =         iStartNeu * 2^iStartUnrein
; naechste wirkliche startzeit bestimmen
iStart    =         iStart + iStartNeu
          loop_le   indx, 1, iLastIndx, read
          endin

          instr     Glas

iBasFq    =         p4                     ; basisfrequenz
idB       =         p5                     ; lautstÃ¤rke in db
iFtFq     =         giKlngFq               ; tabelle mit den frequenzen
iFtAmp    =         giKlngAmp              ; tabelle mit teiltonamplituden
iPtFqDf   =         10                     ; zufallsabweichung der frequenzen in cent
iPtAmpDf  =         9                      ; abw der fqs in db
iPtDurDf  random    100, 200               ; abw der dauern in %
iNumPts   =         p6                     ; anzahl der teiltÃ¶ne (max 10)
iPtsOff   =         p7                     ; 0=beim ersten teilton anfangen, 1 = beim zweiten etc
iKurv     =         p8                     ; kurvenform fÃ¼r transeg
iAttDur   =         p9                     ; dauer des anschlags
iAmp      =         ampdb(idB) / iNumPts   ; geht annÃ¤hernd weil teilton-amps alle etwa 1
iMxPts    =         (iNumPts + iPtsOff > 10 ? 10 : iNumPts + iPtsOff)
iPanCenter random    .1, .9                ; zentrum des pannings

loop:
; frequenzen
iPtFq     tab_i     iPtsOff, iFtFq
iPtFq     =         iBasFq * iPtFq
; amplituden
iPtAmp    tab_i     iPtsOff, iFtAmp
; dauern
iPtDur    random    -iPtDurDf, iPtDurDf
iPtDur    =         p3 * 2^(iPtDur/100)
; panning
iPanDiff  random    -.1, .1
iPan      =         iPanCenter + iPanDiff
          event_i   "i", "PlayGlasPart", 0, iPtDur, iPtFq, iPtAmp*iAmp, iPtFqDf, iPtAmpDf, iKurv, iAttDur, iPan
          loop_lt   iPtsOff, 1, iMxPts, loop

          endin

          instr     PlayGlasPart

iPtFq     =         p4
iPtAmp    =         p5
iPtFqDf   =         p6
iPtAmpDf  =         p7
iKurv     =         p8
iAttDur   =         p9
iPan      =         p10
iPtCt     random    -iPtFqDf, iPtFqDf
iPtFq     =         iPtFq * cent(iPtCt)
iPtDbDf   random    -iPtAmpDf, iPtAmpDf
iPtAmp    =         iPtAmp * ampdb(iPtDbDf)
aHul      transeg   0, iAttDur, 0, iPtAmp, p3-iAttDur, iKurv, 0
aTon      poscil    aHul, iPtFq, giSin
aL, aR    pan2      aTon, iPan
          outs      aL, aR

          endin

          instr     AnzeigeSpiel

kFreq     init      1
kTrig     metro     kFreq
iLenAT    strlen    gS_AnzText

          if kTrig == 1 then
String    strcpyk   ""
Sincp     strcpyk   gS_AnzText
kCnt      =         0
kRange    =         iLenAT
loop:
kRnd      rnd31     kRange-.0001, 0
kRnd      =         int(abs(kRnd))
Sel       strsubk   Sincp, kRnd, kRnd+1
String    strcatk   String, Sel
Ssub1     strsubk   Sincp, 0, kRnd
Ssub2     strsubk   Sincp, kRnd+1, -1
Sincp     strcatk   Ssub1, Ssub2
kRange    =         kRange-1
          loop_lt   kCnt, 1, iLenAT, loop

kFreq     random    .2, 1
          endif

          endin
</CsInstruments>
<CsScore>
i 1999   0 36  ; stops after 36 seconds
i "Init" 0 36
i 1      0 10
</CsScore>
</CsoundSynthesizer>
