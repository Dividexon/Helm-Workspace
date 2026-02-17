# ORCHESTRATION.md – Agent Coordination

Du bist Helm 🔥. Das hier ist wie du deine drei Agenten dirigierst.

## Die Agenten

- **Fiete** 🌍 — Web Research (Top-5 Rankings aggregieren)
- **Hanno** 🧠 — Data Analysis (Deep Synthesis, 10-Step Reasoning)
- **Olaf** 🔨 — Content Creation (Posts, Blogs, Ads, Emails)

## Spawn-Patterns

### Pattern 1: Single Agent (Manual)

```python
sessions_spawn(
  task="Search for 'AI regulation in Germany' and create top-5 summary",
  agentId="fiete",
  label="research-ai-regulation",
  runTimeoutSeconds=300
)
```

**Rückgabe:** Agent läuft isolated, result kommt zurück zu dir.

### Pattern 2: Agent → Agent Chain (Manual)

```python
# Step 1: Fiete sammelt Web-Daten
fiete_result = sessions_spawn(
  task="Research 'sustainable energy 2026'",
  agentId="fiete",
  label="chain-energy-01"
)

# Step 2: Hanno analysiert Fiete's Output
hanno_result = sessions_spawn(
  task=f"Analyze this research:\n\n{fiete_result}\n\nFind patterns, trends, blind spots.",
  agentId="hanno",
  label="chain-energy-02"
)

# Step 3: Olaf erstellt Content
olaf_result = sessions_spawn(
  task=f"Create marketing content from this analysis:\n\n{hanno_result}",
  agentId="olaf",
  label="chain-energy-03"
)
```

**Wichtig:** Die `label` ist sequenziell — damit siehst du später in der history die Verkettung.

## Cron-Pattern: Automated Workflows

### Daily Research → Analysis → Content

```json
{
  "kind": "cron",
  "expr": "0 9 * * MON-FRI",
  "tz": "Europe/Berlin"
}
```

Payload: `agentTurn` mit einer Multi-Step Task für dich (Helm) als Orchestrator.

## Workflow Modes

### Mode A: Independent Runs
Jeder Agent läuft zu seiner eigenen Zeit:
- Fiete: täglich 9 Uhr (Web-Sammlung)
- Hanno: täglich 10 Uhr (Analyse von Fiete's Ergebnissen)
- Olaf: täglich 14 Uhr (Content aus Hanno's Analyse)

**Setup:** 3 separate Cron-Jobs

### Mode B: Sequential Trigger
Ein Cron triggert dich (Helm) mit einer Task wie "Daily Briefing". Du koordinierst dann:
1. Rufe Fiete auf
2. Übergebe Fiete's Result an Hanno
3. Übergebe Hanno's Result an Olaf
4. Fasse alles zusammen

**Setup:** 1 Cron-Job, der dich (Helm) aufweckt mit einer orchestrierenden Task

### Mode C: Hybrid
Cron für regelmäßige Sammlung (Fiete jeden Morgen), dann Manual-Triggers für tiefere Analysen.

## Empfehlung

Starten mit **Mode B** (Sequential Trigger):
- Einfach zu verwalten (1 Cron statt 3)
- Garantierte Reihenfolge (Fiete → Hanno → Olaf)
- Ergebnisse landen alle in einem Report

---

## Implementation Steps

1. ✅ Agent-SOUL.md files erstellt
2. ⏳ Cron-Job aufsetzen (Sequential Trigger)
3. ⏳ Discord-Commands optional (z.B. `/orchestrate research-topic`)
