---
name: "tailor-resume"
description: "Use when the user shares a job description and wants a tailored resume: copies their base Google Doc resume into the current month's folder and tailors the headline, blurb and skills, kept to one page."
---

# Tailor resume for a job application

Input: a job description (pasted, attached, or a link) and, if not obvious from it, the company name. Output: a one-page tailored copy of the base resume in Google Drive, plus a short gap analysis in the reply.

Needs the Google Drive and Google Docs connectors. If a `google-workspace` skill is available, load it and its Docs reference before the first Drive or Docs call.

## Your details (fill these in once)

Edit this block after installing the skill. Anything left as a placeholder is asked for on first use.

- Full name: `<YOUR NAME>`
- Base resume: Google Doc titled `<YOUR NAME> Resume | <YEAR>` (ID `<BASE_RESUME_DOC_ID>`). If the ID fails, search Drive by that title. Never edit the base, only copies.
- Parent folder for applications: `<PARENT_FOLDER_ID>`
- Month folders: `Job Applications <Month> <Year>` (for example `Job Applications December 2026`), inside the parent folder. Use the current month in time zone `<IANA_TIME_ZONE>`. If the folder does not exist, create it in the parent.
- Copy title: `<YOUR NAME> Resume | <Company>`
- Headline form: `<YOUR TITLE> | <FOCUS> + <FOCUS>`, all caps
- Blurb limit: 225 characters (two lines on the page; adjust to your template)
- Skills line limit: 105 characters per line, label included (adjust to your template)

### First use

If any value above still contains `<...>`, ask the user for it in one message before doing anything else: their name, a link to the base resume, a link to the folder the copies should go in, and their time zone. Take the IDs from the links. Use those values for the rest of the conversation, and tell the user once that they can save them into this block so they are not asked again.

## Steps

1. Read the job description. Read the base resume with Drive `read_file_content` so the tailoring uses its current text.
2. Search the month folder for an existing copy for this company. If one exists, tailor that file and do not make a second copy. Otherwise `copy_file` the base into the month folder with the copy title above.
3. Draft the tailored content (rules below).
4. Apply it to the copy with the Docs connector (method below).
5. Verify one page (check below). If it runs over, shorten the blurb or skills lines and re-check. Never change fonts, margins or spacing to make it fit.
6. If the application-tracker skill is installed, log or update this application in the user's tracker with the resume link (in their resume field if they track one, otherwise in the `applied` event), following that skill. Otherwise skip this step.
7. Reply with the linked file name, the headline, blurb and skills as plain text, and the gap analysis. Keep it short.

## What to tailor

Change only these three things. Leave work experience, projects, education and contact lines exactly as they are unless the user asks.

- **Headline**: one line in the headline form above. Reflect the role's focus and keep a title the user has actually held or can claim.
- **Blurb**: 1 to 2 sentences within the blurb limit. Starts from the experience the base resume actually shows and leans toward the job's domain.
- **Skills & Expertise**: exactly three category lines, 15 to 20 skills in total, each skill separated by ` | `. Each whole line stays within the skills line limit so it does not wrap. Pick the most repeated and relevant skills from the job description, and use the job description's wording where it is accurate.

Honesty rule: include only skills backed by something on the resume or that the user has stated. Do not add a job-description keyword they cannot defend in an interview. Missing requirements go in the gap analysis, not the skills section.

ATS rule: plain text only. No tables, columns, text boxes, icons or images.

## Applying the edit

This assumes the base resume has, in order: a contact block, a bold headline line, a blurb paragraph, and a `SKILLS & EXPERTISE` heading followed by three lines in the form `Label: skill | skill | skill`. If the base resume is laid out differently, find the equivalent paragraphs and say what you matched.

1. `read_doc` the copy and work out the paragraph ranges and the `revisionId`. If the result is saved to a file and the `google-workspace` skill's `docs_index.py` is available, run its `outline` command on it.
2. The paragraphs to change are: the headline (the bold line right after the contact block), the blurb (next paragraph), and the three lines under `SKILLS & EXPERTISE`.
3. Send one `update_doc` batch with `writeControl.requiredRevisionId`, ordered from the highest index to the lowest. For each paragraph: `deleteContentRange` over `[start, end - 1]`, `insertText` at `start`, then `updateTextStyle` with `fields: "bold"`.
   - Skills lines: set bold false over the whole new line, then bold true over the label up to and including its colon. The values after the colon are not bold.
   - Blurb: bold false.
   - Headline: bold true.
4. Do not touch any other paragraph or any font, size or spacing.

## One-page check

Export the copy with Drive `download_file_content` and `exportMimeType: application/pdf`. Run `pdfinfo` on the saved file and confirm `Pages: 1`. Render page one with `pdftoppm -r 70 -png` and look at it: the skills labels are bold and the values are not, no skills line wraps, and the last section of the resume is still on the page. If code cannot run, say the page count was not checked.

## Gap analysis

After the file link, list the job's requirements the resume does not cover, most important first, in a few bullets. Flag any hard prerequisite the user does not meet. Also name any skill included that no bullet directly shows, so they can prepare a story for it.
