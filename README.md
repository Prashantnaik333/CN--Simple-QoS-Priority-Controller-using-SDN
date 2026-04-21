# 🚀 Simple QoS Priority Controller using SDN (Mininet + OVS)

## 👨‍💻 Prashant Devendra Naik — PES1UG24AM199

---

# 📌 Problem Statement

In traditional networks, all traffic is treated equally, which can lead to **high latency for critical applications**.

👉 This project implements a **Simple QoS (Quality of Service) Priority Controller** using **Software Defined Networking (SDN)** to:

* Prioritize important traffic (ICMP/ping)
* Reduce latency for high-priority flows
* Control network behavior using OpenFlow rules

---

# 🎯 Objective

* Classify traffic based on protocol
* Assign priority levels
* Install flow rules manually using OVS
* Analyze performance using ping and iperf

---

# 🧠 System Architecture

## 🔹 Components Used

* **Mininet** → Network emulator
* **Open vSwitch (OVS)** → Flow rule execution
* **OpenFlow Protocol** → Rule management

---

## 🔹 Working Principle

| Traffic Type | Protocol | Priority |
| ------------ | -------- | -------- |
| Ping         | ICMP     | HIGH 🔴  |
| TCP (iperf)  | TCP      | LOW 🔵   |

---

# ⚙️ Setup Instructions

## 🔹 Step 1: Install Mininet

```bash
sudo apt update
sudo apt install mininet
```

---

## 🔹 Step 2: Start Mininet

```bash
sudo mn --topo single,3
```

---

## 🔹 Step 3: Apply QoS Flow Rules

### High Priority (ICMP)

```bash
ovs-ofctl add-flow s1 "priority=100,icmp,actions=normal"
```

---

### Low Priority (TCP)

```bash
ovs-ofctl add-flow s1 "priority=10,tcp,actions=normal"
```

---

# ▶️ Execution Steps

## 🔹 Test High Priority Traffic (Ping)

```bash
h1 ping h2
```

👉 ICMP packets are given **HIGH priority**

---

## 🔹 Test Low Priority Traffic (TCP)

```bash
h1 iperf -s &
h2 iperf -c h1
```

👉 TCP traffic is treated as **LOW priority**

---

## 🔹 View Flow Table

```bash
ovs-ofctl dump-flows s1
```

👉 Shows priority-based rules

---

# 📸 Proof of Execution (Screenshots)

---

## 🔹 Mininet Topology

![mininet_topology](screenshots/topology.png)
---

## 🔹 Ping Result (High Priority)

![High_Priority](screenshots/ping.png)
##

---

## 🔹 Flow Table Output 

![flow_Table](screenshots/flows.png)
---

## 🔹 iperf Result (Lower Priority)  
![Lower_Priority](screenshots/iperf.jpeg)

---

# 📊 Performance Analysis

## 🔹 Observations

* ICMP traffic shows **lower latency**
* TCP traffic gets **lower priority**
* Flow table confirms priority rules

---

## 🔹 Conclusion

* QoS improves response time
* SDN enables flexible control
* Priority-based routing works correctly

---

# 🧩 SDN Logic Implementation

* Traffic identified using protocol (ICMP/TCP)
* Flow rules installed using `ovs-ofctl`
* Priority field controls behavior

---

# ⚖️ Design Tradeoffs

| Component  | Choice            | Tradeoff               |
| ---------- | ----------------- | ---------------------- |
| Controller | None (Manual OVS) | Less automation        |
| Topology   | Single switch     | Simple                 |
| QoS        | Priority rules    | No bandwidth guarantee |

---

#
