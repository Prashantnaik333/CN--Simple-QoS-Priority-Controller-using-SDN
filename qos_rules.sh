#!/bin/bash

# Clear old flows
sudo ovs-ofctl del-flows s1

# High priority for ICMP (ping)
sudo ovs-ofctl add-flow s1 "priority=100,icmp,actions=normal"

# Low priority for TCP (iperf)
sudo ovs-ofctl add-flow s1 "priority=10,tcp,actions=normal"

echo "QoS rules applied successfully"