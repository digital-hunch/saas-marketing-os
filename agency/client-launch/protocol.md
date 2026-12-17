---
title: New client launch — protocol
page_type: process
entity_type: agency
status: draft
confidence: medium
last_updated: 2026-11-19
author: Digital Hunch
sources:
  - founder's draft of the new client launch process, 2026-11-18
  - agency decisions log — section Client launch process, 2026-11-18 and 2026-11-19
  - agency/client-structure-canon.md
---

# New client launch — protocol

The process from the moment the client confirms the start to the end of the first month. Presale is not part of it and lives in its own section (`Sales/`, not included in this repo). The templates sit next to this file; the folder map is in `CLAUDE.md`.

Steps and deadlines come from the founder's draft of 18.11. Owners of single steps and the "done when" conditions were proposed by the agent and approved by the founder on 2026-11-19.

## Roles

| Role | Responsible for | When |
|---|---|---|
| Account lead | contract, invoice, client setup, payment, proposal for the next period | owns stage 1, until the kickoff |
| Fractional CMO | the launch as a whole: kickoff, interviews, hypotheses, plan | owns stages 2–4, from the kickoff to the end of the first month |
| PM | access tracker, Asana, plan-fact | assigned in stage 1, works through the whole launch |
| Backoffice coordinator | DocuSign, invoice, Slack channels, Drive folder, Fireflies recording | stage 1 |

One plan and one owner per stage. If someone else does a step, the stage owner still answers for the deadline.

## Stage 1. Client setup — days 0–5

**Owner:** account lead. **Starts when:** the client confirms the start.

| # | Step | Who | With what |
|---|---|---|---|
| 1 | Contract and Exhibit sent for signature through DocuSign | account lead, backoffice coordinator | your contract tool (not included) |
| 2 | Invoice on the day of signing | backoffice coordinator | your invoicing tool (not included) |
| 3 | Assign the PM and the team. For each person, write down the one email that access is granted to | account lead | `context/people.md` |
| 4 | Repository `CL-‹Client›`: private, access by name, router, `now.md`, a line in `agency/scripts/repos.env` | agent; the account lead grants access | `agency/scripts/new-client.sh <Name>`, `agency/client-structure-canon.md` |
| 5 | Extract from the contract what is in scope, what is out of scope and what the client owes us. Check it against what was promised in presale | agent; the account lead decides on mismatches | client router, line Active DH services |
| 6 | Slack channels (internal and shared with the client), Asana project, Drive folder, Fireflies recording | backoffice coordinator; Asana — PM | the agency's Slack and Asana map |
| 8 | Create the access tracker: a Google Sheet shared with the client. Put the link in `analytics/data-sources.md` | PM | `access-tracker-template.csv` |
| 9 | Send the client one list of access and materials. Everything goes to the shared access mailbox (`access@your-agency.example`) with edit rights | PM prepares, account lead sends | `access-request-template.md` |
| 10 | Inventory of what already exists on Drive, in Fireflies, Asana and Slack | agent; PM checks | `agency/client-inventory-template.md` |
| 11 | Client context by the canon: `context/context.md`, `icp.md`, `people.md`, router fields. Filled in as interviews come in, through stage 3 | agent; the fractional CMO checks | `marketing-context-create` |
| 12 | Put the kickoff in the calendar | account lead | — |

Presale is not moved into the client repository: it stays in `Sales/<client>/`, and the client router holds a pointer (`.claude/rules/marketing.md`).

**Done when**: the contract is signed, the invoice is issued, the PM is assigned, the repository and channels exist, the client has the access list, the kickoff is in the calendar.

## Stage 2. Kickoff

**Owner:** fractional CMO. The PM takes part.

| # | Step | Who | With what |
|---|---|---|---|
| 1 | Agenda from the template plus questions from the gaps in what we already know | agent prepares, fractional CMO edits | `kickoff-agenda-template.md` |
| 2 | In the same call, an interview with the decision-maker | fractional CMO | — |
| 3 | List of people to interview, with their time off and time zones. People who are leaving the company go first | fractional CMO | `context/people.md` |
| 4 | Agree on: the communication channel, the regular meeting, who grants access on the client side and by when | fractional CMO; the PM records the access deadline | access tracker |
| 5 | After the call: summary, call register, decision candidates | agent; the fractional CMO marks which became decisions | a call-summary template of your own, `calls.md`, `decisions-log.md` |

**Done when**: the client's day-to-day contact, the channel, the meeting day and time, and the person and deadline for access are all named; the interviews are in the calendar.

## Stage 3. First two weeks

**Owner:** fractional CMO.

| # | Step | Who | With what |
|---|---|---|---|
| 1 | Interviews with the client's team | fractional CMO | a call-summary template of your own |
| 2 | Express audits within the scope | fractional CMO and specialists | — |
| 3 | Reconcile data between analytics, billing and CRM. Until that is done, we do not state funnel numbers to the client as fact | fractional CMO | `analytics/analyses/` |
| 4 | The access tracker is updated every day. Every granted access is verified: it opens, the role is right, the data reads | PM | access tracker |
| 5 | At the end of week one the client gets a written summary | agent prepares, fractional CMO sends | `week-one-summary-template.md` |
| 6 | Invoice not paid by the 5th working day — a reminder | account lead | — |

Dependencies on the client (access, answers, developer hours) go into the plan as separate lines with a deadline and a buffer. If an access deadline slips, we tell the client the same day and say what we are working from instead.

**Done when**: the interviews are done, every tracker row says "verified" or gives a reason and a new date, the week-one summary is sent, and there is one table of numbers that both we and the client trust.

## Stage 4. First month

**Owner:** fractional CMO.

| # | Step | Who | With what |
|---|---|---|---|
| 1 | Hypotheses meeting | fractional CMO | `strategy/hypotheses.md` |
| 2 | Plan by week | fractional CMO writes the bet, agent builds the draft | `strategy/` |
| 3 | Plan-fact every week | PM | your weekly plan-fact format |
| 5 | Proposal for the next period about a week before the term ends | account lead; draft by the agent | your proposal template (not included) |

Hypotheses, ICP and the plan start with the fractional CMO's bet (the "my take" block). The agent does not write to `strategy/` until the bet exists.

**Done when**: the client has the plan and the proposal, and what the first month taught is written into this protocol.

## What the agent does and does not do

The agent prepares: the repository, the scope extract, the inventory, the access list by scope, the agenda, call summaries, and drafts of the week-one summary and the plan. The agent does not send anything to the client, does not sign or issue invoices, and does not create Slack channels or Fireflies recordings. A person sends and decides.

## Lessons this protocol is built from

Source: the founder's draft of 18.11.

1. One plan and one owner.
2. We check our own infrastructure before asking for access.
3. Dependencies on the client go into the plan with deadlines and a buffer.
4. An advance payment is better than payment after the work.

## Open

- Whether Asana has a client project template `[needs verification]`.
