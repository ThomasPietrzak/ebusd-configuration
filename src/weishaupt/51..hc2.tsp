/*
 * Mixer module 2 WCM-EM
 * Master: none
 * Slave: 0x51
*/
import "@ebusd/ebus-typespec";
import "../_templates.tsp";
import "./_templates.tsp";
import "../memory.tsp";
using Ebus;
using Ebus.Num;
namespace Weishaupt;

/** Process values of the heating and solar controllers. */
namespace em {
  /**
   * Heating circuit temperature data (service 5014).
   *
   * Request layout based on observed frames.
   * Response layout based on observed frames and service documentation.
   */
  @qq(0x70)
  @zz(0x51)
  @id(MF, 0x14)
  model heating_temperatures {
    // Request
    @out request_status: UCH;                 //M1
    @out mixer_setpoint_temperature: temp2;  //M2 M3
    @out room_temperature: temp2;             //M4 M5
    @out request_unknown1: UCH;                    //M6
    @out storage_setpoint_temperature: temp1; //M7

    // Response
    response_unknown1: UCH;   //S1
    response_status: UCH;     //S2
    mixer_temperature: temp2; //S3 S4
    response_unknown2: UCH;   //S5
    response_unknown3: UCH;   //S6
    response_unknown4: UCH;   //S7
    response_unknown5: UCH;   //S8
    response_unknown6: UCH;   //S9
  }

  // /**
  //  * Kromschroder service 5017.
  //  * Solar temperatures.
  //  */
  // @qq(0x70)
  // @zz(0x51)
  // @id(0x50, 0x17)
  // model solar_temperatures {
  //   /** Solar pump operating state: 0 = off, 1 = on. */
  //   @values(SolarPumpState)
  //   solar_pump: UCH;

  //   unknown1: UCH;
  //   collector_temperature: D2C;
  //   solar_dhw_temperature: D2C;
  //   unknown2: UCH;
  //   unknown3: UCH;
  //   unknown4: UCH;
  //   unknown5: UCH;
  //   unknown6: UCH;
  //   unknown7: UCH;
  //   unknown8: UCH;
  //   unknown9: UCH;
  //   unknown10: UCH;
  //   unknown11: UCH;
  // }

  // /**
  //  * Kromschroder service 5018.
  //  * Solar energy yields and power.
  //  */
  // @qq(0x70)
  // @zz(0x51)
  // @id(0x50, 0x18)
  // model solar_yields {
  //   solar_power: D2B;
  //   daily_yield_low: UIN;
  //   daily_yield_high: UIN;
  //   total_yield: UIN;
  //   total_yield_t: UIN;
  //   total_yield_m: UIN;
  //   total_yield_g: UIN;
  // }

  // /** Solar pump operating states. */
  // enum SolarPumpState {
  //   Off: 0,
  //   On: 1,
  // }

  /**
   * RAM memory access.
   * 0901
   */
  @qq(0x70)
  @zz(0x51)
  model HC2_Ram is Memory.Ram;

  /**
   * EEPROM memory access.
   * 0902 / 0903
   */
  @qq(0x70)
  @zz(0x51)
  model HC2_Eeprom is Memory.Eeprom;
}
