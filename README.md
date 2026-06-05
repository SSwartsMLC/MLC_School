# School Agent Builder

A Microsoft Copilot Studio agent that helps school administrators and teachers
design and build their own Copilot agents — no coding required.

The agent asks 6 structured questions then generates a ready-to-use template
the user can copy directly into Copilot Studio.

---

## Folder Structure

```
school-agent-builder/
├── solution/                        ← importable Power Platform solution
│   ├── [Content_Types].xml
│   ├── solution.xml                 ← solution metadata and version
│   ├── customizations.xml           ← agent declaration
│   └── botcomponents/
│       ├── AgentManifest.json       ← lists all topics
│       └── topics/                  ← one YAML file per topic
│           ├── Greeting.yaml
│           ├── StartBuild.yaml      ← main question flow (Q1–Q6)
│           ├── ParentComms.yaml
│           ├── LessonPlanning.yaml
│           ├── StudentWellbeing.yaml
│           ├── StaffAdmin.yaml
│           ├── Enrolment.yaml
│           ├── PolicyQA.yaml
│           ├── CustomBuild.yaml
│           ├── Fallback.yaml
│           └── Goodbye.yaml
├── scripts/
│   ├── build.ps1                    ← packages solution into .zip
│   └── new-topic.ps1                ← scaffolds a new topic file
├── releases/                        ← built .zip files (git-ignored)
└── README.md
```

---

## Build and Import

### 1. Build the importable .zip

```powershell
.\scripts\build.ps1
# or with a specific version:
.\scripts\build.ps1 -Version "1.1.0"
```

Output: `releases/SchoolAgentBuilder_v1.0.0.zip`

### 2. Import into Copilot Studio

1. Go to [make.powerapps.com](https://make.powerapps.com)
2. Select your school environment (top right dropdown)
3. **Solutions → Import solution**
4. Upload `releases/SchoolAgentBuilder_vX.X.X.zip`
5. Follow the import wizard
6. Open the agent in Copilot Studio
7. Replace all `[SCHOOL NAME]` placeholders

---

## Adding a New Topic

```powershell
.\scripts\new-topic.ps1 -Name "ExcursionApproval"
```

This creates `solution/botcomponents/topics/ExcursionApproval.yaml`
and registers it in `AgentManifest.json`.

Edit the new file and fill in the placeholders, then rebuild.

---

## Git Workflow

```powershell
# After making changes
git add .
git commit -m "feat: add ExcursionApproval topic"

# Tag a release
git tag v1.1.0
git push origin main --tags
```

### Branching convention

| Branch | Purpose |
|--------|---------|
| `main` | Stable, production-ready |
| `dev` | Active development |
| `feature/topic-name` | New topic in progress |

---

## Topic Templates Included

| Topic | Trigger phrases |
|-------|----------------|
| Parent Communication | parent email, letter to parents |
| Lesson Plan Builder | lesson plan, unit plan |
| Student Wellbeing | wellbeing, student check-in |
| Staff Admin Helper | leave request, room booking, IT request |
| Enrolment Guide | enrolment, new student |
| Policy & Curriculum Q&A | school policy, curriculum question |
| Custom Build | something else, custom agent |

---

## Configuration Checklist Before Publishing

- [ ] Replace all `[SCHOOL NAME]` in topic files
- [ ] Replace `[PHONE/EMAIL]` in PolicyQA topic
- [ ] Replace `[INSERT FORM LINK]` in Enrolment topic
- [ ] Upload school policy documents to Knowledge in Copilot Studio
- [ ] Build and test Power Automate flows (Wellbeing, Admin, Enrolment)
- [ ] Wellbeing agent reviewed by counsellor and principal
- [ ] Test each topic with 5 real example conversations
- [ ] Set authentication (staff agents: require M365 login)
- [ ] Publish to Teams or SharePoint
