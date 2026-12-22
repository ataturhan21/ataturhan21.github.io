# What is proven

Each claim about this website, with its proof. The tests are in [`src`](https://github.com/ataturhan21/ataturhan21.github.io/tree/main/src), and [GitHub Actions](https://github.com/ataturhan21/ataturhan21.github.io/actions/workflows/portfolio-checks.yml) runs them on each change. "Start check" is `./start.sh --check`.

| Claim | Proof | State |
| --- | --- | --- |
| The site is live | `curl -sI https://ataturhan21.github.io/` answers HTTP 200 | proven |
| A fresh clone builds and serves the site with 1 command | Start check: the page and its 7 files answer; the `start` job in GitHub Actions repeats it | proven |
| The page can be read without JavaScript | `prerender.test.jsx`: `shows who this is, the projects and how to get in touch without JavaScript` | proven |
| The old address leads to the new one | `address.test.js`: `redirects the old project-site address to the root portfolio` | proven |
| It works with Node.js 22 and 24 | The `react` job in GitHub Actions runs lint, tests and build on both | proven |
| Every locked package supports the named Node.js versions | `dependencies.test.js`: `declares only Node versions that every locked package supports` | proven |
| Changes go live only after lint and tests pass | `workflows.test.js`: `deploys only after lint and tests pass in the same job` | proven |
| Fonts are served from the site itself, with their license | `brand.test.jsx`: `self-hosts the brand fonts and ships their license` | proven |
| The Copy button copies the email address | `contact.test.jsx`: `copies the email address, confirms it, then offers to copy again` | proven |

## Not proven yet

| Claim | What is missing | State |
| --- | --- | --- |
| Roles, education and skills on the page | They are the owner's own statements; no test can check them | not proven |
| The projects do what their cards say | Each project keeps its own proof page; this repository does not test them | not proven |
| The site looks right in every browser | The tests read the page and its styles; they do not open real browsers | not proven |
