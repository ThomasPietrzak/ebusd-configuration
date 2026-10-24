import "@ebusd/ebus-typespec";
import "../_templates.tsp";
using Ebus;

/**
 * Solar Circuit?
 * Example
 * QQZZPBSBNN
 * 30f6070400	/	0a5057575354ad03150301
 * TKO 10° 11°
 * TSU 25° 26°
 * PS 0
 * BA auto
 * 30f6070400 / 0a5057575354ad03150301
 */
/** Process values of the solar circuit unit. */
namespace weishaupt {
  /** Data … */
  @zz(0xf6)
  @id(0x07, 0x04)
  model Info {
  }


}
