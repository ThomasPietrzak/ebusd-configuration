import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;
using Ebus.Num;

using Weishaupt;

namespace SCSystemHeatControl_inc {
  /* Heating demand */
  @ext(0x5F, 0x03, 0xBB)
  model hc1_heating_demand is SystemHeatControl<SystemValue>;

  @ext(0x58, 0x03, 0xBC)
  model hc2_heating_demand is SystemHeatControl<SystemValue>;

  @ext(0x59, 0x03, 0xBD)
  model hc3_heating_demand is SystemHeatControl<SystemValue>;

  @ext(0x5A, 0x03, 0xBE)
  model hc4_heating_demand is SystemHeatControl<SystemValue>;

  @ext(0x5B, 0x03, 0xBF)
  model hc5_heating_demand is SystemHeatControl<SystemValue>;

  @ext(0x5C, 0x03, 0xC0)
  model hc6_heating_demand is SystemHeatControl<SystemValue>;

  @ext(0x5D, 0x03, 0xC1)
  model hc7_heating_demand is SystemHeatControl<SystemValue>;

  @ext(0x26, 0x03, 0xC2)
  model hc8_heating_demand is SystemHeatControl<SystemValue>;

  /* System setpoints */

  @ext(0x27, 0x03, 0xC3)
  model system_setpoint_temp is SystemHeatControl<SystemValue>;

  @ext(0x33, 0x01, 0x6F)
  model system_setpoint_dhw is SystemHeatControl<SystemValue>;

  /* Heating circuit status */

  @ext(0x48, 0x03, 0xAC)
  model hc1_status is SystemHeatControl<SystemStatus>;

  @ext(0x49, 0x03, 0xAD)
  model hc2_status is SystemHeatControl<SystemStatus>;

  @ext(0x4A, 0x03, 0xAE)
  model hc3_status is SystemHeatControl<SystemStatus>;

  @ext(0x4B, 0x03, 0xAF)
  model hc4_status is SystemHeatControl<SystemStatus>;

  @ext(0x4C, 0x03, 0xB0)
  model hc5_status is SystemHeatControl<SystemStatus>;

  @ext(0x4D, 0x03, 0xB1)
  model hc6_status is SystemHeatControl<SystemStatus>;

  @ext(0x4E, 0x03, 0xB2)
  model hc7_status is SystemHeatControl<SystemStatus>;

  @ext(0x57, 0x03, 0xB3)
  model hc8_status is SystemHeatControl<SystemStatus>;
}
