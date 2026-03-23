# ✈️ RISC-V Airport Runway Analysis (RARS)

## 📌 Overview
This project implements an Airport Runway Usage Analysis system using RISC-V Assembly language in the RARS simulator. It processes daily flight data to generate meaningful statistics.

---

## 🚀 Features
- Calculate total number of flights
- Compute average flights per day
- Count number of days below average traffic
- Identify minimum number of flights

---

## 🛠️ Technologies Used
- RISC-V Assembly Language
- RARS Simulator (Java-based)

---

## ⚙️ How It Works
1. Store flight data in an array
2. Traverse the array to calculate total flights
3. Compute average using division
4. Traverse again to:
   - Count values below average
   - Find minimum value

---

## ▶️ How to Run
1. Download RARS `.jar` file
2. Run: java -jar rars.jar

3. Open `airport_system.asm`
4. Click **Assemble → Run**

---

## 📊 Output

388
55
3
38


- Total Flights = 388  
- Average Flights = 55  
- Days Below Average = 3  
- Minimum Flights = 38  

---

## 📚 Concepts Used
- Array traversal
- Looping (beq, addi)
- Arithmetic operations (add, div)
- Conditional branching (blt)
- Memory access (lw)

---

## 🎯 Learning Outcome
- Understanding low-level data processing
- Implementing real-world logic using assembly
- Efficient use of registers and memory

---

## 👨‍💻 Author
**Akshar Vaghasiya**