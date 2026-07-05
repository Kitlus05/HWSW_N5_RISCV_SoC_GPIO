//Copyright 1986-2019 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2019.2 (win64) Build 2708876 Wed Nov  6 21:40:23 MST 2019
//Date        : Sat Jul  4 17:15:06 2026
//Host        : HOANGLONG2 running 64-bit major release  (build 9200)
//Command     : generate_target FULL_SOC_DB_wrapper.bd
//Design      : FULL_SOC_DB_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module FULL_SOC_DB_wrapper
   (leds_8bits_tri_o,
    reset_rtl,
    sys_clock);
  output [7:0]leds_8bits_tri_o;
  input reset_rtl;
  input sys_clock;

  wire [7:0]leds_8bits_tri_o;
  wire reset_rtl;
  wire sys_clock;

  FULL_SOC_DB FULL_SOC_DB_i
       (.leds_8bits_tri_o(leds_8bits_tri_o),
        .reset_rtl(reset_rtl),
        .sys_clock(sys_clock));
endmodule
