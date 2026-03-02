/** @type {import('@docusaurus/plugin-content-docs').SidebarsConfig} */
const sidebars = {
  docsSidebar: [
    "intro",
    "getting-started",
    "remote-setup",
    {
      type: "category",
      label: "Tools Reference",
      items: ["tools/market", "tools/trade", "tools/account", "tools/position", "tools/asset"],
    },
  ],
};

module.exports = sidebars;
