#!/usr/bin/env python3
"""Independent behavioral model for the BIST implementation."""

MASK = 0xFF


def lfsr_step(value: int) -> int:
    feedback = ((value >> 7) ^ (value >> 5) ^ (value >> 4) ^ (value >> 3)) & 1
    return ((value << 1) & MASK) | feedback


def misr_step(signature: int, response: int) -> int:
    feedback = signature >> 7
    shifted = (signature << 1) & MASK
    first_term = shifted | (feedback ^ (response & 1))
    second_term = response >> 1
    return first_term ^ second_term


def rca(a: int, b: int, cin: int = 0, bit_fault: bool = False,
        carry_fault: bool = False) -> tuple[int, int]:
    total = a + b + cin
    sum_value = total & MASK
    carry = (total >> 8) & 1

    if bit_fault:
        sum_value ^= 0x01
    if carry_fault:
        carry ^= 1

    return sum_value, carry


def run(seed_a: int = 0x09, seed_b: int = 0x0A, cycles: int = 32,
        bit_fault: bool = False, carry_fault: bool = False) -> int:
    lfsr_a = seed_a
    lfsr_b = seed_b
    signature = 0

    for _ in range(cycles):
        sum_value, carry = rca(
            lfsr_a,
            lfsr_b,
            bit_fault=bit_fault,
            carry_fault=carry_fault,
        )
        response = sum_value ^ carry
        signature = misr_step(signature, response)
        lfsr_a = lfsr_step(lfsr_a)
        lfsr_b = lfsr_step(lfsr_b)

    return signature


def main() -> None:
    for label, bit_fault, carry_fault in (
        ("fault-free", False, False),
        ("bit-fault", True, False),
        ("carry-fault", False, True),
    ):
        signature = run(
            bit_fault=bit_fault,
            carry_fault=carry_fault,
        )
        print(f"{label:11s} signature={signature:02X}")


if __name__ == "__main__":
    main()
