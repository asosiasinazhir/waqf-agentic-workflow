---

# LSP BWI Certification Schemes — Agent Mapping

## Overview

WAQF (Waqf Agentic Workflow) is mapped to **10 LSP BWI (Lembaga Sertifikasi Profesi Badan Wakaf Indonesia)** certification schemes. Each scheme represents a domain competency that is implemented as an AI agent node in the distributed cluster.

---

## Scheme Breakdown

### SS.001 — Perencanaan Pengelolaan & Pengembangan Harta Benda Wakaf
- **Type:** Okupasi
- **Level:** 0
- **Node:** A
- **Agent Role:** Investment planning, portfolio optimization, asset development strategy
- **Functions:**
  - Analisis kelayakan investasi
  - Perencanaan pengembangan aset wakaf
  - Optimasi portfolio investasi
  - Risk assessment investasi

### SS.002 — Pelaksanaan Pengelolaan & Pengembangan Harta Benda Wakaf
- **Type:** Klaster
- **Level:** 0
- **Node:** A
- **Agent Role:** Asset monitoring, maintenance execution, performance tracking
- **Functions:**
  - Monitoring real-time aset wakaf
  - Scheduling maintenance
  - Tracking ROI pengembangan
  - Reporting kinerja aset

### SS.003 — Perencanaan Penerimaan Harta Benda Wakaf
- **Type:** Okupasi
- **Level:** 0
- **Node:** B
- **Agent Role:** Donor screening, due diligence, acceptance planning
- **Functions:**
  - Screening calon wakif
  - Due diligence harta benda
  - Perencanaan proses penerimaan
  - Legal compliance check

### SS.004 — Pelaksanaan Penerimaan Harta Benda Wakaf
- **Type:** Okupasi
- **Level:** 0
- **Node:** B
- **Agent Role:** Asset verification, registration, documentation
- **Functions:**
  - Verifikasi fisik & legal harta
  - Registrasi database wakaf
  - Dokumentasi penerimaan
  - Sertifikat & legalisasi

### SS.005 — Perencanaan Penjagaan Harta Benda Wakaf
- **Type:** Klaster
- **Level:** —
- **Node:** C
- **Agent Role:** Security planning, risk assessment, insurance planning
- **Functions:**
  - Perencanaan sistem keamanan
  - Risk assessment aset
  - Insurance planning
  - Compliance audit planning

### SS.006 — Pelaksanaan Penjagaan Harta Benda Wakaf
- **Type:** Okupasi
- **Level:** 0
- **Node:** C
- **Agent Role:** Real-time monitoring, maintenance, compliance audit
- **Functions:**
  - Real-time monitoring keamanan
  - Maintenance rutin
  - Compliance audit execution
  - Incident response

### SS.007 — Perencanaan Penyaluran Manfaat & Hasil Pengembangan
- **Type:** Klaster
- **Level:** —
- **Node:** D
- **Agent Role:** Beneficiary planning, impact assessment, distribution strategy
- **Functions:**
  - Perencanaan penyaluran manfaat
  - Beneficiary screening
  - Impact assessment
  - Distribution strategy

### SS.008 — Pelaksanaan Penyaluran Manfaat & Hasil Pengembangan
- **Type:** Okupasi
- **Level:** 0
- **Node:** D
- **Agent Role:** Benefit distribution, monitoring, feedback collection
- **Functions:**
  - Distribusi manfaat
  - Monitoring penerima manfaat
  - Feedback collection
  - Reporting penyaluran

### SS.009 — Penyajian Informasi Kinerja Keuangan Lembaga Pengelola
- **Type:** Klaster
- **Level:** 9
- **Node:** E
- **Agent Role:** Financial analytics, real-time dashboard, performance metrics
- **Functions:**
  - Analisis kinerja keuangan (M4 Neural Engine)
  - Real-time dashboard generation
  - Performance metrics
  - Trend analysis

### SS.010 — Penyusunan Laporan Keuangan Lembaga Pengelola
- **Type:** Klaster
- **Level:** 9
- **Node:** E
- **Agent Role:** Automated report generation, audit trail, compliance reporting
- **Functions:**
  - Generasi laporan otomatis
  - Audit trail
  - Compliance reporting
  - Financial statement preparation

---

## Agent Workflow Diagram

```
Wakif (Donor)
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│  NODE B (SS.003+004) — Penerimaan                        │
│  • Screening wakif                                       │
│  • Verifikasi harta                                      │
│  • Registrasi database                                   │
└─────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│  NODE C (SS.005+006) — Penjagaan                       │
│  • Keamanan aset                                         │
│  • Maintenance                                           │
│  • Compliance audit                                      │
└─────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│  NODE A (SS.001+002) — Pengembangan                    │
│  • Perencanaan investasi                                │
│  • Monitoring aset                                        │
│  • Optimasi portfolio                                    │
└─────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│  NODE D (SS.007+008) — Penyaluran                      │
│  • Perencanaan penyaluran                               │
│  • Distribusi manfaat                                    │
│  • Monitoring penerima                                   │
└─────────────────────────────────────────────────────────┘
    │
    ▼
┌─────────────────────────────────────────────────────────┐
│  NODE E (SS.009+010) — Keuangan & Pelaporan             │
│  • Analisis kinerja keuangan                            │
│  • Laporan otomatis                                      │
│  • Dashboard real-time                                   │
└─────────────────────────────────────────────────────────┘
    │
    ▼
Muwakif / Nadzir / Regulator
```

---

## Certification Levels

| Level | Description | Nodes |
|-------|-------------|-------|
| 0 | Entry-level competency | A, B, C, D |
| 9 | Expert-level competency | E |

Node E (SS.009+010) handles Level 9 certification — the most advanced financial analysis and reporting functions.

---

## Integration with LSP BWI

WAQF agents can be used to:
1. **Train asesi** — Simulate certification scenarios
2. **Assess readiness** — Pre-certification evaluation
3. **Document evidence** — Automated portfolio for asesi
4. **Monitor compliance** — Continuous competency tracking

---

> **Source:** [LSP BWI Skema Sertifikasi](https://www.lspbwi.com/skema.php)
> **Project:** WAQF (Waqf Agentic Workflow)
> **Built by:** Ridlo Abelian
