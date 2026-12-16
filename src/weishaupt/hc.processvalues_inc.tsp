import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;

namespace Weishaupt;

namespace HcProcessValues_inc {
  /** Heat demand */
  @ext(0x02, 0x00, 0x02)
  model hc_heat_demand is RamRead<temp10>;

  /** Boiler flow temperature */
  @ext(0x0D, 0x00, 0x02)
  model hc_supply_temperature_wtc is RamRead<temp10>;

  /** Heating circuit flow temperature setpoint */
  @ext(0x04, 0x00, 0x02)
  model hc_supply_set_value is RamRead<temp10>;

  /** Heating circuit flow temperature */
  @ext(0x0F, 0x00, 0x02)
  model hc_supply_temperature is RamRead<temp10>;

  /** Room temperature setpoint */
  @ext(0x12, 0x00, 0x02)
  model hc_room_set_value is RamRead<temp10>;

  /** Room temperature */
  @ext(0x11, 0x00, 0x02)
  model hc_room_temperature is RamRead<temp10>;

  /** Mixed outside temperature */
  @ext(0x1A, 0x0A, 0x02)
  model hc_mixed_external_temperature is RamRead<temp10>;

  /** Outside temperature */
  @ext(0x0C, 0x00, 0x02)
  model hc_external_temperature is RamRead<temp10>;

  /** Program selector */
  @ext(0x12, 0x01, 0x02)
  model hc_program_choose_switch is RamRead<hc_program_switch>;
}
