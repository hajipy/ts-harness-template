import { describe, expect, it } from "vitest";

import { greet } from "./index.js";

describe("greet", () => {
  it("名前を含む挨拶メッセージを返す", () => {
    expect(greet("World")).toBe("Hello, World!");
  });

  it("任意の名前で動作する", () => {
    expect(greet("TypeScript")).toBe("Hello, TypeScript!");
  });
});
