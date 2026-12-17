
// Appended to Weylus' lib.js by weylus-up.
// Safari never sees an Apple Pencil double-tap, so a floating button toggles the
// pen into eraser mode instead: pen events then carry the eraser button (32),
// which Weylus turns into BTN_TOOL_RUBBER and apps see as the stylus' eraser end.
(() => {
    let erasing = false;
    const Base = PEvent;
    PEvent = class extends Base {
        constructor(eventType, event, target) {
            super(eventType, event, target);
            if (erasing && this.pointer_type === "pen") {
                this.button = 32;
                this.buttons |= 32;
            }
        }
    };

    window.addEventListener("DOMContentLoaded", () => {
        const btn = document.createElement("div");
        Object.assign(btn.style, {
            position: "fixed", left: "16px", bottom: "16px", zIndex: "100",
            width: "64px", height: "64px", borderRadius: "50%",
            display: "flex", alignItems: "center", justifyContent: "center",
            font: "600 14px sans-serif", color: "#fff",
            userSelect: "none", webkitUserSelect: "none", touchAction: "none",
            boxShadow: "0 2px 8px rgba(0,0,0,.35)",
        });
        const render = () => {
            btn.textContent = erasing ? "橡皮擦" : "筆";
            btn.style.background = erasing ? "rgba(214,69,65,.85)" : "rgba(40,40,40,.55)";
        };
        btn.addEventListener("pointerdown", (e) => {
            e.preventDefault();
            e.stopPropagation();
            erasing = !erasing;
            render();
        });
        render();
        document.body.appendChild(btn);
    });
})();
