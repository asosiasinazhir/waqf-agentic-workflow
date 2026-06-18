# WAQF — Waqf Agentic Workflow

> **W**akaf **A**gentic **W**orkflow  
> Distributed AI agent orchestration mapped to 10 LSP BWI (Badan Wakaf Indonesia) nazhir certification schemes (SS.001–SS.010).  
> Mapped to 10 LSP BWI (Badan Wakaf Indonesia) certification schemes across 5 agent nodes + 1 dashboard.

---

## 📋 Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         WAQF AGENTIC WORKFLOW                           │
│                    (Tailscale Mesh Network — 6 Nodes)                     │
├─────────────────────────────────────────────────────────────────────────┤
│  NODE A (SS.001+002)    │  NODE B (SS.003+004)    │  NODE C (SS.005+006)  │
│  ┌─────────────────┐   │  ┌─────────────────┐   │  ┌─────────────────┐  │
│  │ PENGEMBANGAN    │   │  │ PENERIMAAN      │   │  │ PENJAGAAN       │  │
│  │ Agent           │   │  │ Agent           │   │  │ Agent           │  │
│  │ • Perencanaan   │   │  │ • Perencanaan   │   │  │ • Keamanan aset │  │
│  │   investasi     │   │  │   penerimaan    │   │  │ • Maintenance   │  │
│  │ • Monitoring    │   │  │ • Verifikasi    │   │  │ • Compliance    │  │
│  │   aset          │   │  │   harta wakaf   │   │  │   audit         │  │
│  │ • Optimasi      │   │  │ • Registrasi    │   │  │ • Risk          │  │
│  │   portfolio     │   │  │   database      │   │  │   assessment    │  │
│  └─────────────────┘   │  └─────────────────┘   │  └─────────────────┘  │
├─────────────────────────────────────────────────────────────────────────┤
│  NODE D (SS.007+008)    │  NODE E (SS.009+010)    │  NODE F (Display)   │
│  ┌─────────────────┐   │  ┌─────────────────────┐│  ┌─────────────────┐  │
│  │ PENYALURAN      │   │  │ KEUANGAN &          ││  │ DASHBOARD       │  │
│  │ Agent           │   │  │ PELAPORAN           ││  │ (VNC/Browser)   │  │
│  │ • Perencanaan   │   │  │ Agent               ││  │ • Grafana view  │  │
│  │   penyaluran    │   │  │ • Analisis kinerja  ││  │ • Real-time     │  │
│  │ • Distribusi    │   │  │   keuangan (M4)     ││  │   monitoring    │  │
│  │   manfaat       │   │  │ • Laporan otomatis  ││  │ • Alert display │  │
│  │ • Monitoring    │   │  │ • Dashboard         ││  └─────────────────┘  │
│  │   penerima      │   │  │ • Audit trail       ││                       │
│  └─────────────────┘   │  └─────────────────────┘│                       │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## 🏛️ LSP BWI Certification Schemes

| # | Kode | Skema | Jenis | Level | Node | Domain |
|---|------|-------|-------|-------|------|--------|
| 1 | SS.001 | **Perencanaan Pengelolaan & Pengembangan Harta Benda Wakaf** | Okupasi | 0 | **A** | Pengembangan |
| 2 | SS.002 | **Pelaksanaan Pengelolaan & Pengembangan Harta Benda Wakaf** | Klaster | 0 | **A** | Pengembangan |
| 3 | SS.003 | **Perencanaan Penerimaan Harta Benda Wakaf** | Okupasi | 0 | **B** | Penerimaan |
| 4 | SS.004 | **Pelaksanaan Penerimaan Harta Benda Wakaf** | Okupasi | 0 | **B** | Penerimaan |
| 5 | SS.005 | **Perencanaan Penjagaan Harta Benda Wakaf** | Klaster | — | **C** | Penjagaan |
| 6 | SS.006 | **Pelaksanaan Penjagaan Harta Benda Wakaf** | Okupasi | 0 | **C** | Penjagaan |
| 7 | SS.007 | **Perencanaan Penyaluran Manfaat & Hasil Pengembangan** | Klaster | — | **D** | Penyaluran |
| 8 | SS.008 | **Pelaksanaan Penyaluran Manfaat & Hasil Pengembangan** | Okupasi | 0 | **D** | Penyaluran |
| 9 | SS.009 | **Penyajian Informasi Kinerja Keuangan Lembaga Pengelola** | Klaster | 9 | **E** | Keuangan |
| 10 | SS.010 | **Penyusunan Laporan Keuangan Lembaga Pengelola** | Klaster | 9 | **E** | Keuangan |

---

## 🖥️ Node Specifications & Assignment

| Node | Hardware | CPU | RAM | GPU | Storage | OS | Tailscale IP | LSP BWI Role |
|------|----------|-----|-----|-----|---------|-----|--------------|--------------|
| **A** | GMKtec NucBox K8 Plus | Ryzen 7 8845HS (8C/16T) | 12 GB | Radeon 780M | NVMe 1 TB | Linux | `100.101.211.85` | **SS.001+002** — Pengelolaan & Pengembangan |
| **B** | ASUS ROG Strix GL504GM | i7-8750H (6C/12T) | 16 GB | GTX 1060 Mobile | SSD 98 GB | Ubuntu | `100.71.78.45` | **SS.003+004** — Penerimaan Wakaf |
| **C** | MSI Bravo 15 A4DDR | Ryzen 7 4800H (8C/16T) | 8 GB | RX 5500M | SSD 500 GB | Ubuntu | `100.65.222.9` | **SS.005+006** — Penjagaan Aset |
| **D** | ZenBook 14 UX433FA | i7-8565U (4C/8T) | 16 GB | UHD 620 | NVMe 512 GB | Ubuntu | `100.123.94.89` | **SS.007+008** — Penyaluran Manfaat |
| **E** | MacBook Pro M4 | Apple M4 (ARM64) | 16 GB | M4 GPU | SSD 1.8 TB | macOS 26.4.1 | `100.92.25.94` | **SS.009+010** — Keuangan & Pelaporan |
| **F** | MINIBOOK-RIDLO | Celeron J4125 (4C/4T) | 12 GB | Intel UHD | SSD 75 GB | Windows 11 | `100.113.208.94` | **Dashboard Display** |

### Cluster Totals
- **CPU:** 38 Cores / 52 Threads
- **RAM:** 80 GB
- **GPU:** M4, Radeon 780M, GTX 1060, RX 5500M, UHD 620
- **Storage:** ~3.5 TB

---

## 🎯 Node Detail — Per LSP BWI Scheme

### Node A — Pengelolaan & Pengembangan (SS.001 + SS.002)
**Hardware:** GMKtec NucBox K8 Plus (Ryzen 7 8845HS, 12GB RAM, 1TB NVMe, dual 2.5G LAN)

**Services:**
- **Odoo ERP** — Core wakaf management system
- **N8N** — Workflow automation untuk pengelolaan aset
- **PostgreSQL** — Database utama
- **Grafana + Prometheus** — Monitoring cluster

**Agent Functions:**
- SS.001: Perencanaan investasi, analisis ROI, portfolio optimization
- SS.002: Monitoring aset real-time, maintenance scheduling, performance tracking

---

### Node B — Penerimaan Wakaf (SS.003 + SS.004)
**Hardware:** ASUS ROG Strix (i7-8750H, 16GB RAM, GTX 1060, SSD 98GB)

**Services:**
- **Hermes Agent** — Penerimaan & verifikasi workflow
- **Ollama (light)** — Local LLM untuk verifikasi dokumen

**Agent Functions:**
- SS.003: Perencanaan penerimaan, screening wakif, due diligence
- SS.004: Verifikasi harta wakaf, registrasi database, legal compliance

**Note:** Storage 98GB tipis — log ship ke Node A, Docker prune rutin.

---

### Node C — Penjagaan Aset (SS.005 + SS.006)
**Hardware:** MSI Bravo 15 (Ryzen 7 4800H, 8GB RAM, RX 5500M, SSD 500GB)

**Services:**
- **Hermes Agent (lightweight)** — Monitoring & security
- **Surveillance tools** — Camera integration, IoT sensors

**Agent Functions:**
- SS.005: Perencanaan keamanan, risk assessment, insurance planning
- SS.006: Real-time monitoring, maintenance alerts, compliance audit

**Note:** RAM 8GB — lightweight mode, text-only agents, no embeddings.

---

### Node D — Penyaluran Manfaat (SS.007 + SS.008)
**Hardware:** ZenBook 14 (i7-8565U, 16GB RAM, NVMe 512GB)

**Services:**
- **Hermes Agent** — Distribusi & beneficiary management
- **Ollama (secondary)** — Light models: phi4, qwen2.5

**Agent Functions:**
- SS.007: Perencanaan penyaluran, beneficiary screening, impact assessment
- SS.008: Distribusi manfaat, monitoring penerima, feedback collection

---

### Node E — Keuangan & Pelaporan (SS.009 + SS.010)
**Hardware:** MacBook Pro M4 (Apple M4, 16GB RAM, 1.8TB SSD)

**Services:**
- **Ollama (primary)** — Main LLM inference server
- **9Router** — Routing layer
- **Analytics engine** — Financial analysis & report generation

**Agent Functions:**
- SS.009: Analisis kinerja keuangan (M4 Neural Engine), real-time dashboard
- SS.010: Generasi laporan otomatis, audit trail, compliance reporting

**Note:** M4 Neural Engine optimal untuk analitik & report generation.

---

### Node F — Dashboard Display
**Hardware:** MINIBOOK-RIDLO (Celeron J4125, 12GB RAM, Windows 11)

**Services:**
- **Browser/VNC** — Grafana dashboard viewer
- **Tailscale** — Secure access

**Note:** Celeron lemah — hanya display, semua compute di Node A/E.

---

## 🔄 Failover Strategy

| If Node Fails | Failover To | Impact |
|---------------|-------------|--------|
| A (SS.001+002) | E (MacBook M4) | Odoo + DB migrate, performa turun |
| B (SS.003+004) | D (ZenBook) | Verifikasi pindah, ollama light jalan |
| C (SS.005+006) | A (NucBox) | Monitoring merge ke Node A |
| D (SS.007+008) | B (ROG) | Penyaluran pindah, RAM 16GB cukup |
| E (SS.009+010) | D (ZenBook) | Analitik pindah, ollama secondary jadi primary |
| F (Display) | Any node (VNC remote) | Dashboard accessible dari mana saja |

---

## ⚠️ Known Issues & Mitigations

| Node | Issue | Mitigation |
|------|-------|------------|
| A | Single point of failure untuk DB | Backup PostgreSQL ke Node E tiap 6 jam |
| B | Storage 98GB tipis | Docker prune weekly, log ship ke Node A, NFS mount |
| C | RAM 8GB terbatas | Lightweight agents, text-only, no embeddings, no Ollama |
| D | CPU U-series low-power | Jangan run heavy LLM, light models only |
| E | macOS = Docker beda | Use OrbStack/Docker Desktop, bind mount beda path |
| F | Windows 11 + Celeron lemah | Reinstall Ubuntu atau WSL2, cuma display |

---

## 🚀 Quick Start

### Prerequisites
- Tailscale installed & authenticated di semua node
- SSH key-based auth configured
- Docker + Docker Compose di Linux nodes (A, B, C, D)

### Setup Per Node

```bash
# Node A (Linux/NucBox)
sudo apt update && sudo apt install docker.io docker-compose tailscale
sudo tailscale up
docker-compose -f docker-compose/node-a.yml up -d

# Node B (Ubuntu/ROG)
sudo apt update && sudo apt install docker.io docker-compose tailscale
sudo tailscale up
docker-compose -f docker-compose/node-b.yml up -d

# Node C (Ubuntu/MSI)
sudo apt update && sudo apt install docker.io docker-compose tailscale
sudo tailscale up
docker-compose -f docker-compose/node-c.yml up -d

# Node D (Ubuntu/ZenBook)
sudo apt update && sudo apt install docker.io docker-compose tailscale
sudo tailscale up
docker-compose -f docker-compose/node-d.yml up -d

# Node E (macOS/MacBook)
brew install orbstack tailscale ollama
ollama serve
# Hermes agent run via native macOS

# Node F (Windows/MINIBOOK)
# Install WSL2 + Ubuntu, atau reinstall ke Ubuntu native
# Cuma browser + VNC viewer
```

### Access Services

| Service | URL | Node | LSP BWI |
|---------|-----|------|---------|
| Odoo ERP | `http://100.101.211.85:8069` | A | SS.001+002 |
| N8N | `http://100.101.211.85:5678` | A | SS.001+002 |
| Grafana | `http://100.101.211.85:3000` | A | Monitoring |
| Prometheus | `http://100.101.211.85:9090` | A | Monitoring |
| Ollama Primary | `http://100.92.25.94:11434` | E | SS.009+010 |
| Ollama Secondary | `http://100.123.94.89:11434` | D | SS.007+008 |
| Ollama Light | `http://100.71.78.45:11434` | B | SS.003+004 |

---

## 📁 Repo Structure

```
waqf-agentic-queue-framework/
├── README.md                          # This file
├── docs/
│   ├── architecture.md                # Detailed architecture
│   ├── lsp-bwi-schemes.md            # LSP BWI scheme breakdown
│   ├── failover.md                    # Failover procedures
│   └── troubleshooting.md             # Common issues
├── node-a/                            # SS.001+002 — Pengelolaan
│   ├── docker-compose.yml
│   ├── odoo/
│   ├── n8n/
│   └── monitoring/
├── node-b/                            # SS.003+004 — Penerimaan
│   ├── docker-compose.yml
│   └── hermes/
├── node-c/                            # SS.005+006 — Penjagaan
│   ├── docker-compose.yml
│   └── hermes/
├── node-d/                            # SS.007+008 — Penyaluran
│   ├── docker-compose.yml
│   ├── hermes/
│   └── ollama/
├── node-e/                            # SS.009+010 — Keuangan
│   ├── ollama/
│   └── 9router/
├── node-f/                            # Dashboard Display
│   └── dashboard/
├── scripts/
│   ├── setup-node.sh                  # Setup script Linux nodes
│   ├── health-check.sh                # Cluster health check
│   ├── backup.sh                      # Backup script
│   └── lsp-bwi-sync.sh               # Sync dengan skema LSP BWI
└── shared/
    ├── nginx/                         # Reverse proxy configs
    └── env.example                    # Environment template
```

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| AI/LLM | Ollama, OpenRouter |
| Orchestration | Hermes Agent, 9Router |
| ERP | Odoo |
| Automation | N8N |
| Database | PostgreSQL |
| Monitoring | Grafana, Prometheus |
| Networking | Tailscale |
| Deployment | Docker Compose |

---

## 📜 License

MIT License — Wakaf Produktif Initiative

---

> **Built by:** Ridlo Abelian  
> **Project:** WAQF (Waqf Agentic Workflow)  
> **Certification:** LSP BWI (Badan Wakaf Indonesia)  
> **Domain:** [fwp.or.id](https://fwp.or.id) — Forum Wakaf Produktif
