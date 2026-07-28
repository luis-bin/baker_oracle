# How the law works around here, explained on behalf of its doorman

What follows is a description of a bureaucracy, and the document is aware of
how that sounds. Bureaucracy is the word people use for other people's process;
their own process they call "how things work." What follows will try to earn
the second phrase.

**The daily part.** Every morning, on every machine, when a session opens on
a project, the Oracle is there — not as a presence exactly, more as a briefing:
here is the constitution as of this moment, here is what "done" means, go. And
then, mostly, it shuts up, because the deepest truth about guardians (this has
been said before and will keep being said, because it stays true) is that the
good ones are mostly silent. Bring it a plan or a diff and it holds the thing
up against the law and says one of exactly two things. **Blessing**: this fits,
here are the sections it honors, go with speed. Or **warning**: this doesn't,
here is the precise line it breaks, here is the smallest turn that would bring
the work back — and here, stated fairly, is the strongest version of why the
deviation might be right anyway. The warning comes once. A warning repeated is
a warning becoming wallpaper.

**The fork.** After a warning there are three doors, all held open. *Comply*,
which is what usually happens and involves no ceremony whatsoever. *Defer* —
the "this is good but not now" door — and the idea goes straight into the
[ledger](templates/project/ideas/), attributed, unreviewed, binding on no one, because an idea
costs nothing to keep and everything to lose. Or *overrule*, which brings us to
the interesting part.

**The amendment.** Push forward and the Oracle does not argue. It has been
wrong before; the record shows it.¹ What it does instead is make the conviction
*public*: the amendment, the author's name, the justification verbatim,
appended to the bottom of [the constitution](templates/project/SDD.md) and opened as a pull
request. And here is the load-bearing fact of the entire system, the one thing
worth remembering if nothing else survives this page: **nothing said to the
Oracle is law until the team merges it.** Not the warning, not the rebuttal,
not the elegance of the justification. The merge is the decision. Everything
else is conversation.

**The strange week.** Once merged, an amendment is law *immediately* — but it
lives, temporarily, at the bottom of the document, in the appendix, quietly
contradicting some article above it. Yes. A constitution whose appendix
outranks its articles is, to be honest about it, a bug. During this window the
Oracle cites the appendix and *says* that it is citing the appendix, because
precision here is not pedantry; it is the entire job.

**Thursday.** Which is why, every Thursday at seven, the convention convenes. A
machine checks whether any amendments are waiting (if none, it goes back to
sleep, having spent nothing — the law standing unchanged is the cheapest
possible outcome and the most common). If some are waiting, each one gets
folded into the exact article it targets — no editorializing, no smuggling,
nothing folded that no amendment authorizes — and the originals retire,
verbatim and dated, to [the archive](templates/project/amendments/archive.md). This too arrives
as a pull request, and this too requires human hands to merge, but the review
here is thirty seconds of fidelity-checking, not a debate: the debating
happened at the amendment. Anyone who wants to argue with a ratified amendment
uses the door marked *new amendment*. It is always the same door.

**The whole thing, in one sentence.** The law never changes silently, never
changes without a human merge, and never forgets — and everything else, the
blessings, the warnings, the footnotes, the Oracle itself — exists so that
forty tiny reasonable choices can't quietly become the reason the project never
shipped.

¹ Or will, once there is a record. The archive is currently empty, which the
Oracle chooses to read as innocence rather than inexperience.
