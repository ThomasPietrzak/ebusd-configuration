
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";

using Ebus;
using Ebus.Num;
using Ebus.Dtm;
using Ebus.Str;

namespace Weishaupt;

namespace HwcExpert_inc {

  /** Domestic hot water operating mode (361) */
  @ext(0x35, 0x01, 0x02)
  model hwc_dhw_mode is RamRead<dhw_mode>;

  /** Maximum domestic hot water temperature (362) */
  @ext(0x34, 0x01, 0x02)
  model hwc_max_dhw_temp is RamRead<temp10>;

  /** Legionella prevention function (363) */
  @ext(0x01, 0x01, 0x02)
  model hwc_legionella_function is RamRead<legionella_day>;

  /** Domestic hot water tank construction type (371) */
  @ext(0x28, 0x01, 0x02)
  model hwc_construction_type is RamRead<construction_type>;
}
