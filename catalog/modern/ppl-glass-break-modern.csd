<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-glass-break-modern.csd: Vitreous Intermission
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// general settings
gRtmUnrein@global:i = 0.5                // unpreciseness of rhythm (always < 1!)
gGrundtonMin@global:i = 8                // minimal base pitch (8 = middle c)
gGrundtonMax@global:i = 9                // maximal base pitch
gMinAnzEreignisse@global:i = 25          // minimal and ..
gMaxAnzEreignisse@global:i = 35          // ... maximal number of notes in base states
gFqsUnrein@global:i = 0.5                // maximal possible frequency deviation of partials (1 = '100%')
gDbEreigMin@global:i = -18               // minimal and ...
gDbEreigMax@global:i = -6                // ...maximal volume (dB)
gOktStreu@global:i = 1 / 2               // deviation arond central tone
gDbStreu@global:i = 12                   // maximal spread of volume (dB) in one group
gMinParts@global:i = 3                   // minimal number of partials
gMaxOffset@global:i = 5                  // maximale offset of partials
gKurvMin@global:i = -9                   // minimal and ...
gKurvMax@global:i = -3                   // maximal value for shape of envelope curve
gAttMin@global:i = 0.006                 // minimal and ...
gAttMax@global:i = 0.01                  // maximal duration of attack
gMaxAbwEinsatz@global:i = 1 / 2          // maximal deviation of pauses between events (1/2 = a pause of 60 seconds can deviate between 30 und 90 seconds)

gKlngFq@global:i = ftgen(0, 0, -10, -2, 1.89, 2.76, 4.84, 1.38, 3.91, 1.94, 2.96, 13.07, 17.52, 12.51)
gKlngFqA@global:i = ftgen(0, 0, -10, -2, 0) // fuer klangfarbe A
gKlngFqB@global:i = ftgen(0, 0, -10, -2, 0) // fuer klangfarbe B
gSpielFq@global:i = ftgen(0, 0, -10, -2, 0) // der ftab der aktuell gespielt wird
gKlngAmp@global:i = ftgen(0, 0, -10, -2, 1, 0.67, 1, 1.8, 2.67, 1.67, 1.46, 0.5, 0.5, 0.3)

// ftables fÃ¼r ereignisse
gEinsAbst@global:i = ftgen(0, 0, -7, -2, 3 / 2, 1, 1 / 2, 1 / 3, 1 / 4, 1 / 6, 1 / 8)
gDauern@global:i = ftgen(0, 0, -8, -2, 6, 4, 3, 2, 3 / 2, 1, 2 / 3, 1 / 2)
gRtmTabA@global:i = ftgen(0, 0, 32, 2, 0) // an index 0 die anzahl der toene
gRtmTabB@global:i = ftgen(0, 0, 32, 2, 0) // an index 0 die anzahl der toene
gSchritteAB@global:i = ftgen(0, 0, -7, -2, 6, 8, 12, 16, 20, 24, 28) // anzahl der moeglichen schritte zwischen A und B
gSpielRtm@global:i = ftgen(0, 0, 64, 2, 0) // rhythmus enthaelt den aktuellen rtm (index 0 = laenge)

// der text der im anzeigenspiel permutiert wird
gS_AnzText@global:S = "another space"

gSin@global:i = ftgen(0, 0, 1024, 10, 1)
seed 0

opcode TabPermRand_i(Tabin:i):i
  // permuts randomly the values of the input table and creates an output table for the result
  tablen:i = ftlen(Tabin)
  Tabout:i = ftgen(0, 0, -tablen, 2, 0)  // create empty output table
  Copy:i = ftgen(0, 0, -tablen, 2, 0)    // create empty copy of input table
  tableicopy Copy, Tabin                 // write values of iTabin into iCopy
  cplen:i = tablen                       // number of values in iCopy
  ndxwt:i = 0                            // index of writing in iTabout
loop:
  ndxrd:i = random:i(0, cplen - 0.0001)  // random read index in iCopy
  ndxrd = int(ndxrd)
  val:i = tab_i(ndxrd, Copy)             // read the value
  tabw_i val, ndxwt, Tabout              // write it to iTabout
shift:                                   // shift values in iCopy larger than indxrd one position to the left
  if ndxrd < cplen - 1 then              // if indxrd has not been the last table value
  valshft:i = tab_i(ndxrd + 1, Copy)     // take the value to the right ...
  tabw_i valshft, ndxrd, Copy            // ... and write it to indxrd position
  ndxrd = ndxrd + 1                      // then go to the next position
  igoto shift                            // return to shift and see if there is anything left to do
  endif
  ndxwt = ndxwt + 1                      // increase the index of writing in iTabout
  loop_gt cplen, 1, 0, loop              // loop as long as there is a value in iCopy
  ftfree Copy, 0                         // delete the copy table
  xout Tabout                            // return the number of iTabout
endop

opcode TbDmpSmpS, 0, iiSo
  // prints the content of a table in a simple way, with an additional string as 'introduction'
  ifn:i, iprec:i, String:S, ppr:i xin    // function table, float precision while printing, String, parameters per row (maximum =32)
  ppr = (ppr == 0 ? 10 : ppr)
  end:i = ftlen(ifn)
  ndx:i = 0
  Sformat:S = sprintf("%%.%df, ", iprec)
  Sdump:S = sprintf("%s[", String)
loop:
  val:i = tab_i(ndx, ifn)
  Snew:S = sprintf(Sformat, val)
  Sdump = strcat(Sdump, Snew)
  mod:i = (ndx + 1) % ppr
  if mod == 0 && ndx != end - 1 then
  Sdump = ""
  endif
  loop_lt ndx, 1, end, loop
  len:i = strlen(Sdump)
  Slast:S = strsub(Sdump, 0, len - 2)
endop

opcode TbDmpS, 0, iSojjo
  // prints the content of a table in a simple way, with an additional string as 'introduction'
  ifn:i, String:S, istart:i, end:i, prec:i, ppr:i xin // function table, first index to print, first index not to be printed (-1 =whole table), float precision while printing, String, parameters per row (maximum = 32)
  ppr = (ppr == 0 ? 10 : ppr)
  end = (end == -1 ? ftlen(ifn) : end)
  prec = (prec == -1 ? 3 : prec)
  ndx:i = istart
  Sformat:S = sprintf("%%.%df, ", prec)
  Sdump:S = sprintf("%s[", String)
loop:
  val:i = tab_i(ndx, ifn)
  Snew:S = sprintf(Sformat, val)
  Sdump = strcat(Sdump, Snew)
  mod:i = (ndx + 1 - istart) % ppr
  if mod == 0 && ndx != end - 1 then
  Sdump = ""
  endif
  loop_lt ndx, 1, end, loop
  len:i = strlen(Sdump)
  Slast:S = strsub(Sdump, 0, len - 2)
endop

opcode TbRndEl_i(ift:i, iftlen:i):i
  // holt ein zufÃ¤lliges element von ift bei der initialisierung
  ndx:i = rnd31:i(iftlen / 2, 0)
  ndx = int(ndx + iftlen / 2 - 0.001)
  iel:i = tab_i(ndx, ift)
  xout iel
endop

opcode TabSer, i, iopo
  // erzeugt eine tabelle mit iSiz elementen, wie python range()
  Siz:i, iStart:i, Incr:i, TabNum:i xin
  iTab:i = ftgen(TabNum, 0, -Siz, 2, 0)
  ndx:i = 0
fill:
  tabw_i iStart, ndx, iTab
  iStart:i = iStart + Incr
  loop_lt ndx, 1, Siz, fill
  xout iTab
endop

opcode PermSer, i, iopo
  // TabSer mit zufaellig permutierten elementen
  Siz:i, iStart:i, Incr:i, TabNum:i xin
  Copy:i = ftgen(TabNum, 0, -Siz, 2, 0)
  ndx:i = 0
fill:
  tabw_i iStart, ndx, Copy
  iStart:i = iStart + Incr
  loop_lt ndx, 1, Siz, fill
  tablen:i = Siz
  Tabout:i = ftgen(0, 0, -tablen, 2, 0)  // create empty output table
  cplen:i = tablen                       // number of values in iCopy
  ndxwt:i = 0                            // index of writing in iTabout
loop:
  ndxrd:i = random:i(0, cplen - 0.0001)  // random read index in iCopy
  ndxrd = int(ndxrd)
  val:i = tab_i(ndxrd, Copy)             // read the value
  tabw_i val, ndxwt, Tabout              // write it to iTabout
shift:                                   // shift values in iCopy larger than indxrd one position to the left
  if ndxrd < cplen - 1 then              // if indxrd has not been the last table value
  valshft:i = tab_i(ndxrd + 1, Copy)     // take the value to the right ...
  tabw_i valshft, ndxrd, Copy            // ... and write it to indxrd position
  ndxrd = ndxrd + 1                      // then go to the next position
  igoto shift                            // return to shift and see if there is anything left to do
  endif
  ndxwt = ndxwt + 1                      // increase the index of writing in iTabout
  loop_gt cplen, 1, 0, loop              // loop as long as there is a value in iCopy
  ftfree Copy, 0                         // delete the copy table
  xout Tabout                            // return the number of iTabout
endop

opcode TabMemk(val:k, ift:i, ndxstrt:k, ndxend:k):k
  // ob kval in ift vorkommt
  pos:k = -1
  if ndxend == 0 kgoto end
loop:
  ftel:k = tab:k(ndxstrt, ift)
  if ftel == val then
  pos = ndxstrt
  kgoto end
  endif
  loop_lt ndxstrt, 1, ndxend, loop
end:
  xout pos
endop

opcode TabUnrein(TabSrc:i, TabDst:i, Unrein:i):void
  // veraendert die werte in iTabSrc nach massgabe von iUnrein und schreibt sie in iTabDst
  Len:i = tableng:i(TabSrc)
  ndx:i = 0
loop:
  Val:i = tab_i(ndx, TabSrc)
  Fac:i = random:i(-Unrein, Unrein)
  ValNeu:i = Val * 2^Fac
  tabw_i ValNeu, ndx, TabDst
  loop_lt ndx, 1, Len, loop
endop

opcode TabLinIntpk(nschritte:k, schrittnr:k, ftin1:i, ftin2:i, ftout:i):void
  // interpoliert linear zwischen den werten in iftin1 und iftin2 und schreibt das resultat in iftout
  len:i = tableng:i(ftout)               // alle drei tabellen muessen gleich lang sein
  ndx:k = 0
loop:
  val1:k = tab:k(ndx, ftin1)
  val2:k = tab:k(ndx, ftin2)
  valout:k = val1 + schrittnr * (val2 - val1) / nschritte
  tabw valout, ndx, ftout
  loop_lt ndx, 1, len, loop
endop

opcode ToAsciiTab(Sin:S):(i, i)
  // creates a table containg the ASCII numbers of the input string
  len:i = strlen(Sin)
  FtOut:i = ftgen(0, 0, -len, -2, 0)
  pos:i = 0
loop:
  chr:i = strchar(Sin, pos)
  tabw_i pos, chr, FtOut
  loop_lt pos, 1, len, loop
  xout FtOut, len
endop
instr 1999                               // the end
  event_i "e", 0, 36
endin

instr Init

  AnzEreigA:i = random:i(gMinAnzEreignisse, gMaxAnzEreignisse + 0.999) // anzahl ereignisse A
  AnzEreigA = int(AnzEreigA)

  // den rtm der ereignisse in tabelle giRtmTabA schreiben, an index 0 die anzahl der ereignisse
  tablew AnzEreigA, 0, gRtmTabA
  ndx:i = 1
write_rtmtabA:
  iel:i = TbRndEl_i(gEinsAbst, ftlen(gEinsAbst))
  tablew iel, ndx, gRtmTabA
  loop_le ndx, 1, AnzEreigA, write_rtmtabA

  // den grundton fuer A ermitteln
  GrundtonA:i = random:i(gGrundtonMin, gGrundtonMax)

  // die teiltonversion fuer A ermitteln
  TabUnrein gKlngFq, gKlngFqA, gFqsUnrein

  // steuerung und machtab rufen
  event_i "i", "Steuerung", 1, 99999
  event_i "i", "MachTab", 1, 99999, GrundtonA
  event_i "i", "AnzeigeSpiel", 0, 99999

endin

instr Steuerung

  // die gewÃ¼nschte intervallzeit in Minuten von dem widget empfangen
  IntvMin:k init 0.5                     // Minutes, 0.5 to 20
  IntvSek:k init i(IntvMin) * 60

  // nach dieser zeit instr Ereignis auslÃ¶sen und unregelmaessigkeit setzen
  gTrig@global:k = metro(1 / (IntvSek))
  if gTrig == 1 then
  IntAbw:k = random:k(-gMaxAbwEinsatz, gMaxAbwEinsatz)
  IntvSek = 2^IntAbw * IntvMin * 60
  endif

endin

instr MachTab
  // zustand A wird uebergeben, zustand B wird ermittelt, und der weg dazwischen
  // das instr beendet sich wenn B erreicht ist und ruft sich wieder mit neuem A = altes B

  // ;grundtoene
  GrundtonA:i = p4
  GrundtonB:i = random:i(gGrundtonMin, gGrundtonMax)
  GrundtonAbst:i = GrundtonB - GrundtonA

  // ;frequenztabellen
  TabUnrein gKlngFq, gKlngFqB, gFqsUnrein
  TbDmpSmpS gKlngFqA, 3, "Freqs A:"
  TbDmpSmpS gKlngFqB, 3, "Freqs B:"

  // ;rhythmen (einsatzabstaende)
  // giRtmTabB erzeugen
  LenRtmA:i = table:i(0, gRtmTabA)       // wieviele werte in rtmA
  LenRtmB:i = random:i(gMinAnzEreignisse, gMaxAnzEreignisse + 0.999) // anzahl ereignisse B
  LenRtmB = int(LenRtmB)
  tablew LenRtmB, 0, gRtmTabB
  ndx:i = 1
write_rtmtabB:
  iel:i = TbRndEl_i(gEinsAbst, ftlen(gEinsAbst))
  tablew iel, ndx, gRtmTabB
  loop_le ndx, 1, LenRtmB, write_rtmtabB

  // der weg von A nach B
  // anzahl der schritte zwischen A und B holen (immer durch 2 teilbar)
  SchritteAB:i = TbRndEl_i(gSchritteAB, ftlen(gSchritteAB))
  // zwei tabellen mit den teilungsreihenfolgen der elemente in A und B schreiben
  TeilOrdA:i = PermSer(LenRtmA, 1)       // beginn bei index 1
  TeilOrdB:i = PermSer(LenRtmB, 1)
  ftfree TeilOrdA, 1                     // kein tabellenmuell
  ftfree TeilOrdB, 1
  // anzahl der nun folgenden loops ist das minimum aus laenge des rtm und iSchritteAB/2
  LoopLenA:i = (LenRtmA < SchritteAB / 2 ? LenRtmA : SchritteAB / 2)
  LoopLenB:i = (LenRtmB < SchritteAB / 2 ? LenRtmB : SchritteAB / 2)
  SchritteReal:i = LoopLenA + LoopLenB

  // setzt den eigenen zaehler auf null
  Zaehl:k init 0

  // ;wenn ein tick kommt:
  if gTrig == 1 then

  // eine neue version der giSpielRtm tabelle machen

  // fuer die erste haelfte (ausweitung)
  if Zaehl < LoopLenA then
  // fuer die ersten kZaehl elemente aus iTeilOrdA den rtm spalten
  ReadIndx:k = 1                         // Lesen aus gi rtm tab A
  WriteIndx:k = 1                        // an pos 0 kommt anzahl der zu lesenden elemente
varianteA:
  RtmVal:k = table:k(ReadIndx, gRtmTabA)
  // ist diese position in der aktuellen teilmenge von iTeilOrdA?
  SplitThis:k = TabMemk(ReadIndx, TeilOrdA, 0, Zaehl)
  // wenn ja, spalten
  if SplitThis != -1 then
  tablew RtmVal / 2, WriteIndx, gSpielRtm
  WriteIndx = WriteIndx + 1
  tablew RtmVal / 2, WriteIndx, gSpielRtm
  // wenn nein, einfach so schreiben
  else
  tablew RtmVal, WriteIndx, gSpielRtm
  endif
  // den schreibindex inkrementieren
  WriteIndx = WriteIndx + 1
  loop_le ReadIndx, 1, LenRtmA, varianteA

  // fuer die zweite haelfte (zusammenziehung)
  else
  // fuer die ersten iSchritteReal-kZaehl elemente aus iTeilOrdB den rtm spalten
  ReadIndx = 1                           // Lesen aus gi rtm tab B
  WriteIndx = 1
varianteB:
  RtmVal = table:k(ReadIndx, gRtmTabB)
  // ist diese position in der aktuellen teilmenge von iTeilOrdB?
  SplitThis = TabMemk(ReadIndx, TeilOrdB, 0, SchritteReal - Zaehl)
  // wenn ja, spalten
  if SplitThis != -1 then
  tablew RtmVal / 2, WriteIndx, gSpielRtm
  WriteIndx = WriteIndx + 1
  tablew RtmVal / 2, WriteIndx, gSpielRtm
  // wenn nein, einfach so schreiben
  else
  tablew RtmVal, WriteIndx, gSpielRtm
  endif
  // den schreibindex inkrementieren
  WriteIndx = WriteIndx + 1
  loop_le ReadIndx, 1, LenRtmB, varianteB

  endif

  // an pos 0 der rtm tabelle die laenge schreiben (letzter zu lesender index)
  ThisThisIndex:k = 0
  tablew WriteIndx - 1, ThisThisIndex, gSpielRtm

  // neuen grundton bestimmen
  GrundtonSchrittDiff:i = GrundtonAbst / SchritteReal // zb bei abstand 5 und 10 schritten 0.5 pro schritt
  Grundton:k = GrundtonA + Zaehl * GrundtonSchrittDiff

  // neue teiltontabelle bestimmen
  TabLinIntpk SchritteReal, Zaehl, gKlngFqA, gKlngFqB, gSpielFq

  // das instrument SpielSeq rufen
  event "i", "SpielSeq", 0, 1, Zaehl, Grundton

  // den zaehler einen raufsetzen
  Zaehl = Zaehl + 2

  // wenn dies der letzte schritt vor B war:
  if Zaehl == SchritteReal then
  // tabelle giRtmTabB in tabelle giRtmTabA kopieren
  tablecopy gRtmTabA, gRtmTabB
  // tabelle giKlngFqB in tabelle giKlngFqA kopieren
  tablecopy gKlngFqA, gKlngFqB
  // eine neue instanz dieses instruments rufen
  event "i", "MachTab", 0, 99999, GrundtonB
  // diese instanz beenden
  turnoff
  endif

  endif

endin

instr SpielSeq

  // oktavbreite fuer dieses ereignis bestimmen
  OktStreu:i = random:i(-gOktStreu, gOktStreu)
  OktStreu = abs(OktStreu)

  // info herausgeben
  Schritt:i = p4
  Okt:i = p5                             // grundton als oct notation
  idB:i = random:i(gDbEreigMin, gDbEreigMax)
  Anzahl:i = table:i(0, gSpielRtm)
  Smess:S = sprintf("Schritt %d (%d) - Rhythmus =  ", Schritt, Schritt / 2)
  // TbDmpS         giSpielRtm, 1, iAnzahl+1, 3, Smess, iAnzahl
  // TbDmpS         giSpielRtm, Smess , 1 , iAnzahl+1, 3, iAnzahl
  // TbDmpSmpS      giSpielFq, 3, "\tTeiltoene =  "

  // arbeit machen
  ndx:i = 1
  iStart:i = 0
  LastIndx:i = table:i(0, gSpielRtm)     // letzter zu lesender wert
read:
  // einen wert fuer dauer ermitteln
  ndxDauer:i = random:i(0, ftlen(gDauern) - 0.001)
  Dauer:i = tab_i(int(ndxDauer), gDauern)
  // einen wert fÃ¼r tonhÃ¶he und lautstÃ¤rke ermitteln
  OktAbweich:i = random:i(-OktStreu, OktStreu)
  Freq:i = cpsoct(Okt + OktAbweich)
  DbAbweich:i = random:i(-gDbStreu, 0)   // nur nach unten
  DbTon:i = idB + DbAbweich
  // einen wert fÃ¼r anzahl der teiltÃ¶ne und teilton-offset ermitteln
  Parts:i = random:i(gMinParts, 10.999)
  Parts = int(Parts)
  Offset:i = random:i(0, gMaxOffset + 0.999)
  Offset = int(Offset)
  // einen wert fÃ¼r die kurvenform und die dauer des anschlags ermitteln
  Kurv:i = random:i(gKurvMin, gKurvMax)
  // iAttDur        random         giAttMin, giAttMax
  // dauer des anschlags jetzt mit ungleicher rnd so dass niedrige werte wahrscheinlicher
  AttDur:i = rnd31:i(gAttMax - gAttMin, 3)
  AttDur = gAttMin + abs(AttDur)
  // instr Glas damit rufen
  event_i "i", "Glas", iStart, Dauer, Freq, DbTon, Parts, Offset, Kurv, AttDur
  // naechster einsatzabstand
  StartNeu:i = table:i(ndx, gSpielRtm)
  // diesen verunreinigen
  StartUnrein:i = random:i(-gRtmUnrein, gRtmUnrein)
  StartNeu = StartNeu * 2^StartUnrein
  // naechste wirkliche startzeit bestimmen
  iStart = iStart + StartNeu
  loop_le ndx, 1, LastIndx, read
endin

instr Glas

  BasFq:i = p4                           // basisfrequenz
  idB:i = p5                             // lautstÃ¤rke in db
  FtFq:i = gKlngFq                       // tabelle mit den frequenzen
  FtAmp:i = gKlngAmp                     // tabelle mit teiltonamplituden
  PtFqDf:i = 10                          // zufallsabweichung der frequenzen in cent
  PtAmpDf:i = 9                          // abw der fqs in db
  PtDurDf:i = random:i(100, 200)         // abw der dauern in %
  NumPts:i = p6                          // anzahl der teiltÃ¶ne (max 10)
  PtsOff:i = p7                          // 0=beim ersten teilton anfangen, 1 = beim zweiten etc
  Kurv:i = p8                            // kurvenform fÃ¼r transeg
  AttDur:i = p9                          // dauer des anschlags
  Amp:i = ampdb(idB) / NumPts            // geht annÃ¤hernd weil teilton-amps alle etwa 1
  MxPts:i = (NumPts + PtsOff > 10 ? 10 : NumPts + PtsOff)
  PanCenter:i = random:i(0.1, 0.9)       // zentrum des pannings

loop:
  // frequenzen
  PtFq:i = tab_i(PtsOff, FtFq)
  PtFq = BasFq * PtFq
  // amplituden
  PtAmp:i = tab_i(PtsOff, FtAmp)
  // dauern
  PtDur:i = random:i(-PtDurDf, PtDurDf)
  PtDur = p3 * 2^(PtDur / 100)
  // panning
  PanDiff:i = random:i(-0.1, 0.1)
  iPan:i = PanCenter + PanDiff
  event_i "i", "PlayGlasPart", 0, PtDur, PtFq, PtAmp * Amp, PtFqDf, PtAmpDf, Kurv, AttDur, iPan
  loop_lt PtsOff, 1, MxPts, loop

endin

instr PlayGlasPart

  PtFq:i = p4
  PtAmp:i = p5
  PtFqDf:i = p6
  PtAmpDf:i = p7
  Kurv:i = p8
  AttDur:i = p9
  iPan:i = p10
  PtCt:i = random:i(-PtFqDf, PtFqDf)
  PtFq = PtFq * cent(PtCt)
  PtDbDf:i = random:i(-PtAmpDf, PtAmpDf)
  PtAmp = PtAmp * ampdb(PtDbDf)
  Hul:a = transeg:a(0, AttDur, 0, PtAmp, p3 - AttDur, Kurv, 0)
  Ton:a = poscil:a(Hul, PtFq, gSin)
  aL:a, aR:a pan2 Ton, iPan
  outs aL, aR

endin

instr AnzeigeSpiel

  Freq:k init 1
  Trig:k = metro(Freq)
  LenAT:i = strlen(gS_AnzText)

  if Trig == 1 then
  String:S = strcpyk("")
  Sincp:S = strcpyk(gS_AnzText)
  Cnt:k = 0
  Range:k = LenAT
loop:
  kRnd:k = rnd31:k(Range - 0.0001, 0)
  kRnd = int(abs(kRnd))
  Sel:S = strsubk(Sincp, kRnd, kRnd + 1)
  String = strcatk(String, Sel)
  Ssub1:S = strsubk(Sincp, 0, kRnd)
  Ssub2:S = strsubk(Sincp, kRnd + 1, -1)
  Sincp = strcatk(Ssub1, Ssub2)
  Range = Range - 1
  loop_lt Cnt, 1, LenAT, loop

  Freq = random:k(0.2, 1)
  endif

endin
</CsInstruments>
<CsScore>
i 1999   0 36  // stops after 36 seconds
i "Init" 0 36
i 1      0 10
</CsScore>
</CsoundSynthesizer>
