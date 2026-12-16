
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;
using Ebus.Num;

namespace Weishaupt;

namespace HcExpert_inc {
  /** Room influence (341) */
  @ext(0x0F, 0x01, 0x02)
  model hc_room_influence is RamRead<UIN>;

  /** Room sensor correction (342) */
  @ext(0x09, 0x01, 0x02)
  model hc_room_sensor_correction is RamRead<temp10>;

  /** Adaptation (343) */
  @ext(0x15, 0x01, 0x02)
  model hc_adaption is RamRead<onoff>;

  /** Room thermostat (344) */
  @ext(0x1C, 0x0A, 0x02)
  model hc_room_thermostat is RamRead<temp1b>;

  /** Reduced temperature mode (350) */
  @ext(0x32, 0x01, 0x02)
  model hc_reduces is RamRead<temp_reduced>;

  /** Minimum heating circuit flow temperature hc1(351) */
  @ext(0x2B, 0x01, 0x02)
  model hc_min_supply_temperature is RamRead<temp10>;

  /** Maximum heating circuit flow temperature hc1(352) */
  @ext(0x28, 0x00, 0x02)
  model hc_max_supply_temperature is RamRead<temp10>;

  /** Switch-on delay (353) */
  @ext(0x10, 0x01, 0x02)
  model hc_switch_on_setting is RamRead<minutes>;

  /** Switch-off delay (354) */
  @ext(0x2E, 0x01, 0x02)
  model hc_switch_off_setting is RamRead<minutes>;
}
