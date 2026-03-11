import { useEffect, useState } from "react";

const previewModules = import.meta.glob("./previews/*.jsx", { eager: true });

const previews = Object.entries(previewModules)
  .map(([path, mod]) => {
    const name = path.split("/").pop().replace(/\.jsx$/, "");
    return {
      id: name,
      label: name.replace(/[_-]+/g, " "),
      Component: mod.default,
    };
  })
  .filter((entry) => typeof entry.Component === "function")
  .sort((a, b) => a.label.localeCompare(b.label));

function getInitialPreviewId() {
  const params = new URLSearchParams(window.location.search);
  const requested = params.get("view");
  if (requested && previews.some((entry) => entry.id === requested)) {
    return requested;
  }
  return previews[0]?.id ?? null;
}

function updateUrl(id) {
  const params = new URLSearchParams(window.location.search);
  if (id) {
    params.set("view", id);
  } else {
    params.delete("view");
  }
  const query = params.toString();
  const nextUrl = query ? `${window.location.pathname}?${query}` : window.location.pathname;
  window.history.replaceState({}, "", nextUrl);
}

export default function App() {
  const [activeId, setActiveId] = useState(getInitialPreviewId);
  const activePreview = previews.find((entry) => entry.id === activeId) ?? null;

  useEffect(() => {
    updateUrl(activeId);
  }, [activeId]);

  function handleChange(event) {
    setActiveId(event.target.value);
  }

  if (!previews.length) {
    return (
      <main style={styles.page}>
        <section style={styles.panel}>
          <h1 style={styles.title}>No Preview Components Found</h1>
          <p style={styles.copy}>
            Add JSX files to <code>src/previews</code> and export a default React component.
          </p>
        </section>
      </main>
    );
  }

  return (
    <main style={styles.page}>
      <section style={styles.toolbar}>
        <div>
          <h1 style={styles.title}>JSX Preview</h1>
          <p style={styles.copy}>
            Switch between components in <code>src/previews</code>.
          </p>
        </div>
        <label style={styles.label}>
          View
          <select value={activeId ?? ""} onChange={handleChange} style={styles.select}>
            {previews.map((entry) => (
              <option key={entry.id} value={entry.id}>
                {entry.label}
              </option>
            ))}
          </select>
        </label>
      </section>
      <section style={styles.canvas}>
        {activePreview ? <activePreview.Component /> : null}
      </section>
    </main>
  );
}

const styles = {
  page: {
    minHeight: "100vh",
    background: "#e2e8f0",
    padding: "20px",
    boxSizing: "border-box",
  },
  toolbar: {
    display: "flex",
    justifyContent: "space-between",
    alignItems: "end",
    gap: "16px",
    margin: "0 auto 16px",
    maxWidth: "1400px",
    background: "#f8fafc",
    border: "1px solid #cbd5e1",
    borderRadius: "16px",
    padding: "16px 20px",
    boxShadow: "0 8px 24px rgba(15, 23, 42, 0.08)",
  },
  canvas: {
    maxWidth: "1400px",
    margin: "0 auto",
    borderRadius: "20px",
    overflow: "hidden",
    boxShadow: "0 18px 40px rgba(15, 23, 42, 0.12)",
  },
  panel: {
    maxWidth: "800px",
    margin: "10vh auto",
    background: "#f8fafc",
    border: "1px solid #cbd5e1",
    borderRadius: "16px",
    padding: "24px",
    boxShadow: "0 8px 24px rgba(15, 23, 42, 0.08)",
  },
  title: {
    margin: 0,
    fontSize: "1.5rem",
    color: "#0f172a",
  },
  copy: {
    margin: "6px 0 0",
    color: "#475569",
  },
  label: {
    display: "grid",
    gap: "6px",
    color: "#334155",
    fontWeight: 600,
  },
  select: {
    minWidth: "260px",
    borderRadius: "10px",
    border: "1px solid #94a3b8",
    padding: "10px 12px",
    background: "#fff",
    color: "#0f172a",
    fontSize: "1rem",
  },
};
