import "@ebusd/ebus-typespec";
import "../_templates.tsp";

using Ebus;
using Ebus.Num;
using Ebus.Dtm;
using Ebus.Str;

namespace weishaupt;
alias MF = 0x50; // Ebus.Id.Values_manufacturers.Kromschröder
/* Why is Weishaupt using Kromschröder codes? */


@ext{MF, 0a}
model xx {

}

@ext{MF, 14}
model heaterControl {
  status: HEX;
  fields2: UCH;
  FlowTemperature: temp2;
  fields5: UCH;
  fields6: UCH;
  fields7: UCH;
  fields8: UCH;
  fields9: UCH;
}
