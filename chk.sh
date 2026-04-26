#!/bin/sh

wsm="./half2single.wasm"

wrun(){
  local fname
  local i16

  fname=$1
  i16=$2

  readonly fname
  readonly i16

  wasmer \
    run \
    --invoke $fname \
    "${wsm}" \
    "${i16}"
}

half2single_normal_short2f32(){
  wrun half2single_normal $1
}

echo smallest positive normal
half2single_normal_short2f32 $(( 0x0400 ))
echo

echo 1/3
half2single_normal_short2f32 $(( 0x3555 ))
echo

echo a bit smaller than 1.0
half2single_normal_short2f32 $(( 0x3bff ))
echo

echo 1.0
half2single_normal_short2f32 $(( 0x3c00 ))
echo

echo a bit larger than 1.0
half2single_normal_short2f32 $(( 0x3c01 ))
echo

echo pi
half2single_normal_short2f32 $(( 0x4248 ))
echo

echo largest odd
half2single_normal_short2f32 $(( 0x67ff ))
echo

echo largest finite number
half2single_normal_short2f32 $(( 0x7bff ))
echo

echo infinity check
wrun is_inf_f16 $(( 0x7c00 ))
wrun is_inf_f16 $(( 0x8000 ))
echo

echo negative infinity check
wrun is_neg_inf_f16 $(( 0x7c00 ))
wrun is_neg_inf_f16 $(( 0x8000 ))
wrun is_neg_inf_f16 $(( 0xfc00 ))
echo

echo negative 0 check
wrun is_neg_0 $(( 0x7c00 ))
wrun is_neg_0 $(( 0x8000 ))
echo
