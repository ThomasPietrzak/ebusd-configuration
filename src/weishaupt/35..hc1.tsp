/*
 * Heating circuit 1 (HC1) controller
 * Master: 0x30
 * Slave: 0x35
*/

import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";
import "./hc.processvalues_inc.tsp";
import "./hc.user_inc.tsp";
import "./hc.userholiday_inc.tsp";
import "./hc.expert_inc.tsp";
import "./hc.timer_inc.tsp";
import "./hwc.processvalues_inc.tsp";
import "./hwc.user_inc.tsp";
import "./hwc.expert_inc.tsp";
import "./hwc.timer_inc.tsp";
import "./hwc.timercc_inc.tsp";

namespace Weishaupt;

namespace hc1 {
  union _includes {
    HcProcessValues_inc,
    HcUser_inc,
    HcUserHoliday_inc,
    HcExpert_inc,
    HcTimer_inc,
    HwcProcessValues_inc,
    HwcUser_inc,
    HwcExpert_inc,
    HwcTimer_inc,
    HwcTimercc_inc,
  }
}
