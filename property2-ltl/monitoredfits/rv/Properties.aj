package rv;

import java.util.HashMap;

import ltl.structure.*;
import fits.*;
import assertion.Assertion;






public aspect Properties {
static void setupVerification() {
initialisetriggered040f0c();initialisecurrentLTL040f0c();
initialisetriggered17ae12();initialisecurrentLTL17ae12();
initialisetriggered405ef7();initialisecurrentLTL405ef7();
}

static HashMap<UserInfo, Boolean> triggered040f0c = new HashMap<UserInfo, Boolean>();
static void initialisetriggered040f0c(){triggered040f0c= new HashMap<UserInfo, Boolean>(); }


static HashMap<UserInfo, LTL> currentLTL040f0c = new HashMap<UserInfo, LTL>();
static void initialisecurrentLTL040f0c(){currentLTL040f0c= new HashMap<UserInfo, LTL>(); }



static HashMap<UserInfo, Boolean> triggered17ae12 = new HashMap<UserInfo, Boolean>();
static void initialisetriggered17ae12(){triggered17ae12= new HashMap<UserInfo, Boolean>(); }


static HashMap<UserInfo, LTL> currentLTL17ae12 = new HashMap<UserInfo, LTL>();
static void initialisecurrentLTL17ae12(){currentLTL17ae12= new HashMap<UserInfo, LTL>(); }



static HashMap<UserSession, Boolean> triggered405ef7 = new HashMap<UserSession, Boolean>();
static void initialisetriggered405ef7(){triggered405ef7= new HashMap<UserSession, Boolean>(); }


static HashMap<UserSession, LTL> currentLTL405ef7 = new HashMap<UserSession, LTL>();
static void initialisecurrentLTL405ef7(){currentLTL405ef7= new HashMap<UserSession, LTL>(); }



before (UserInfo u): call(* UserInfo.makeEnabled(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered040f0c.computeIfAbsent(u, (k) -> false)) {
currentLTL040f0c.put(u,currentLTL040f0c.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.makeEnabled")));triggered040f0c.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.makeDisabled(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered040f0c.computeIfAbsent(u, (k) -> false)) {
currentLTL040f0c.put(u,currentLTL040f0c.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.makeDisabled")));triggered040f0c.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.withdrawFrom(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered040f0c.computeIfAbsent(u, (k) -> false)) {
currentLTL040f0c.put(u,currentLTL040f0c.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before","UserInfo.withdrawFrom")));triggered040f0c.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered040f0c.computeIfAbsent(u, (k) -> false)) {
currentLTL040f0c.put(u,currentLTL040f0c.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("before", "#")));triggered040f0c.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL040f0c.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserInfo u) property { GOOD ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled]) and Globally (([before UserInfo.makeDisabled] implies next ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled])))))}"); }triggered040f0c.put(u,false);}


before (UserInfo u): call(* UserInfo.makeEnabled(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled")))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled"))))))))).derivative(new Event("before","UserInfo.makeEnabled")));triggered17ae12.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.makeUnFrozen(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled")))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled"))))))))).derivative(new Event("before","UserInfo.makeUnFrozen")));triggered17ae12.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.withdrawFrom(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled")))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled"))))))))).derivative(new Event("before","UserInfo.withdrawFrom")));triggered17ae12.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.makeFrozen(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled")))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled"))))))))).derivative(new Event("before","UserInfo.makeFrozen")));triggered17ae12.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled")))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled"))))))))).derivative(new Event("before", "#")));triggered17ae12.put(u,true);}
  }


before (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled")))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled"))))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserInfo u) property { GOOD ((not [before UserInfo.withdrawFrom] until ([before UserInfo.makeUnFrozen] or [before UserInfo.makeEnabled])) and Globally (([before UserInfo.makeFrozen] implies next ((not [before UserInfo.withdrawFrom] until ([before UserInfo.makeUnFrozen] or [before UserInfo.makeEnabled]))))))}"); }triggered17ae12.put(u,false);}


before (UserSession u): call(* UserSession.openSession(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered405ef7.computeIfAbsent(u, (k) -> false)) {
currentLTL405ef7.put(u,currentLTL405ef7.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("before","UserSession.openSession")));triggered405ef7.put(u,true);}
  }


before (UserSession u): call(* UserSession.log(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered405ef7.computeIfAbsent(u, (k) -> false)) {
currentLTL405ef7.put(u,currentLTL405ef7.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("before","UserSession.log")));triggered405ef7.put(u,true);}
  }


before (UserSession u): call(* UserSession.closeSession(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered405ef7.computeIfAbsent(u, (k) -> false)) {
currentLTL405ef7.put(u,currentLTL405ef7.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("before","UserSession.closeSession")));triggered405ef7.put(u,true);}
  }


before (UserSession u): call(* UserSession.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered405ef7.computeIfAbsent(u, (k) -> false)) {
currentLTL405ef7.put(u,currentLTL405ef7.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("before", "#")));triggered405ef7.put(u,true);}
  }


before (UserSession u): call(* UserSession.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL405ef7.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserSession u) property { GOOD ((not [before UserSession.log] until [before UserSession.openSession]) and Globally (([before UserSession.closeSession] implies next ((not [before UserSession.log] until [before UserSession.openSession])))))}"); }triggered405ef7.put(u,false);}


before (): call(* UserInfo.openSession(..)) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!Verification.triggeredb98e56) { Verification.currentLTLb98e56 = Verification.currentLTLb98e56.derivative(new Event("before","UserInfo.openSession")); Verification.triggeredb98e56 = true;}
  }

before (): call(* *.*(..)) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (Verification.initialised) { if (!Verification.triggeredb98e56) {Verification.currentLTLb98e56 = Verification.currentLTLb98e56.derivative(new Event("before", "#")); Verification.triggeredb98e56 = true; } if (Verification.currentLTLb98e56.cannotMatch()) { Assertion.alert("Violation detected on property { GOOD (not [before UserInfo.openSession] until [after BackEnd.initialise])}"); } Verification.triggeredb98e56 = false; }
  }

after (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered040f0c.computeIfAbsent(u, (k) -> false)) {
currentLTL040f0c.put(u,currentLTL040f0c.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).derivative(new Event("after", "#")));triggered040f0c.put(u,true);}
  }


after (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL040f0c.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled"))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeDisabled")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new MatchEvent(new Event("before","UserInfo.makeEnabled")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserInfo u) property { GOOD ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled]) and Globally (([before UserInfo.makeDisabled] implies next ((not [before UserInfo.withdrawFrom] until [before UserInfo.makeEnabled])))))}"); }triggered040f0c.put(u,false);}


after (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered17ae12.computeIfAbsent(u, (k) -> false)) {
currentLTL17ae12.put(u,currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled")))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled"))))))))).derivative(new Event("after", "#")));triggered17ae12.put(u,true);}
  }


after (UserInfo u): call(* UserInfo.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL17ae12.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled")))),new Globally(new Implies(new MatchEvent(new Event("before","UserInfo.makeFrozen")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserInfo.withdrawFrom"))),new Or(new MatchEvent(new Event("before","UserInfo.makeUnFrozen")),new MatchEvent(new Event("before","UserInfo.makeEnabled"))))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserInfo u) property { GOOD ((not [before UserInfo.withdrawFrom] until ([before UserInfo.makeUnFrozen] or [before UserInfo.makeEnabled])) and Globally (([before UserInfo.makeFrozen] implies next ((not [before UserInfo.withdrawFrom] until ([before UserInfo.makeUnFrozen] or [before UserInfo.makeEnabled]))))))}"); }triggered17ae12.put(u,false);}


after (UserSession u): call(* UserSession.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!triggered405ef7.computeIfAbsent(u, (k) -> false)) {
currentLTL405ef7.put(u,currentLTL405ef7.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).derivative(new Event("after", "#")));triggered405ef7.put(u,true);}
  }


after (UserSession u): call(* UserSession.*(..)) &&
    target(u) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
if (currentLTL405ef7.computeIfAbsent(u, (k) -> new And(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession"))),new Globally(new Implies(new MatchEvent(new Event("before","UserSession.closeSession")),new Next(new Until(new Not(new MatchEvent(new Event("before","UserSession.log"))),new MatchEvent(new Event("before","UserSession.openSession")))))))).cannotMatch()) { Assertion.alert("Violation detected on foreach target (UserSession u) property { GOOD ((not [before UserSession.log] until [before UserSession.openSession]) and Globally (([before UserSession.closeSession] implies next ((not [before UserSession.log] until [before UserSession.openSession])))))}"); }triggered405ef7.put(u,false);}


after (): call(* BackEnd.initialise(..)) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (!Verification.triggeredb98e56) { Verification.currentLTLb98e56 = Verification.currentLTLb98e56.derivative(new Event("after","BackEnd.initialise")); Verification.triggeredb98e56 = true;}
  }

after (): call(* *.*(..)) &&
   !(adviceexecution())  &&
   !cflow(adviceexecution())  &&
   !cflowbelow(adviceexecution())  {
    if (Verification.initialised) { if (!Verification.triggeredb98e56) {Verification.currentLTLb98e56 = Verification.currentLTLb98e56.derivative(new Event("after", "#")); Verification.triggeredb98e56 = true; } if (Verification.currentLTLb98e56.cannotMatch()) { Assertion.alert("Violation detected on property { GOOD (not [before UserInfo.openSession] until [after BackEnd.initialise])}"); } Verification.triggeredb98e56 = false; }
  }

}