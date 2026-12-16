# job-search-skills

Five Claude skills for the repetitive parts of a job search. Each one is a plain `SKILL.md` file of instructions that Claude follows when the task comes up.

| Skill | What it does | Needs |
| --- | --- | --- |
| [tailor-resume](skills/tailor-resume/SKILL.md) | Takes a job description, copies your base Google Doc resume into this month's folder, and tailors the headline, blurb and skills. Checks it is still one page and lists the gaps honestly. | Google Drive and Google Docs connectors |
| [application-tracker](skills/application-tracker/SKILL.md) | Keeps your own tracker of every application, as a CSV file or a Google Sheet it creates. Logs new applications, updates them as you hear back, and reports what is coming up and what has gone quiet. No outside template or service. | File access (Claude Code) or the Google Drive and Sheets connectors |
| [follow-up](skills/follow-up/SKILL.md) | Finds applications and interview loops that have gone quiet, decides who to nudge and when, and drafts short follow-ups in your own voice: thank-yous, status checks, second nudges and feedback requests. Saves them as drafts and never sends. | Works with nothing connected; better with Gmail, Google Calendar and application-tracker |
| [mock-coding-interview](skills/mock-coding-interview/SKILL.md) | Runs a timed mock round for a software, data or AI engineering interview. Reads the invite and recruiter emails, researches the company, plays the interviewer, then gives scored feedback and a practice plan. | Works with nothing connected; better with Gmail, Google Calendar and web search |
| [mock-system-design](skills/mock-system-design/SKILL.md) | Runs a system design, pipeline design or AI system design mock in three formats: live design, take-home then panel presentation, or take-home then live review with a change request. Pushes back, changes a requirement midway, then scores you and gives a practice plan. | Works with nothing connected; better with Gmail, Google Calendar and web search |

## Install

### Claude Code

Install all five skills as one plugin. In a Claude Code session:

```
/plugin install job-search-skills --marketplace AymanSulaiman/job-search-skills
```

On older versions of Claude Code, add the marketplace first, then install:

```
/plugin marketplace add AymanSulaiman/job-search-skills
/plugin install job-search-skills@aymansulaiman-job-search
```

The same commands work from your shell as `claude plugin ...`. The skills then run as `/job-search-skills:tailor-resume`, `/job-search-skills:application-tracker`, `/job-search-skills:follow-up`, `/job-search-skills:mock-coding-interview` and `/job-search-skills:mock-system-design`, and Claude also picks them up on its own when a task matches. To get updates later, run `/plugin marketplace update aymansulaiman-job-search`.

### Claude app (web, desktop and mobile)

Upload each skill you want as a ZIP file:

1. Download the ZIP for the skill:
   [tailor-resume.zip](https://github.com/AymanSulaiman/job-search-skills/raw/main/dist/tailor-resume.zip) ·
   [application-tracker.zip](https://github.com/AymanSulaiman/job-search-skills/raw/main/dist/application-tracker.zip) ·
   [follow-up.zip](https://github.com/AymanSulaiman/job-search-skills/raw/main/dist/follow-up.zip) ·
   [mock-coding-interview.zip](https://github.com/AymanSulaiman/job-search-skills/raw/main/dist/mock-coding-interview.zip) ·
   [mock-system-design.zip](https://github.com/AymanSulaiman/job-search-skills/raw/main/dist/mock-system-design.zip)
2. In Claude, open **Customize > Skills** and upload the ZIP. Don't unzip it first.
3. Make sure the skill is switched on.

Skills need code execution turned on: in **Settings > Capabilities** on Free, Pro and Max plans, or by an owner in organization settings on Team and Enterprise plans. Skills you add in the Claude app also load in Claude Code when you sign in with the same account, so you only need one of these two routes.

### Manual install for Claude Code

Copy a skill's folder into `~/.claude/skills/`, or `.claude/skills/` inside a project:

```bash
git clone https://github.com/AymanSulaiman/job-search-skills
cp -r job-search-skills/skills/tailor-resume ~/.claude/skills/
```

## Set up

- **tailor-resume:** open its `SKILL.md` and fill in the "Your details" block: your name, the Google Doc ID of your base resume, the Drive folder your tailored copies go in, and your time zone. If you skip this, the skill asks for them the first time you use it. It expects a resume with a headline line, a short blurb and a three-line skills section; the skill says how to adapt if yours differs.
- **application-tracker:** no setup. The first time you log an application it creates the tracker and tells you where it is. tailor-resume logs to it automatically when both are installed.
- **follow-up:** no setup. Ask "who should I follow up with?" or name a company. It reads your recent sent mail to match your tone, and pairs with application-tracker to find what has gone quiet.
- **mock-system-design:** no setup. Say "mock system design for my next round", name the company, or paste a take-home brief to rehearse the review.
- **mock-coding-interview:** no setup. Say "run a mock interview for my next round" and it finds the interview on your calendar, or name the company and round yourself.

## What these skills will and will not do

- tailor-resume only ever edits copies, never the base resume, and only adds skills your resume already backs up. Missing requirements are reported as gaps instead of being written in.
- follow-up only writes drafts. It never sends email, never contacts anyone you haven't already been in touch with, and never claims a competing offer you haven't confirmed.
- mock-coding-interview reads your email and calendar but never sends, replies, accepts or changes anything.

## Changing a skill

Edit the `SKILL.md`, run `./package.sh` to rebuild the ZIPs in `dist/`, bump `version` in `.claude-plugin/plugin.json` so Claude Code users get the update, and run `claude plugin validate .` before pushing.

## License

MIT. See [LICENSE](LICENSE).
