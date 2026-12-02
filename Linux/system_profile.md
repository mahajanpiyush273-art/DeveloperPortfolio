# System Profile & Binary Conversion

**Name:** Piyush Mahajan  
**Roll Number:** 2601730165  
**Course:** B.Tech CSE (AI & ML)  

---

## Workstation Hardware & OS Specifications

Collected using `lscpu`, `free -h`, `lsblk`, and `uname -a`:

| Component | Specification |
| --- | --- |
| CPU Model Name and Cores | 13th Gen Intel(R) Core(TM) i3-1315U (4 physical cores, 8 logical CPUs) |
| Total RAM and Available RAM | Total: 7.6Gi, Available: 7.0Gi (WSL2 Linux) / 16 GB DDR4 installed on host |
| Primary Storage Size and Type | 512 GB (477 GB usable) NVMe SSD (SAMSUNG MZVL8512HELU-00BH1); 1T virtual disk (`sdd`) in WSL2 |
| Operating System and Kernel Version | Ubuntu 26.04.1 LTS (WSL2), Kernel `6.18.58.1-microsoft-standard-WSL2` (`x86_64`) |

---

## Binary Number Representation

### 1. Decimal 75 to Binary

Divide 75 repeatedly by 2 and record the remainder at each step:

- `75 ÷ 2 = 37` remainder **1**
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1**

Reading the remainders from bottom to top gives **1001011**.  
So, `75 (decimal) = 1001011 (binary)`.

### 2. Binary 110101 to Decimal

Using the positional weight method from right (`2^0`) to left (`2^5`):

- `1 × 2^5 = 1 × 32 = 32`
- `1 × 2^4 = 1 × 16 = 16`
- `0 × 2^3 = 0 × 8  = 0`
- `1 × 2^2 = 1 × 4  = 4`
- `0 × 2^1 = 0 × 2  = 0`
- `1 × 2^0 = 1 × 1  = 1`

Adding the values: `32 + 16 + 0 + 4 + 0 + 1 = 53`.  
So, `110101 (binary) = 53 (decimal)`.

### 3. Why Computers Use Binary Internally

Computers use binary internally because transistors inside the hardware work reliably with two voltage states (ON for 1 and OFF for 0), which keeps digital circuits simple and avoids errors from voltage noise.
