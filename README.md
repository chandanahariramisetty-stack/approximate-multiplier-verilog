\# Energy-Efficient Compact Approximate Multiplier for Error-Resilient Applications



\## 📌 Project Overview



This project presents an 8-bit approximate multiplier implemented using Verilog HDL. It explores hardware-efficient arithmetic computation by using approximate compressor circuits to reduce hardware complexity while maintaining acceptable computational accuracy.



The design is intended for error-resilient applications where small computational errors may be acceptable in exchange for potential hardware efficiency improvements.



\## 🎯 Objectives



\- Design an 8-bit approximate multiplier using Verilog HDL.

\- Implement approximate compressor circuits.

\- Generate and compress partial products.

\- Compare approximate multiplication results with exact multiplication.

\- Evaluate computational accuracy through simulation and error analysis.



\## 🛠️ Technologies Used



\- Verilog HDL

\- Icarus Verilog

\- GTKWave (for waveform viewing, if used)

\- Git and GitHub

\- Python (accuracy analysis script)



\## 🏗️ Project Structure



```text

approximate-multiplier-verilog/

│

├── rtl/

│   ├── acmlc.v

│   ├── cac.v

│   ├── fa\_ha.v

│   ├── pp\_gen49.v

│   ├── stage1.v

│   ├── stage2.v

│   ├── stage3.v

│   ├── approx\_mul8.v

│   └── exact\_mul8.v

│

├── tb/

│   ├── tb\_compressors.v

│   ├── tb\_fa\_ha.v

│   ├── tb\_pp\_gen49.v

│   ├── tb\_stage1.v

│   ├── tb\_stage2.v

│   ├── tb\_stage3.v

│   ├── tb\_approx\_mul8.v

│   ├── tb\_exhaustive.v

│   ├── tb\_random\_demo.v

│   └── tb\_diagnose.v

│

├── scripts/

│   └── accuracy\_check.py

│

└── .gitignore

```



\## ⚙️ Design Modules



| Module | Description |

|---|---|

| ACMLC | Approximate compressor logic |

| CAC | Compensating approximate compressor |

| FA/HA | Full Adder and Half Adder logic |

| Partial Product Generator | Generates partial products |

| Stage 1 | First-stage partial product compression |

| Stage 2 | Intermediate compression |

| Stage 3 | Final compression stage |

| Approximate Multiplier | Integrates the approximate design |

| Exact Multiplier | Reference design for comparison |



\## 🧪 Verification and Testing



The design was verified using Icarus Verilog.



Testing included:



\- Individual module testing.

\- Compressor verification.

\- Partial product generation testing.

\- Stage-wise verification.

\- Random input testing.

\- Exhaustive testing across all 65,536 combinations of two 8-bit inputs.

\- Comparison between exact and approximate multiplication outputs.

\- Absolute error analysis.



\## 📊 Simulation Results



The final exhaustive simulation produced the following results:



| Parameter | Result |

|---|---:|

| Total test cases | 65,536 |

| Exact matches | 4,096 |

| Erroneous outputs | 61,440 |

| Error rate | 93.75% |

| Maximum absolute error | 9 |

| Mean Absolute Error (MAE) | 4.1875 |



\*These results are from the tested Verilog simulation. They do not represent synthesized hardware area, power, or delay measurements.\*



\## ▶️ How to Run



\### 1. Install Icarus Verilog



Install Icarus Verilog on your system.



\### 2. Clone the repository



```bash

git clone https://github.com/chandanahariramisetty-stack/approximate-multiplier-verilog.git

```



\### 3. Navigate to the project



```bash

cd approximate-multiplier-verilog

```



\### 4. Compile the design



```bash

iverilog -g2012 -s tb\_approx\_mul8 -o sim\_approx rtl/\*.v tb/tb\_approx\_mul8.v

```



\### 5. Run the simulation



```bash

vvp sim\_approx

```



\## 🚀 Future Enhancements



\- Synthesis-based area and timing evaluation.

\- Power consumption analysis.

\- FPGA implementation and hardware validation.

\- Further optimization of approximation accuracy.



\## 👩‍💻 Author



\*\*Ramisetti Harichandana\*\*



Electronics and Communication Engineering Student



GitHub: \[chandanahariramisetty-stack](https://github.com/chandanahariramisetty-stack)



\---



\*This project was developed as an independent Verilog RTL design and simulation project.\*

