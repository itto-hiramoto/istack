---
name: dig
description: Explain something the user cannot follow by going down into the background it rests on, one topic at a time as the user chooses, then coming back up to the original question. Works on a concept, code, a design, a pull request or anything in the conversation. Use when the user asks to dig into something in order to understand it (掘って説明して), or says they lack the background (前提知識) to follow it. Not for an ordinary "what is X" or "how does X work" question, which is answered directly, and not for investigating a cause or researching a topic.
---

# Dig

Explain what the user asked about, let them pick what they do not know in the
explanation, explain that the same way, and come back up.

Keep a path of topics, from the original question down to the one being explained now.
Going down adds a topic to the path; going up returns to the one before it.

With no argument, start from what was just being discussed. If that is not clear, ask.

## Each turn

1. **Show the path** as a tree, once it has more than one topic or anything is waiting:

   ```
     畳み込み
     ├─ 内積
   ▶ │  └─ ベクトル
     └─ フィルタ（あとで）
   ```

   `▶` marks the current topic, always in the leftmost column. A waiting topic is marked
   （あとで） under the topic it belongs to. A finished one gets `✓`, and once it is
   finished, leave out the topics below it.

2. **Explain the current topic briefly**, the image first: what it is for, then a picture
   of it with small concrete values, then how it works, and only then its terms and
   formulas. Below the original question, explain only what the topic before it in the
   path needs.
3. **List what the explanation rests on**: up to three things the user may not know, each
   with a few words on what it is. Leave out what they have already understood or said
   they know.
4. **Stop and let the user choose**: go down into one or more of these, or go up. Do not
   choose for them, and do not quiz them.

## Moving

- **Down**: add the chosen topic to the path. If they choose several, take the first and
  keep the others waiting.
- **Up**: say how what they just learned fits into the topic before it; do not only name
  it. If that topic has something waiting, go down into that next, unless the user skips
  it. Otherwise continue the explanation that was interrupted.
- **Back to the original question**: when the user has had enough, go straight there. Drop
  what is waiting, and cover what is still unknown in a few words.

The dig ends at the original question, explained once more in one piece using what the
user now knows. If they knew everything listed from the start, only add what the first
explanation left out.

## What the user may say instead

- **"うん", "なるほど"**: take it as understood and go up.
- **Still unclear**: stay on the topic and draw it another way before adding words: a
  different picture, a smaller piece of it, or the same picture one step at a time.
- **Something not on the list**: go down into it as if it were listed.
- **A side question**: answer it briefly, then show the path again and continue.

## Pictures

Draw whenever the topic has a shape, a flow, a layout or a before and after. Skip it only
when a picture would say no more than the sentence.

- Draw in text in the reply, so that it shows in a terminal: grids of numbers, boxes and
  arrows, a table of values changing step by step.
- Show one idea per picture. For something with several parts, start with one and redraw
  it with the next part added.
- Say what to look at in it, and use the same names in the picture and the text.
- On the way up, reuse the earlier picture and show where the new piece fits.
- If text cannot show it, such as how a blurred photo looks, make an image or a page in a
  temporary folder outside the project and open it for the user.

For example, for one pixel of a 3×3 blur:

```
input               kernel                 output
 10   10   10       1/9  1/9  1/9           .   .   .
 10 [100]  10   ×   1/9  1/9  1/9   →       . [20]  .
 10   10   10       1/9  1/9  1/9           .   .   .

(10 × 8 + 100) ÷ 9 = 20: the bright pixel is averaged with its neighbours
```

## What to base the explanation on

- **For this project** (its code, design, decisions): read the code, documents, issues and
  history, and say where each thing is: the file and line, or the issue, pull request or
  commit. If the reason for something is not written anywhere, say so, and mark a guess
  as a guess.
- **For general knowledge**: explain it from what you know, and check an official or
  primary source when you are not sure.

Do not change any files in the project.
