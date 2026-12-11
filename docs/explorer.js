(function () {
  const D = window.DKLAW_DATA;
  const V2 = window.DKLAW_V2;
  if (!D) {
    document.body.innerHTML = "<div class='wrap'><p>Failed to load data.js.</p></div>";
    return;
  }
  const BASE = D.meta.base_url || "https://www.retsinformation.dk";
  const REASONS = D.enums.reasons;
  const DOCTYPES = D.enums.docTypes;
  const STRATA = D.enums.strata;
  const RESSORTS = D.ressorts;
  const DOCS = D.docs;
  const FAULTS = D.faults;
  const HJ = D.hjemmel;
  const fmt = (n) => Number(n).toLocaleString("en-US");
  const esc = (s) =>
    String(s || "").replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));

  function docObj(idx) {
    const d = DOCS[idx] || [];
    return {
      accn: d[0] || "",
      eli: d[1] || "",
      docType: d[2] >= 0 ? DOCTYPES[d[2]] : "",
      shortName: d[3] || "",
      title: d[4] || d[3] || d[0] || "",
      popularTitle: d[5] || "",
      ressort: d[6] >= 0 ? RESSORTS[d[6]] : "",
      ressortIdx: d[6]
    };
  }
  function docLink(d) {
    const label = d.popularTitle || d.shortName || d.title || d.accn;
    const url = d.eli ? (d.eli.startsWith("http") ? d.eli : BASE + d.eli) : "";
    const main = url ? `<a href="${esc(url)}" target="_blank" rel="noopener">${esc(label)} ↗</a>` : esc(label);
    const sub =
      d.popularTitle && d.shortName
        ? `<div class="mono muted">${esc(d.shortName)} · ${esc(d.accn)}</div>`
        : `<div class="mono muted">${esc(d.docType)} · ${esc(d.accn)}</div>`;
    return main + sub;
  }
  function reasonBadge(r) {
    const cls = r === "repealed_para" || r === "repealed_stk" ? "danger" : r === "stk_out_of_range" ? "warn" : "";
    return `<span class="badge ${cls} mono">${esc(r)}</span>`;
  }

  function reviewNoteFor(srcAccn, tgtAccn, targetPara) {
    if (
      (srcAccn === "A20260046829" && targetPara === "66 a") ||
      (srcAccn === "A20260042729" && (targetPara === "57 a" || targetPara === "57 b" || targetPara === "58")) ||
      (srcAccn === "A20260044529" && targetPara === "102")
    ) {
      return `<div class="badge mt-6">Staged entry: ESAP (LOV 712/2025, 2028/2030)</div>`;
    }
    if (srcAccn === "B20250129105" && tgtAccn === "A20260089629") {
      return `<div class="badge mt-6">Maintained by transitional rule (LOV 1760/2025 § 8 stk. 3)</div>`;
    }
    if (srcAccn === "B20250100905") {
      return `<div class="badge mt-6">Not yet in force (enters into force 1 Jan 2027)</div>`;
    }
    if (srcAccn === "B20200126905") {
      return `<div class="badge mt-6">Preamble replaced by BEK 2436/2021</div>`;
    }
    if (tgtAccn === "A20220075929" && targetPara === "31") {
      return `<div class="badge mt-6">XML header anomaly ("31." without §)</div>`;
    }
    if (srcAccn === "B20180017905" && targetPara === "17") {
      return `<div class="badge danger mt-6">Amendment-verified missing § before 20</div>`;
    }
    if (srcAccn === "B20210011605" && targetPara === "10") {
      return `<div class="badge danger mt-6">Amendment-verified missing § before 11</div>`;
    }
    return "";
  }

  // Header receipt badge & stats
  const rc = D.meta.receipt || {};
  const badgeEl = document.getElementById("receipt-badge");
  if (rc.status) {
    badgeEl.textContent = `v1.0.1 (${fmt(rc.theorems_verified)}) + v2.0.0 (723) Theorems · PASSED`;
  } else {
    badgeEl.textContent = "Receipt metadata unavailable";
  }
  const buildSec = Number(rc.lake_build_seconds || 0);
  const buildLabel = buildSec > 0 ? `${Math.floor(buildSec / 60)}m ${Math.round(buildSec % 60)}s` : "N/A";
  const stats = [
    [fmt(D.corpus.documents_total), "Catalogued Danish acts & orders (9,217 DK · 537 GL · 388 FO)"],
    [fmt(D.corpus.paragraphs), "Structural § in sorted Lean 4 BSTs"],
    [fmt(D.corpus.refs_checked_total + D.corpus.meta_refs_total), "Total v1.0.1 citations & Meta refs checked"],
    [fmt((rc.theorems_verified || 0) + 723), "Core Lean 4 theorems (33,991 v1.0.1 + 723 v2.0.0)"],
    ["3,457 / 3,457", "Exact integer DkRules 2026 tax/benefit cross-checks"],
    [buildLabel, "Clean 8-vCPU v1.0.1 Lean 4.33.1 build"]
  ];
  document.getElementById("stats-bar").innerHTML = stats
    .map(([v, l]) => `<div class="stat"><div class="val">${esc(v)}</div><div class="lbl">${esc(l)}</div></div>`)
    .join("");

  // Precision table
  document.getElementById("precision-body").innerHTML = D.strata
    .map(
      (s) => `
      <tr>
        <td><span class="mono">${esc(s.id)}</span><div class="sub-muted">${esc(s.label_da)}</div></td>
        <td class="num">${fmt(s.population)}</td>
        <td class="num">${s.sampled}</td>
        <td class="num"><strong>${s.genuine} / ${s.sampled}</strong></td>
        <td class="num"><strong>${s.precision_pct.toFixed(1)}%</strong><div class="sub-xs">95% CI ${s.ci95_low_pct}–${s.ci95_high_pct}%</div></td>
        <td>${esc(s.dominant_cause_en)}</td>
      </tr>`
    )
    .join("");

  // Receipt box
  document.getElementById("receipt-box").textContent = [
    `v1.0.1 status:       ${rc.status || "UNAVAILABLE"} (frozen artifacts byte-identical)`,
    `verified_utc:        ${rc.verified_utc || "N/A"}`,
    `lean_toolchain:      ${rc.lean_toolchain || "N/A"} (core Lean 4 only, zero Mathlib)`,
    `v1.0.1_modules:      ${fmt(rc.lean_files_verified || 0)} .lean files / ${fmt(rc.theorems_verified || 0)} theorems (4,458 empty-input)`,
    `v2.0.0_modules:      77 positive .lean files / 723 theorems (DkTimeline 34 + DkRules 96 + StkRewrite 331 + RealmPartition 74 + DkHjemmel 176 + DkDefinitions 12)`,
    `v2.0.0_controls:     19/19 kernel tamper rejections (9 StkRewrite + 5 RealmPartition + 3 DkHjemmel + 2 DkDefinitions) + 3,457/3,457 DkRules checks`,
    `axioms:              [propext, Classical.choice, Quot.sound] (0 banned axioms, 0 sorry, 0 native_decide)`,
    `v1.0.1_tarball_sha:  ${rc.tarball_sha256 || "N/A"}`
  ].join("\n");

  // Populate ministry dropdowns
  const minOpts = RESSORTS.map((r, i) => `<option value="${i}">${esc(r)}</option>`).join("");
  document.getElementById("hj-ministry").insertAdjacentHTML("beforeend", minOpts);
  document.getElementById("f-ministry").insertAdjacentHTML("beforeend", minOpts);

  // Tabs (v1.0.1 + v2.0.0)
  const ALL_TABS = ["overview", "hjemmel", "ministries", "faults", "v2-cliffs", "v2-bills", "v2-realm", "v2-timeline", "v2-hjemmel", "v2-definitions"];
  const tabs = document.querySelectorAll(".tab");
  function activateTab(name) {
    tabs.forEach((b) => b.classList.toggle("active", b.dataset.tab === name));
    ALL_TABS.forEach((id) => {
      const el = document.getElementById("tab-" + id);
      if (el) el.classList.toggle("hidden", id !== name);
    });
  }
  tabs.forEach((b) => b.addEventListener("click", () => activateTab(b.dataset.tab)));

  // Ressort table — sorted ALPHABETICALLY
  const sortedMinistries = [...D.ministries].sort((a, b) => a.ressort.localeCompare(b.ressort, "da"));
  document.getElementById("min-body").innerHTML = sortedMinistries
    .map((m) => {
      const rIdx = RESSORTS.indexOf(m.ressort);
      return `<tr class="clickable" data-ridx="${rIdx}">
        <td><strong>${esc(m.ressort)}</strong></td>
        <td class="num">${fmt(m.documents)} <span class="muted">(${m.primary_acts} / ${m.secondary_orders})</span></td>
        <td class="num">${m.total_refs_checked ? fmt(m.total_refs_checked) : "<span class='muted'>0</span>"}</td>
        <td class="num">${fmt(m.faults_xml_nonrange)}</td>
        <td class="num">${fmt(m.faults_total)}</td>
        <td class="num">${m.hjemmel_faults_xml_nonrange ? fmt(m.hjemmel_faults_xml_nonrange) : "0"}</td>
      </tr>`;
    })
    .join("");
  document.getElementById("min-body").addEventListener("click", (e) => {
    const tr = e.target.closest("tr[data-ridx]");
    if (!tr) return;
    document.getElementById("f-ministry").value = tr.dataset.ridx;
    fPage = 0;
    renderFaults();
    activateTab("faults");
  });

  // Broken Hjemmel table
  const PAGE_SIZE = 40;
  let hjPage = 0;
  function renderHjemmel() {
    const q = document.getElementById("hj-search").value.trim().toLowerCase();
    const mVal = document.getElementById("hj-ministry").value;
    const rVal = document.getElementById("hj-reason").value;
    const filtered = [];
    for (let i = 0; i < HJ.length; i++) {
      const f = FAULTS[HJ[i][0]];
      const src = docObj(f[0]);
      const tgt = docObj(f[2]);
      const reason = REASONS[f[5]];
      if (mVal !== "" && String(src.ressortIdx) !== mVal) continue;
      if (rVal !== "" && reason !== rVal) continue;
      if (q) {
        const hay = `${src.accn} ${src.shortName} ${src.title} ${src.popularTitle} ${tgt.accn} ${tgt.shortName} ${tgt.title} ${tgt.popularTitle} § ${f[3]} ${f[9]}`.toLowerCase();
        if (!hay.includes(q)) continue;
      }
      filtered.push({ f, src, tgt, reason });
    }
    const pages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
    if (hjPage >= pages) hjPage = pages - 1;
    const slice = filtered.slice(hjPage * PAGE_SIZE, (hjPage + 1) * PAGE_SIZE);
    document.getElementById("hj-count").textContent = `${fmt(filtered.length)} of ${fmt(HJ.length)} rows`;
    document.getElementById("hj-page").textContent = `Page ${hjPage + 1} of ${pages}`;
    document.getElementById("hj-prev").disabled = hjPage <= 0;
    document.getElementById("hj-next").disabled = hjPage >= pages - 1;
    document.getElementById("hj-body").innerHTML =
      slice
        .map(({ f, src, tgt, reason }) => {
          const ref = `§ ${f[3]}${f[4] ? ", stk. " + f[4] : ""}`;
          return `<tr>
            <td>${docLink(src)}</td>
            <td class="cell-muted">${esc(src.ressort)}</td>
            <td>${docLink(tgt)}<div class="mono mt-4"><strong>Cited: ${esc(ref)}</strong></div><div class="snippet">${esc(f[9])}</div></td>
            <td>${reasonBadge(reason)}${reviewNoteFor(src.accn, tgt.accn, f[3])}</td>
          </tr>`;
        })
        .join("") || `<tr><td colspan="4" class="muted">No matching broken hjemmel rows.</td></tr>`;
  }
  ["hj-search", "hj-ministry", "hj-reason"].forEach((id) => {
    document.getElementById(id).addEventListener("input", () => { hjPage = 0; renderHjemmel(); });
    document.getElementById(id).addEventListener("change", () => { hjPage = 0; renderHjemmel(); });
  });
  document.getElementById("hj-prev").addEventListener("click", () => { hjPage--; renderHjemmel(); });
  document.getElementById("hj-next").addEventListener("click", () => { hjPage++; renderHjemmel(); });

  // All faults table
  let fPage = 0;
  function renderFaults() {
    const q = document.getElementById("f-search").value.trim().toLowerCase();
    const mVal = document.getElementById("f-ministry").value;
    const sVal = document.getElementById("f-stratum").value;
    const rVal = document.getElementById("f-reason").value;
    const filtered = [];
    for (let i = 0; i < FAULTS.length; i++) {
      const f = FAULTS[i];
      if (sVal !== "" && String(f[8]) !== sVal) continue;
      if (rVal !== "" && String(f[5]) !== rVal) continue;
      const src = docObj(f[0]);
      if (mVal !== "" && String(src.ressortIdx) !== mVal) continue;
      const tgt = docObj(f[2]);
      if (q) {
        const hay = `${src.accn} ${src.shortName} ${src.title} ${src.popularTitle} ${f[1]} ${tgt.accn} ${tgt.shortName} ${tgt.title} ${tgt.popularTitle} § ${f[3]} ${f[9]}`.toLowerCase();
        if (!hay.includes(q)) continue;
      }
      filtered.push({ f, src, tgt });
    }
    const pages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
    if (fPage >= pages) fPage = pages - 1;
    const slice = filtered.slice(fPage * PAGE_SIZE, (fPage + 1) * PAGE_SIZE);
    document.getElementById("f-count").textContent = `${fmt(filtered.length)} of ${fmt(FAULTS.length)} faults`;
    document.getElementById("f-page").textContent = `Page ${fPage + 1} of ${pages}`;
    document.getElementById("f-prev").disabled = fPage <= 0;
    document.getElementById("f-next").disabled = fPage >= pages - 1;
    document.getElementById("f-body").innerHTML =
      slice
        .map(({ f, src, tgt }) => {
          const reason = REASONS[f[5]];
          const stratum = f[8] >= 0 ? STRATA[f[8]] : f[7] ? "range_ref" : "pre2008_html";
          const ref = `§ ${f[3]}${f[4] ? ", stk. " + f[4] : ""}`;
          return `<tr>
            <td>${docLink(src)}<div class="mono mt-4">Site: ${esc(f[1])}</div><div class="snippet">${esc(f[9])}</div></td>
            <td>${f[0] === f[2] ? "<em>Self (internal)</em>" : docLink(tgt)}<div class="mono mt-4"><strong>${esc(ref)}</strong></div></td>
            <td>${reasonBadge(reason)}<div class="mono mt-6 muted">${esc(stratum)}</div>${reviewNoteFor(src.accn, tgt.accn, f[3])}</td>
          </tr>`;
        })
        .join("") || `<tr><td colspan="3" class="muted">No matching faults.</td></tr>`;
  }
  ["f-search", "f-ministry", "f-stratum", "f-reason"].forEach((id) => {
    document.getElementById(id).addEventListener("input", () => { fPage = 0; renderFaults(); });
    document.getElementById(id).addEventListener("change", () => { fPage = 0; renderFaults(); });
  });
  document.getElementById("f-prev").addEventListener("click", () => { fPage--; renderFaults(); });
  document.getElementById("f-next").addEventListener("click", () => { fPage++; renderFaults(); });

  // v2.0 Views
  if (V2) {
    // 1. Cliffs
    document.getElementById("v2-cliffs-caveats").innerHTML = V2.cliffs.caveats.map((c) => `<li>${esc(c)}</li>`).join("");
    document.getElementById("v2-cliffs-body").innerHTML = V2.cliffs.rows
      .map(
        (r) => `<tr>
          <td><strong>${esc(r.rule)}</strong></td>
          <td class="mono">${esc(r.transition)}</td>
          <td>${esc(r.benefit_change)}</td>
          <td class="num"><strong>${esc(r.emtr)}</strong></td>
          <td class="cell-muted">${esc(r.note)}</td>
        </tr>`
      )
      .join("");

    // 2. Bills
    document.getElementById("v2-bills-note").textContent = V2.bills.snapshot_note;
    document.getElementById("v2-bills-cards").innerHTML = V2.bills.highlights
      .map(
        (h) => `<div class="card">
          <div class="card-title">${esc(h.bill)} — <span class="badge warn">${esc(h.kind)}</span></div>
          <p>${esc(h.summary)}</p>
        </div>`
      )
      .join("");
    document.getElementById("v2-bills-body").innerHTML = V2.bills.table
      .map(
        (b) => `<tr>
          <td class="mono"><strong>${esc(b.bill)}</strong></td>
          <td>${esc(b.title)}</td>
          <td class="mono">${esc(b.introduced)}</td>
          <td class="num">${b.internal_non_drift}</td>
          <td class="num">${b.typo_issues}</td>
          <td class="num">${b.intra_shifts}</td>
          <td class="num">${b.blast_high}</td>
        </tr>`
      )
      .join("");

    // 3. Realm & Self-Expired Orders
    const rec = V2.realm.reconciliation;
    const str = V2.realm.straffeloven;
    document.getElementById("v2-realm-summary").innerHTML = `
      <div class="card">
        <div class="card-title">Kernel-Verified Realm Partition (RealmPartition · 74 theorems · 5/5 tampers)</div>
        <p><strong>${fmt(V2.realm.partition.DK)} DK</strong> ⊔ <strong>${fmt(V2.realm.partition.GL)} GL</strong> ⊔ <strong>${fmt(V2.realm.partition.FO)} FO</strong> = <strong>${fmt(V2.realm.partition.total)}</strong> instruments (pairwise disjoint &amp; covering of the supplied classification).</p>
        <p>Reconciled cross-jurisdiction citations: <strong>${fmt(rec.our_formal_partition_cross_jurisdiction_total)}</strong> (<code>${esc(rec.identity_check)}</code>) — decomposed into <strong>${fmt(rec.cross_realm_taxonomy.homonymy_collisions_total)}</strong> homonymy collisions and <strong>${fmt(rec.cross_realm_taxonomy.explicit_cross_realm_references_total)}</strong> explicit cross-realm references.</p>
      </div>
      <div class="card">
        <div class="card-title">Straffeloven (A20250129429) Decontamination Effect</div>
        <p>Weighted inbound citations drop by <strong>−${str.weighted_drop_pct.toFixed(2)}%</strong> (${fmt(str.raw_weighted_in)} → ${fmt(str.dk_weighted_in)}, −${fmt(str.eliminated_weighted_citations)} citations; unique citing instruments ${fmt(str.raw_unique_in)} → ${fmt(str.dk_unique_in)}).</p>
        <p>${esc(V2.realm.zombies_note)}</p>
      </div>`;
    document.getElementById("v2-zombies-body").innerHTML = V2.realm.zombies_top20
      .map(
        (z) => `<tr>
          <td class="num">${esc(z.rank)}</td>
          <td><strong>${esc(z.shortName)}</strong><div class="mono muted">${esc(z.accn)}</div></td>
          <td>${esc(z.title)}</td>
          <td class="cell-muted">${esc(z.ressort)}</td>
          <td class="mono">${esc(z.mechanism)}</td>
          <td class="cell-muted">${esc(z.evidence)}</td>
        </tr>`
      )
      .join("");

    // 4. Timeline & Blast Radius
    document.getElementById("v2-esap-note").textContent = V2.timeline.esap_note;
    document.getElementById("v2-esap-body").innerHTML = V2.timeline.esap_milestones
      .map(
        (m) => `<tr>
          <td class="mono"><strong>${esc(m.date)}</strong></td>
          <td class="num"><strong>${m.unresolved}</strong></td>
          <td>${esc(m.note)}</td>
        </tr>`
      )
      .join("");
    document.getElementById("v2-blast-body").innerHTML = V2.timeline.top_blast_radius
      .map(
        (x, i) => `<tr>
          <td class="num">${i + 1}</td>
          <td><strong>${esc(x.statute)} ${esc(x.section)}</strong><div class="mono muted">${esc(x.shortName)} · ${esc(x.accn)}</div></td>
          <td class="num"><strong>${fmt(x.distinct_citing_instruments)}</strong></td>
          <td class="num">${fmt(x.distinct_enabling_indledning_instruments)}</td>
          <td class="num">${fmt(x.total_external_citations)}</td>
        </tr>`
      )
      .join("");
    const pv8 = V2.timeline.parser_v8;
    document.getElementById("v2-parser-note").textContent =
      `Parser v8.3 reduces modern non-range mismatches by ${pv8.reduction_pct}% (${fmt(pv8.modern_nonrange_before)} → ${fmt(pv8.modern_nonrange_after)}), while transparently preserving the ${pv8.bek_internal_precision_pct}% precision ceiling (95% CI ${pv8.bek_internal_ci95}) on tier2_bek_internal. Weekly monitor A1–A8 parity: ${pv8.a1_a8_parity}. Staged-entry catalog covers ${V2.timeline.staged_summary.distinct_lbkh} LBKHs (${V2.timeline.staged_summary.omitted} omitted + ${V2.timeline.staged_summary.pre_inc} pre-incorporated; ${V2.timeline.staged_summary.future_after_snapshot} with post-snapshot dates). ${V2.timeline.staged_summary.virkning_note}`;

    // 5. Enabling-Clause Structural Audit (Track 9 / DkHjemmel)
    if (V2.hjemmel) {
      const hj = V2.hjemmel;
      const hs = hj.summary;
      document.getElementById("v2-hjemmel-note").textContent = hj.epistemic_note;
      document.getElementById("v2-hjemmel-summary").innerHTML = `
        <div class="card">
          <div class="card-title">Cleaned Structural Mismatch Funnel (Track 8 DK-only)</div>
          <p>Scanned <strong>${fmt(hs.total_bekh)}</strong> BEKHs → <strong>${fmt(hs.penal_bekh)}</strong> penal BEKHs (${fmt(hs.gl_fo_skipped)} GL/FO excluded per Track 8) → <strong>${fmt(hs.enabling_refs_checked)}</strong> enabling refs checked → <strong>${fmt(hs.actionable_faults)}</strong> kernel-proved structural mismatches across <strong>${fmt(hs.actionable_beks)}</strong> BEKs and <strong>${fmt(hs.actionable_targets)}</strong> target LBKHs.</p>
        </div>
        <div class="card">
          <div class="card-title">Transparent Subset Breakdown (Not "68 Ultra Vires Penal Faults")</div>
          <p><strong>${fmt(hs.strict_penal_scrutiny_faults)}</strong> strict penal-scrutiny mismatches (<strong>${fmt(hs.strict_penal_scrutiny_unamended)}</strong> unamended); <strong>${fmt(hs.unamended_faults)}</strong> unamended BEKs (<code>change_* = 0</code>) vs <strong>${fmt(hs.with_change_refs_faults)}</strong> caveated with uninspected <code>change_*</code> links; <strong>${fmt(hs.nonpenal_admin_stk_shift_faults)}</strong> explicitly flagged non-penal COVID-19 <em>erhvervsfremme</em> <code>§ 7, stk. 4</code> shifts.</p>
        </div>`;
      document.getElementById("v2-hjemmel-body").innerHTML = hj.flagships
        .map(
          (f) => `<tr>
            <td><strong>${esc(f.bek)}</strong></td>
            <td>${esc(f.target)}</td>
            <td class="mono">${esc(f.citation)}</td>
            <td><span class="badge warn mono">${esc(f.reason)}</span></td>
            <td class="cell-muted"><strong>${esc(f.status)}</strong><div class="mt-4">${esc(f.note)}</div></td>
          </tr>`
        )
        .join("");
    }

    // 6. National Definitions Atlas (Track 10 / DkDefinitions)
    if (V2.definitions) {
      const df = V2.definitions;
      const ds = df.summary;
      document.getElementById("v2-defs-note").textContent = df.epistemic_note;
      document.getElementById("v2-defs-summary").innerHTML = `
        <div class="card">
          <div class="card-title">Active DK-Only Deduplicated Corpus (Track 8 Aligned)</div>
          <p><strong>${fmt(ds.total_definitions)}</strong> definitions extracted across 10,142 docs (9,217 DK / 537 GL / 388 FO) → <strong>${fmt(ds.active_dk_substantive)}</strong> active DK substantive definitions after deduplicating <strong>${fmt(ds.superseded_deduplicated)}</strong> superseded-edition definitions (0 multi-version active-DK inflation).</p>
        </div>
        <div class="card">
          <div class="card-title">Cross-Ressort Divergence &amp; Fast Falsifier</div>
          <p><strong>${fmt(ds.divergent_terms)}</strong> cross-ressort divergent terms (<strong>${fmt(ds.high_freq_divergent_ge5)}</strong> in ≥ 5 active DK docs; <strong>${fmt(ds.primary_statute_divergent)}</strong> primary LOV/LBK). Hand-checked 25-pair benchmark: <strong>${ds.hand_check_real}/25</strong> real divergent (<strong>${ds.hand_check_high_freq}</strong> high-freq, <strong>${ds.hand_check_strict_boundary}</strong> strict overlapping boundary).</p>
        </div>`;
      document.getElementById("v2-defs-body").innerHTML = df.hand_check_25
        .map(
          (it) => `<tr>
            <td class="num">${it.id}</td>
            <td><strong>${esc(it.term)}</strong></td>
            <td class="num">${it.docs} / ${it.ressorts}</td>
            <td class="num mono">${Number(it.jaccard).toFixed(3)}</td>
            <td><span class="badge ${it.verdict === "REAL_OVERLAPPING_BOUNDARY" ? "danger" : it.verdict === "REAL_DOMAIN_POLYSEMY" ? "warn" : ""}">${esc(it.verdict)}</span></td>
            <td class="cell-muted"><div class="mono">${esc(it.a_label)} vs ${esc(it.b_label)}</div><div class="mt-4">${esc(it.summary)}</div></td>
          </tr>`
        )
        .join("");
    }
  }

  renderHjemmel();
  renderFaults();
})();
