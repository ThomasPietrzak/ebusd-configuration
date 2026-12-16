/*
 * WTC boiler burner control unit
 * Master: 0x03
 * Slave: 0x08
*/

import "@ebusd/ebus-typespec";
import "./sc.systemheatcontrol_inc.tsp";
import "./sc.enduser_inc.tsp";

namespace Weishaupt;

namespace bc {
  union _includes {
    SCSystemHeatControl_inc,
    ScEnduser_inc,
  }
}
