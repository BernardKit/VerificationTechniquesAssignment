
package rv;

import ltl.structure.*;

public class Verification {

public static Boolean initialised = false;
static public LTL currentLTLb98e56;
static public Boolean triggeredb98e56;

static public void setupVerification() {

currentLTLb98e56 = new Until(new Not(new MatchEvent(new Event("before","UserInfo.openSession"))),new MatchEvent(new Event("after","BackEnd.initialise")));
triggeredb98e56 = false;



Properties.setupVerification();
initialised = true;} }



