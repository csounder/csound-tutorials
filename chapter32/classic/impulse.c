/* impulse.c: the opcode "impulse" of chapter 32, as a plugin for Csound 7.

     aout impulse iamp                 one single pulse, at the start of the note */

#include "csdl.h"

/* Opcode data structure */
typedef struct {
  OPDS     h;           /* Csound opcode common part */
  MYFLT    *aout;       /* Declare output first */
  MYFLT    *iamp;       /* Input value */
  int32_t  isFirstTime; /* opcode internal state */
} IMPULSE;

/* Initialization code */
static int32_t impulseinit(CSOUND *csound, IMPULSE *p)
{
  p->isFirstTime = 1;
  return OK;
}

/* Processing code: process ksmps samples at a time */
static int32_t impulse(CSOUND *csound, IMPULSE *p)
{
  uint32_t i, ksmps = p->h.insdshead->ksmps;

  for (i = 0; i < ksmps; i++) {
    p->aout[i] = 0.0;
  }
  if (p->isFirstTime) {
    p->aout[0] = *p->iamp;
    p->isFirstTime = 0;
  }
  return OK;
}

/* Making the opcode known to Csound */
static OENTRY localops[] = {
  { "impulse", sizeof(IMPULSE), 0, "a", "i", (SUBR) impulseinit, (SUBR) impulse }
};

LINKAGE
