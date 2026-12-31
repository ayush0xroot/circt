; RUN: firtool %s -disable-layers=A -split-input-file -verify-diagnostics

; Check that we detect combinational loops in specialized layers.
FIRRTL version 4.0.0
circuit CombinationalLoop:
  layer A, bind:
  ; expected-error @below {{detected combinational cycle in a FIRRTL module, sample path: CombinationalLoop.{w <- w}}}
  public module CombinationalLoop:
    layerblock A:
      wire w : UInt<1>
      connect w, w

; // -----

; Check that we detect combinational loops in additional public modules
; (https://github.com/llvm/circt/issues/7435).
FIRRTL version 4.0.0
circuit Foo:
  public module Foo:
  ; expected-error @below {{detected combinational cycle in a FIRRTL module, sample path: Bar.{w <- w}}}
  public module Bar:
    output o : UInt<8>
    wire w : UInt<8>
    connect w, w
    connect o, w
