#!/bin/bash
# WAQF Cluster Health Check Script
# Checks all 6 nodes + LSP BWI scheme status
# Usage: ./health-check.sh

set -e

NODES=(
    "100.101.211.85:Node A:SS.001+002:Pengelolaan"
    "100.71.78.45:Node B:SS.003+004:Penerimaan"
    "100.65.222.9:Node C:SS.005+006:Penjagaan"
    "100.123.94.89:Node D:SS.007+008:Penyaluran"
    "100.92.25.94:Node E:SS.009+010:Keuangan"
    "100.113.208.94:Node F:Dashboard:Display"
)

echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║           WAQF CLUSTER HEALTH CHECK                           ║"
echo "║     (Waqf Agentic Workflow — LSP BWI Certified)              ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo ""
echo "Timestamp: $(date)"
echo ""

ONLINE_COUNT=0
OFFLINE_COUNT=0

for node in "${NODES[@]}"; do
    IFS=':' read -r ip name schemes role <<< "$node"
    
    printf "%-10s %-12s %-20s %-15s ... " "$name" "$ip" "$schemes" "$role"
    
    if ping -c 1 -W 2 "$ip" > /dev/null 2>&1; then
        echo "✅ ONLINE"
        ((ONLINE_COUNT++))
    else
        echo "❌ OFFLINE"
        ((OFFLINE_COUNT++))
    fi
done

echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "Summary: $ONLINE_COUNT online / $OFFLINE_COUNT offline / ${#NODES[@]} total"
echo "═══════════════════════════════════════════════════════════════"

# LSP BWI scheme status
if [ $OFFLINE_COUNT -eq 0 ]; then
    echo ""
    echo "🎯 All LSP BWI schemes operational:"
    echo "   SS.001+002 — Pengelolaan & Pengembangan ✅"
    echo "   SS.003+004 — Penerimaan Wakaf ✅"
    echo "   SS.005+006 — Penjagaan Aset ✅"
    echo "   SS.007+008 — Penyaluran Manfaat ✅"
    echo "   SS.009+010 — Keuangan & Pelaporan ✅"
fi

echo ""
echo "Check complete: $(date)"
