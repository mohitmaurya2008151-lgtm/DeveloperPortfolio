# System Profile

Fill in the specifications using your Linux terminal commands (`lscpu`, `free -h`, `lsblk`, and `uname -a`).

| Component | Specification |
|---|---|
| CPU model and core count | 13th Gen Intel(R) Core(TM) i7-13650HX; 10 physical cores (20 logical CPUs) |
| Total RAM available to WSL | 7.6 GiB |
| Available RAM at the time of the command | 6.9 GiB |
| Primary storage | Windows system volume `C:` is a 175 GB SSD (confirmed in Windows Optimize Drives). WSL also reports a separate 1 TB virtual disk for its Linux filesystem. |
| Operating system and kernel | Ubuntu 26.04.1 LTS on WSL 2; kernel `6.18.58.1-microsoft-standard-WSL2` |

## Binary Number Representation

### Decimal 75 to binary

Divide by 2 repeatedly and read the remainders from bottom to top:

| Division | Remainder |
|---|---:|
| 75 ÷ 2 = 37 | 1 |
| 37 ÷ 2 = 18 | 1 |
| 18 ÷ 2 = 9 | 0 |
| 9 ÷ 2 = 4 | 1 |
| 4 ÷ 2 = 2 | 0 |
| 2 ÷ 2 = 1 | 0 |
| 1 ÷ 2 = 0 | 1 |

So, **75₁₀ = 1001011₂**.

### Binary 110101 to decimal

Use each bit's place value, starting with 2⁰ on the right:

`110101₂ = (1×2⁵) + (1×2⁴) + (0×2³) + (1×2²) + (0×2¹) + (1×2⁰)`

`= 32 + 16 + 0 + 4 + 0 + 1 = 53`

So, **110101₂ = 53₁₀**.

Computers use binary because their electronic circuits can reliably represent two states, such as off and on.
