import { View, div } from "gpui-kit";
import { checking, closeOverlay, layout, props, run, setShared, shared, window } from "herdr";

const SIDEBAR = { id: "sidebar" };
const MARGIN = { id: "sheet-left-margin" };
const DEFAULT_SIDEBAR_WIDTH = 268;
const expanded = width => typeof width === "number" && width >= 160;
const railWidth = () => window()?.platform === "macos" ? 76 : 44;
const sidebarWidthKey = (name = shared("layout")) => JSON.stringify(["sidebar.width", name]);

function findNode(node, id) {
  if (node?.id === id) return node;
  for (const child of node?.children ?? []) {
    const found = findNode(child, id);
    if (found) return found;
  }
  return null;
}

function toggleRail() {
  const root = layout();
  const sidebar = findNode(root, SIDEBAR.id);
  if (!sidebar) return;
  const width = sidebar.size?.px ?? DEFAULT_SIDEBAR_WIDTH;
  if (sidebar.hidden || !expanded(width)) {
    const remembered = shared(sidebarWidthKey());
    run("layout.resize", {
      ...SIDEBAR,
      px: expanded(width) ? width : expanded(remembered) ? remembered : DEFAULT_SIDEBAR_WIDTH,
    });
    if (sidebar.hidden) {
      run("layout.show", SIDEBAR);
      run("layout.hide", MARGIN);
    }
    return;
  }
  setShared(sidebarWidthKey(), width);
  run("layout.resize", { ...SIDEBAR, px: railWidth() });
}

export default class SidebarRail extends View {
  init() {
    if (checking()) return;
    toggleRail();
    const overlay = props()?.overlay;
    if (overlay) closeOverlay(overlay);
  }

  render() {
    return div();
  }
}
