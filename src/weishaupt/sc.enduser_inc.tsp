
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;
using Ebus.Num;
using Ebus.Str;

namespace Weishaupt;

namespace ScEnduser_inc {
  /** End user settings */
  @inherit(r_systemheatcontrol)
  @ext(0xC1, 0x62, 0x3D)
  model Sc_enduser {
    skip: IGN;
    normal_temp_set_value: temp1b;
    lowering_temp_set_value: temp1b;
    changeover_temp_summer_winter: temp1b;
    dhw_set_value_day: temp1b;
    normal_room_temp: temp1b;
    lowering_room_temp: temp1b;
    byte: UCH;
  }
}