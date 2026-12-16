/*
 * Heating circuit 2 (HC2) controller
 * Master: 0x70
 * Slave: 0x75
*/

import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";
import "./hc.processvalues_inc.tsp";
import "./hc.user_inc.tsp";
import "./hc.userholiday_inc.tsp";
import "./hc.expert_inc.tsp";
import "./hc.expert2_inc.tsp";
import "./hc.timer_inc.tsp";

namespace Weishaupt;

namespace hc2 {
  union _includes {
    HcProcessValues_inc,
    HcUser_inc,
    HcUserHoliday_inc,
    HcExpert_inc,
    HcExpert2_inc,
    HcTimer_inc,
  }
}
