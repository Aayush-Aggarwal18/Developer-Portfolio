# System Profile

Commands used: `lscpu`, `free -h`, `lsblk`, `uname -a`. Replace every blank with the output from YOUR machine.

| Component | Specification |
|---|---|
| CPU Model Name |AMD Ryzen 7 7735HS with Radeon Graphics  |
| CPU Cores |16 |
| Total RAM |32 |
| Available RAM |30 |
| Primary Storage (size and type:) |SSD 512gb |
| Operating System |WINDOS/LINUX |
| Kernel Version |Linux kali 7.2.15+kali-amd64 #1 SMP PREEMPT_DYNAMIC Kali 7.2.15-1kali1 (2026-11-03) x86_64 GNU/Linux
|

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|---|---|---|---|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Read the remainders from bottom to top: **75 = 1001011** (binary).

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|---|---|---|---|---|---|---|
| Weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53** (decimal).

### Why binary?

Ans- Computers use binary because their electronic circuits have only two reliable states, on (1) and off (0), which makes binary simple, fast and less error-prone to implement in hardware

