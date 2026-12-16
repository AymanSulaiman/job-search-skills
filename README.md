# job-search-skills

Claude skills for the repetitive parts of a job search. Each one is a plain `SKILL.md` file of instructions that Claude follows when the task comes up.

| Skill | What it does | Needs |
| --- | --- | --- |
| [tailor-resume](skills/tailor-resume/SKILL.md) | Takes a job description, copies your base Google Doc resume into this month's folder, and tailors the headline, blurb and skills. Checks it is still one page and lists the gaps honestly. | Google Drive and Google Docs connectors |
| [application-tracker](skills/application-tracker/SKILL.md) | Keeps your own tracker of every application, as a CSV file or a Google Sheet it creates. Logs new applications, updates them as you hear back, and reports what is coming up and what has gone quiet. No outside template or service. | File access (Claude Code) or the Google Drive and Sheets connectors |
| [mock-coding-interview](skills/mock-coding-interview/SKILL.md) | Runs a timed mock round for a software, data or AI engineering interview. Reads the invite and recruiter emails, researches the company, plays the interviewer, then gives scored feedback and a practice plan. | Works with nothing connected; better with Gmail, Google Calendar and web search |

## Install

**Claude apps:** download the `.skill` file for the skill you want from [`dist/`](dist) and add it as a skill in Claude. Skills need to be enabled for your account or organization.

**Claude Code:** copy the skill's folder into `~/.claude/skills/` (or `.claude/skills/` inside a project).

```bash
git clone https://github.com/AymanSulaiman/job-search-skills
cp -r job-search-skills/skills/tailor-resume ~/.claude/skills/
```

## Set up

- **tailor-resume:** open its `SKILL.md` and fill in the "Your details" block: your name, the Google Doc ID of your base resume, the Drive folder your tailored copies go in, and your time zone. If you skip this, the skill asks for them the first time you use it. It expects a resume with a headline line, a short blurb and a three-line skills section; the skill says how to adapt if yours differs.
- **application-tracker:** no setup. The first time you log an application it creates the tracker and tells you where it is. tailor-resume logs to it automatically when both are installed.
- **mock-coding-interview:** no setup. Say "run a mock interview for my next round" and it finds the interview on your calendar, or name the company and round yourself.

## What these skills will and will not do

- tailor-resume only ever edits copies, never the base resume, and only adds skills your resume already backs up. Missing requirements are reported as gaps instead of being written in.
- mock-coding-interview reads your email and calendar but never sends, replies, accepts or changes anything.

## Changing a skill

Edit the `SKILL.md`, then run `./package.sh` to rebuild the files in `dist/`.

## License

MIT. See [LICENSE](LICENSE).
