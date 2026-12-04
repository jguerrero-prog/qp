// @vitest-environment jsdom
import { afterEach, describe, expect, it } from "vitest";
import { drawTheme } from "./embed";

afterEach(() => {
  delete document.documentElement.dataset.theme;
});

describe("drawTheme", () => {
  it("draws the host's dark and high-contrast themes, and light as none", () => {
    drawTheme("dark");
    expect(document.documentElement.dataset.theme).toBe("dark");
    drawTheme("high-contrast");
    expect(document.documentElement.dataset.theme).toBe("high-contrast");
    drawTheme("light");
    expect(document.documentElement.dataset.theme).toBeUndefined();
  });

  it("ignores anything that isn't one of the host's themes", () => {
    drawTheme("dark");
    drawTheme("purple");
    drawTheme(null);
    expect(document.documentElement.dataset.theme).toBe("dark");
  });
});
