/*
 * WRSol 2.0 solar controller
 * Master: 0x10
 * Slave: 0x15
*/

import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;
using Ebus.Num;
namespace Weishaupt;

namespace sol {
  /** TPO - Buffer upper temperature */
  @ext(0x8A, 0xF4, 0x02)
  model sol_buffer_top_temp is RamRead<temp10>;

  /** TPU - Buffer lower temperature */
  @ext(0x8E, 0xF4, 0x02)
  model sol_buffer_bottom_temp is RamRead<temp10>;

  /** TKO - Collector temperature */
  @ext(0x28, 0xF5, 0x02)
  model sol_collector_temp is RamRead<temp10>;

  /** Partial collector energy (kWh) */
  @ext(0x46, 0xF5, 0x02)
  model sol_collector_energy_partial is RamRead<energy_kwh>;

  /** Total collector energy (0.1 MWh) */
  @ext(0x4A, 0xF5, 0x02)
  model sol_collector_energy_total is RamRead<energy_mwh10>;

  /** Solar pump operating hours */
  @ext(0x4C, 0xF5, 0x02)
  model sol_collector_pump_operating_hours is RamRead<hours>;

  /** TKOL - Maximum collector temperature */
  @ext(0x96, 0xF5, 0x02)
  model sol_collector_maximum_temp is RamRead<temp10>;

  /** WRSol product code */
  @ext(0x5E, 0xF4, 0x02)
  model sol_product_code is RamRead<UIN>;

  /** Solar Pump */
  @ext(0x3C, 0xF5, 0x02)
  model sol_collector_pump_status is RamRead<percent10>;
}
