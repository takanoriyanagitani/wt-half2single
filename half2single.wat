(module

  (func $half2single_normal
    (export "half2single_normal")
    (param $nrm i32)
    (result f32)

    (local $sig i32)
    (local $exp i32)
    (local $mnt i32)

    ;; gets sign bit
    local.get $nrm
    i32.const 0x0000_8000
    i32.and
    i32.const 16
    i32.shl
    local.set $sig

    ;; gets exponent
    local.get $nrm
    i32.const 0x0000_7c00
    i32.and
    i32.const 10
    i32.shr_u
    i32.const 112
    i32.add
    i32.const 23
    i32.shl
    local.set $exp

    ;; gets mantissa
    local.get $nrm
    i32.const 0x0000_03ff
    i32.and
    i32.const 13
    i32.shl
    local.set $mnt

    local.get $sig
    local.get $exp
    i32.or
    local.get $mnt
    i32.or
    f32.reinterpret_i32
  )

  (func $single2half_normal_truncate
    (export "single2half_normal_truncate")
    (param $single f32)
    (result i32)

    (local $bin i32)
    (local $sig i32)
    (local $exp i32)
    (local $mnt i32)

    ;; convert to i32
    local.get $single
    i32.reinterpret_f32
    local.set $bin

    ;; gets sign
    local.get $bin
    i32.const 0x8000_0000
    i32.and
    i32.const 16
    i32.shr_u
    local.set $sig

    ;; gets exp
    local.get $bin
    i32.const 0x7f80_0000
    i32.and
    i32.const 23
    i32.shr_u
    i32.const 112
    i32.sub
    i32.const 10
    i32.shl
    local.set $exp

    ;; gets mantissa
    local.get $bin
    i32.const 0x007f_ffff
    i32.and
    i32.const 13
    i32.shr_u
    local.set $mnt

    local.get $sig
    local.get $exp
    i32.or
    local.get $mnt
    i32.or
  )

  (func $single2i32bits
    (export "single2i32bits")
    (param $single f32)
    (result i32)

    local.get $single
    i32.reinterpret_f32
  )

  (func $is_inf_f16
    (export "is_inf_f16")
    (param $half i32)
    (result i32)

    local.get $half
    i32.const 0x0000_7c00
    i32.eq
  )

  (func $is_neg_inf_f16
    (export "is_neg_inf_f16")
    (param $half i32)
    (result i32)

    local.get $half
    i32.const 0x0000_fc00
    i32.eq
  )

  (func $is_neg_0
    (export "is_neg_0")
    (param $half i32)
    (result i32)

    local.get $half
    i32.const 0x0000_8000
    i32.eq
  )
)
