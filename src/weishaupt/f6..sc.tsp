/*
 * WCM-FS / central heating controller
 * Master: 0xF1
 * Slave: 0xF6
 */

import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";
import "./sc.systemheatcontrol_inc.tsp";

namespace Weishaupt;

namespace sc {
  union _includes {
    SCSystemHeatControl_inc,
  }
}
