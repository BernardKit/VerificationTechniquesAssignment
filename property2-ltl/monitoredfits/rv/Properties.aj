package rv;

import java.util.HashMap;

import ltl.structure.*;
import fits.*;
import assertion.Assertion;






public aspect Properties {
static void setupVerification() {
initialisetriggeredfc0f2f();initialisecurrentLTLfc0f2f();
initialisetriggered0ffa5d();initialisecurrentLTL0ffa5d();
initialisetriggered17ae12();initialisecurrentLTL17ae12();
}

static HashMap<UserInfo, Boolean> triggeredfc0f2f = new HashMap<UserInfo, Boolean>();
static void initialisetriggeredfc0f2f(){triggeredfc0f2f= new HashMap<UserInfo, Boolean>(); }


static HashMap<UserInfo, LTL> currentLTLfc0f2f = new HashMap<UserInfo, LTL>();
static void initialisecurrentLTLfc0f2f(){currentLTLfc0f2f= new HashMap<UserInfo, LTL>(); }



static HashMap<UserInfo, Boolean> triggered0ffa5d = new HashMap<UserInfo, Boolean>();
static void initialisetriggered0ffa5d(){triggered0ffa5d= new HashMap<UserInfo, Boolean>(); }


static HashMap<UserInfo, LTL> currentLTL0ffa5d = new HashMap<UserInfo, LTL>();
static void initialisecurrentLTL0ffa5d(){currentLTL0ffa5d= new HashMap<UserInfo, LTL>(); }



static HashMap<UserSession, Boolean> triggered17ae12 = new HashMap<UserSession, Boolean>();
static void initialisetriggered17ae12(){triggered17ae12= new HashMap<UserSession, Boolean>(); }


static HashMap<UserSession, LTL> currentLTL17ae12 = new HashMap<UserSession, LTL>();
static void initialisecurrentLTL17ae12(){currentLTL17ae12= new HashMap<UserSession, LTL>(); }



before (UserInfo u): call(* UserInfo.makeEnabled(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggeredfc0f2f.computeIfAbsent(u, (k) -> false)) {
currentLTLfc0f2f.put(u,currentLTLfc0f2f.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.makeEnabled")));triggeredfc0f2f.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.makeDisabled(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggeredfc0f2f.computeIfAbsent(u, (k) -> false)) {
currentLTLfc0f2f.put(u,currentLTLfc0f2f.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.makeDisabled")));triggeredfc0f2f.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.withdrawFrom(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggeredfc0f2f.computeIfAbsent(u, (k) -> false)) {
currentLTLfc0f2f.put(u,currentLTLfc0f2f.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.withdrawFrom")));triggeredfc0f2f.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggeredfc0f2f.computeIfAbsent(u, (k) -> false)) {
currentLTLfc0f2f.put(u,currentLTLfc0f2f.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before", "#")));triggeredfc0f2f.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTLfc0f2f.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserInfo u) property { GOOD ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled]) and Globally (([before UserInfo.makeDisabled] implies next ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled])))))}"); }triggeredfc0f2f.put(u,false);}


before (UserInfo u): call(* UserInfo.makeEnabled(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered0ffa5d.computeIfAbsent(u, (k) -> false)) {
currentLTL0ffa5d.put(u,currentLTL0ffa5d.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.makeEnabled")));triggered0ffa5d.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.withdrawFrom(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered0ffa5d.computeIfAbsent(u, (k) -> false)) {
currentLTL0ffa5d.put(u,currentLTL0ffa5d.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.withdrawFrom")));triggered0ffa5d.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.makeFrozen(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered0ffa5d.computeIfAbsent(u, (k) -> false)) {
currentLTL0ffa5d.put(u,currentLTL0ffa5d.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.makeFrozen")));triggered0ffa5d.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered0ffa5d.computeIfAbsent(u, (k) -> false)) {
currentLTL0ffa5d.put(u,currentLTL0ffa5d.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before", "#")));triggered0ffa5d.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL0ffa5d.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserInfo u) property { GOOD ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled]) and Globally (([before UserInfo.makeFrozen] implies next ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled])))))}"); }triggered0ffa5d.put(u,false);}


before (UserSession u): call(* UserSession.openSession(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("before","UserSession.openSession")));triggered17ae12.put(u,true);}
  }


before (UserSession u): call(* UserSession.log(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("before","UserSession.log")));triggered17ae12.put(u,true);}
  }


before (UserSession u): call(* UserSession.closeSession(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("before","UserSession.closeSession")));triggered17ae12.put(u,true);}
  }


before (UserSession u): call(* UserSession.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("before", "#")));triggered17ae12.put(u,true);}
  }


before (UserSession u): call(* UserSession.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserSession u) property { GOOD ((not [before UserSession.log] until [before UserSession.openSession]) and Globally (([before UserSession.closeSession] implies next ((not [before UserSession.log] until [before UserSession.openSession])))))}"); }triggered17ae12.put(u,false);}


before (): call(* UserInfo.openSession(..)) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!Verification.triggered98a335) { Verification.currentLTL98a335 = Verification.currentLTL98a335.derivative(new Event("before","UserInfo.openSession")); Verification.triggered98a335 = true;}
  }

before (): call(* *.*(..)) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (Verification.initialised) { if (!Verification.triggered98a335) {Verification.currentLTL98a335 = Verification.currentLTL98a335.derivative(new Event("before", "#")); Verification.triggered98a335 = true; } if (Verification.currentLTL98a335.cannotMatch()) { Assertion.alert("Violation detected on property { GOOD (not [before UserInfo.openSession] until [after BackEnd.initialise])}"); } Verification.triggered98a335 = false; }
  }

after (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggeredfc0f2f.computeIfAbsent(u, (k) -> false)) {
currentLTLfc0f2f.put(u,currentLTLfc0f2f.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("after", "#")));triggeredfc0f2f.put(u,true);}
  }


after (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTLfc0f2f.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserInfo u) property { GOOD ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled]) and Globally (([before UserInfo.makeDisabled] implies next ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled])))))}"); }triggeredfc0f2f.put(u,false);}


after (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered0ffa5d.computeIfAbsent(u, (k) -> false)) {
currentLTL0ffa5d.put(u,currentLTL0ffa5d.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("after", "#")));triggered0ffa5d.put(u,true);}
  }


after (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL0ffa5d.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserInfo u) property { GOOD ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled]) and Globally (([before UserInfo.makeFrozen] implies next ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled])))))}"); }triggered0ffa5d.put(u,false);}


after (UserSession u): call(* UserSession.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("after", "#")));triggered17ae12.put(u,true);}
  }


after (UserSession u): call(* UserSession.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserSession u) property { GOOD ((not [before UserSession.log] until [before UserSession.openSession]) and Globally (([before UserSession.closeSession] implies next ((not [before UserSession.log] until [before UserSession.openSession])))))}"); }triggered17ae12.put(u,false);}


after (): call(* BackEnd.initialise(..)) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!Verification.triggered98a335) { Verification.currentLTL98a335 = Verification.currentLTL98a335.derivative(new Event("after","BackEnd.initialise")); Verification.triggered98a335 = true;}
  }

after (): call(* *.*(..)) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (Verification.initialised) { if (!Verification.triggered98a335) {Verification.currentLTL98a335 = Verification.currentLTL98a335.derivative(new Event("after", "#")); Verification.triggered98a335 = true; } if (Verification.currentLTL98a335.cannotMatch()) { Assertion.alert("Violation detected on property { GOOD (not [before UserInfo.openSession] until [after BackEnd.initialise])}"); } Verification.triggered98a335 = false; }
  }

}