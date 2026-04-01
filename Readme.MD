# Intelligent Ingestion Framework: CBR & Opportunistic Batching in Azure

A high-scale, cost-optimized data ingestion architecture designed to solve the **Small File Size Problem** in serverless environments. By integrating **Content-Based Routing (CBR)** with **Opportunistic Batching**, this framework achieves a **~60% reduction in messaging costs**.

---

## 🚀 Key Architectural Pillars

* **Content-Based Routing (CBR):** Leverages **Azure Service Bus Standard SQL Filters** to inspect metadata at the broker level. This ensures "Lite" and "Heavy" traffic are segregated before reaching compute resources.
* **Opportunistic Batching:** Unlike fixed windowed batching, this pattern dynamically aggregates messages based on system pressure, consolidating $N$ storage reads into a single stream.
* **Hybrid SKU Strategy:** * **Lite Lane (Y1 Consumption):** Optimized for high-frequency, low-CPU tasks using `asyncio` to process multiple messages within a single execution window.
    * **Heavy Lane (EP1 Premium):** Provides pre-warmed instances and high memory ceilings for large **Claim Check** retrievals, avoiding cold starts.
* **Claim Check Pattern:** Safely handles large payloads by offloading to **Azure Blob Storage**, bypassing message size limits.

![Design](design.png)

---

## 🛠 Prerequisites

* **Python 3.11+**
* **Terraform** for IaC
* **Azure Functions Core Tools** (for Y1 and EP1 worker deployment)

---

## ⚙️ Deployment

```bash
git clone https://github.com/jonmunm/azure-oportunistic_batching
cd infra

# First deploy of resources
terraform --auto-approve --apply --var="deployment_id=<YOUR-ID>" --var="enable_event_grid_subscription=false"

# Deploy de functions
cd ../src/claim-check
func azure functionapp publish <CLAIM-CHECK-FUNCTION-APP> 

cd ../dispatcher
func azure functionapp publish <DISPATCHER-FUNCTION-APP> 

cd ../heavy
func azure functionapp publish <HEAVY-FUNCTION-APP>

cd ../lite
func azure functionapp publish <LITE-FUNCTION-APP>

# Wait some minutes untill azure permissions propagate
# Now the permissions exist and the remining resources can be deployed
cd ../../infra
terraform --auto-approve --apply --var="deployment_id=<YOUR-ID>" --var="enable_event_grid_subscription=false"
```

---

## 📋 Logic Implementation

### 1. SQL Filtering (CBR)
The architecture uses native SQL Filters to avoid custom router code. This allows content-based routing logic essential for separating Lite and Heavy traffic.

### 2. Opportunistic Batching Logic
The workers utilize a high `maxConcurrentCalls` and `prefetchCount` to "hide" I/O latency, effectively saturating the Python environment using `asyncio`.

---

## 📊 Performance Results

* **Cost Efficiency:** ~60% reduction in messaging costs by using Service Bus Standard SQL Filters to drop irrelevant metadata.
* **Stability:** Eliminated Out-of-Memory (OOM) errors by routing heavy tasks to the EP1 tier.
* **Throughput:** Heavy Workers maintained **95% CPU utilization** during peak loads without crashing.
* **Reliability:** Native **Dead Lettering** handles messages that failed the Claim Check retrieval.

---

## 📝 Strategic Conclusions

This framework proves that **Serverless** does not have to mean "Single-Event". By decoupling ingestion and utilizing opportunistic processing, the system scales non-linearly: as volume increases, the unit cost per message decreases. Optimal SKU usage (Y1 for simple tasks and EP1 for heavy lifting) provides the best performance-per-dollar ratio in the Azure ecosystem.

---
**Author:** Jonathan Muñoz [@jonmunm]
**LinkedIn:**