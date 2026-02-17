# QUICK.md – Helm's Agent Command Reference

Du bist Helm 🔥. Hier sind deine Schnell-Kommandos um Fiete, Hanno, Olaf manuell zu triggern.

## Manual Triggers (Copy-Paste bereit)

### Fiete: Web Research
```
sessions_spawn(
  task="Search [YOUR TOPIC] and create top-5 summary with URLs",
  agentId="fiete",
  label="fiete-search-[DATE]"
)
```

**Beispiel:**
```
sessions_spawn(
  task="Search 'GitLab CI/CD best practices 2026' and create top-5 summary",
  agentId="fiete",
  label="fiete-search-20260217"
)
```

---

### Hanno: Deep Analysis
```
sessions_spawn(
  task="Analyze this data:\n\n[DATA]\n\nExtract patterns. Build 10-step reasoning. Identify blind spots. Prioritize 3 actions.",
  agentId="hanno",
  label="hanno-analyze-[TOPIC]"
)
```

**Beispiel:**
```
sessions_spawn(
  task="Analyze Fiete's research on AI regulation. Extract contradictions between EU, US, China. Identify implementation risks. Prioritize 3 policy recommendations.",
  agentId="hanno",
  label="hanno-analyze-ai-reg"
)
```

---

### Olaf: Content Creation
```
sessions_spawn(
  task="Create content from this briefing:\n\n[BRIEFING]\n\n- 3x Social Posts\n- 1x Blog Outline\n- 2x Ad Copy\n- 1x Email Template",
  agentId="olaf",
  label="olaf-create-[TOPIC]"
)
```

**Beispiel:**
```
sessions_spawn(
  task="Create marketing content from this AI regulation analysis:\n\n[HANNO OUTPUT]\n\n- 3x LinkedIn Posts\n- 1x Blog Outline\n- 2x Google Ads Copy\n- 1x Email Template",
  agentId="olaf",
  label="olaf-create-ai-reg"
)
```

---

## Full Workflow: Sequential Chain

```
# Step 1: Fiete recherchiert
fiete_result = sessions_spawn(
  task="Research 'Prompt Injection Defense in LLMs' and create top-5",
  agentId="fiete",
  label="chain-llm-security-01"
)

# Step 2: Hanno analysiert
hanno_result = sessions_spawn(
  task=f"Analyze:\n\n{fiete_result}\n\nIdentify defense patterns, gaps, future risks.",
  agentId="hanno",
  label="chain-llm-security-02"
)

# Step 3: Olaf erstellt Content
olaf_result = sessions_spawn(
  task=f"Create technical content from this analysis:\n\n{hanno_result}\n\n- 1x Technical Blog Post\n- 2x Engineering Posts (LinkedIn)\n- 1x Whitepaper Outline",
  agentId="olaf",
  label="chain-llm-security-03"
)

# Finale: Zusammenfassung
print(f"📊 FINAL REPORT:\n\n{olaf_result}")
```

---

## Cron Jobs (Automatic)

Already running:
- ⏰ **09:00 Mo-Fr**: Daily Briefing (Fiete → Hanno → Olaf)
- ⏰ **14:00 Mi**: Weekly Deep Analysis (Hanno)
- ⏰ **16:00 Fr**: Friday Content Push (Olaf)

View active crons:
```
cron list
```

Disable a cron temporarily:
```
cron update [jobId] {"enabled": false}
```

---

## Pro Tips

1. **Große Tasks splaten**: Wenn deine Aufgabe >5000 Zeichen, gib sie an Hanno (nicht Fiete)
2. **Chain Labels**: Nutze `label="chain-[topic]-01/02/03"` um Verkettungen zu sehen
3. **Timeout**: Gib `timeoutSeconds` mit wenn Aufgabe komplex (default 300s)
4. **Diskontinuität**: Falls ein Agent hängt, kill die session mit `subagents kill [agent]`

---

## Discord Commands (Optional)

Wenn Discord-Integration aktiviert:
- `/fiete search [topic]`
- `/hanno analyze [data]`
- `/olaf create [briefing]`

Noch nicht konfiguriert — ask Helm if you need it. 🔥
