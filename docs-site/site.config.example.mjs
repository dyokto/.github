// Everything project-specific about the docs site. The rest of website/ is the
// shared template from dyokto/.github docs-site/ and is replaced by init.sh.
export default {
  owner: 'dyokto',
  // The repository name. The site is served at https://dyokto.github.io/<name>/.
  name: 'example',
  // Where the site is served, when not /<name>. Leave unset.
  base: undefined,
  license: 'Apache-2.0',
  // A stylesheet loaded after the shared theme, for project colours and fonts:
  // any --sl-color-* or --dy-* variable in src/styles/theme.css can be set here.
  // Keep it under website/src/custom/, which init.sh does not replace.
  css: undefined,
  // <meta name="description">, llms.txt summary and og.png. One sentence.
  description: 'What the project does, in one sentence.',
  // The homepage headline, one entry per line. Say what it does, not how good it is.
  tagline: ['First line.', 'Second line.'],
  // The paragraph under the headline. Defaults to `description`.
  pitch: undefined,
  // Short facts shown as chips under the pitch: language, artifact, license.
  facts: ['Go', 'one static binary', 'Apache-2.0'],
  // A note above the hero, or null.
  status: { label: 'Pre-alpha (v0.1.0).', text: 'Flags and output may change.' },
  // The second hero button.
  primaryDoc: { slug: 'usage', label: 'Usage' },
  // false leaves the quick start off the homepage, for a project with a landing
  // page elsewhere. The first hero button then opens the quick start page.
  homeQuickstart: undefined,
  // A line shown with the hero image, such as 'Says who?'. Style .art .says in `css`.
  says: undefined,
  // One sentence for the "Signed releases" block on the homepage.
  verify: undefined,
  // The "Fails closed" block on the homepage: a sentence that replaces the
  // default, or false to leave it out (for example a read-only inspector).
  failClosed: undefined,
  // Repository Markdown -> site pages, in sidebar order. `group` puts a page in
  // a sidebar group; `title` overrides the file's `# Heading`; `optional` skips a
  // missing file instead of failing the build. A page with slug "quickstart" is
  // required: the homepage renders it.
  pages: [
    { src: 'docs/quickstart.md', slug: 'quickstart' },
    { src: 'README.md', slug: 'overview', title: 'Overview' },
    { src: 'docs/usage.md', slug: 'usage', group: 'Guides' },
    { src: 'SPEC-MAP.md', slug: 'spec-map', group: 'Reference', optional: true },
    { src: 'CHANGELOG.md', slug: 'changelog', group: 'Project', optional: true },
    { src: 'SECURITY.md', slug: 'security', group: 'Project' },
    { src: 'CONTRIBUTING.md', slug: 'contributing', group: 'Project' },
  ],
  // Sidebar groups that start collapsed.
  collapsed: [],
  // scripts/quickstart-test.mjs: which files to run, what to put on PATH, a
  // command that builds the binary first, and [RegExp, replacement] pairs
  // applied to both expected and actual output (versions, dates, paths).
  quickstart: {
    files: ['docs/quickstart.md'],
    setup: 'go build -o bin/ .',
    path: ['bin'],
    replace: [[/v\d+\.\d+\.\d+(-[\w.]+)?/g, 'vX.Y.Z']],
  },
};
