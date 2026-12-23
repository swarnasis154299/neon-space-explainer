# Contributing to neon-space-explainer

Thanks for helping. This is a Claude skill plus a Remotion starter project. I read every issue and pull request myself.

**Not sure where to start?** Open an issue and tell me what you want to change. For anything bigger than a small fix, please do that before you write code, so your time isn't wasted.

## Set it up

You need Node.js 22.18 or newer, and Python 3 with Pillow (`pip install pillow`) for contact sheets. Put your fork in an empty test project, the way a user would:

```bash
mkdir neon-test && cd neon-test
git clone https://github.com/YOUR_NAME/neon-space-explainer .claude/skills/neon-space-explainer
bash .claude/skills/neon-space-explainer/template/new_project.sh my-reel
cd my-reel
npm install
```

On Windows, run the script in Git Bash.

## Test a change

From `my-reel`:

```bash
npx tsc -p .                # types
npm run score               # writes public/score.wav
npx remotion studio         # watch it
node scripts/stills.mjs check 30,170,250 0.25   # stills plus a contact sheet in contact-sheets/
```

If you change `template/`, scaffold a new project and test that one, because the script copies the files. For a visual change, add before and after stills to the pull request.

## Artwork and sound

Everything in this repo has to be original. Please don't add stock assets, another channel's characters or anything you can't release under the MIT license.

## Send a pull request

1. Fork this repo and make a branch: `git checkout -b short-name-of-the-change`.
2. Keep it to one change. Two fixes are easier to review as two pull requests.
3. Run the checks above and say in the pull request what you ran and what you saw.
4. Update the README if a command, setting or default changes.

If you used an AI tool, that's fine. Please read and test the result yourself first, because I'll ask you about it.

By contributing, you agree that your work is released under this project's [MIT license](LICENSE).
