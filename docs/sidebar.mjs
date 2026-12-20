import config from './config.mjs';

const apiReference = {
  label: 'API Reference',
  items: [
    { label: 'app', link: '/api/app' },
    { label: 'errors', link: '/api/errors' },
    { label: 'pipeline', link: '/api/pipeline' },
    {
      label: 'Adapters',
      items: [],
    },
  ],
};

const sidebar = [
  { label: 'go-cli-package', link: '/' },
  { label: 'Install', link: '/install' },
  { label: 'Commands', items: [
    { label: 'go-cli-package', link: '/commands/go-cli-package' },
    { label: 'build', link: '/commands/build' },
    { label: 'completion', link: '/commands/completion' },
    { label: 'init', link: '/commands/init' },
    { label: 'publish', link: '/commands/publish' },
    { label: 'release', link: '/commands/release' },
    { label: 'sync', link: '/commands/sync' },
    {
      label: 'tag',
      items: [
        { label: 'tag', link: '/commands/tag' },
        { label: 'tag create', link: '/commands/tag-create' },
        { label: 'tag delete', link: '/commands/tag-delete' },
        { label: 'tag list', link: '/commands/tag-list' },
      ],
    },
    { label: 'update', link: '/commands/update' },

  ] },
  { label: 'Configuration', link: '/configuration' },
];

const isProduction = process.env.NODE_ENV === 'production';
if (!isProduction) {
  sidebar.push(apiReference);
}

export default sidebar;
