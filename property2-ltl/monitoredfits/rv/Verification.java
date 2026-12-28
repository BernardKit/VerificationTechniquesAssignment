
package rv;

import ltl.structure.*;

public class Verification {

public static Boolean initialised = false;
static public LTL currentLTL98a335;
static public Boolean triggered98a335;

static public void setupVerification() {

currentLTL98a335 = new Until(new Not(new MatchEvent(new Event("before","UserInfo.openSession"))),new MatchEvent(new Event("after","BackEnd.initialise")));
triggered98a335 = false;



Properties.setupVerification();
initialised = true;} }



