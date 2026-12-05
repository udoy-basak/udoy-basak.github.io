// =====================================================================
//  RESEARCH  —  focus areas and current projects
//  Each block between { } is one research area.
//  image : a file in assets/img/research/ (SVG, PNG or JPG).
//  home  : true -> also show the area on the home page.
//  papers: related papers, listed under the topic on the Research page.
//          Write each paper's DOI, exactly as in data/publications.js.
//          For a paper without a DOI, write the start of its title.
//          Title, journal, year and the DOI/PDF buttons are filled in
//          automatically from data/publications.js (newest first).
// =====================================================================
window.RESEARCH = [
  {
    title: "Information Flow and Causal Interactions",
    image: "assets/img/research/flock.svg",
    home: true,
    summary: "Who influences whom, directly or indirectly, in a moving group?",
    text: "We use information theory, in particular transfer entropy and its extensions, to infer causal interactions from " +
          "the trajectories of individuals in animal groups and cell colonies. We identify leaders and followers, distinguish " +
          "direct from indirect influence, detect hidden mediators between pairs of individuals, and decompose information " +
          "flow into the distinct modes that underlie collective cohesion.",
    papers: [
      "10.1038/s41598-025-04436-z",
      "10.2142/biophysico.bppb-v21.s014",
      "10.1126/sciadv.abj1720",
      "10.2142/biophysico.bppb-v18.015"
    ]
  },
  {
    title: "Spatial and Temporal Scales of Interaction",
    image: "assets/img/research/interaction.svg",
    home: true,
    summary: "How far, and over what time, does an individual's influence reach?",
    text: "We develop methods to infer the interaction domain, the range within which individuals influence one another, " +
          "from finite and noisy trajectories, including groups whose members differ in their radius of influence. " +
          "We extend this to the time scale of influence, revealing where and when individuals respond to their neighbours.",
    papers: [
      "10.1007/978-3-032-26123-6_8",
      "10.1063/5.0135053",
      "10.1063/5.0034467",
      "10.1103/physreve.102.012404"
    ]
  },
  {
    title: "Collective Dynamics and Flow Fields",
    image: "assets/img/research/piv.svg",
    home: true,
    summary: "How can large-scale flow patterns reveal the dynamics of collective systems?",
    text: "When individual tracking becomes difficult due to cell overlap, high density or image noise, we use particle image velocimetry (PIV) " +
          "to quantify collective motion. Borrowing an Eulerian perspective from fluid dynamics, we characterize large-scale flow patterns, vortices " +
          "and spatiotemporal dynamics in cell colonies and animal groups, providing a complementary view of collective behaviour.",
    papers: [
      "10.1038/s41598-023-39635-z"
    ]
  },
  {
    title: "Nonlinear Waves and Solitons",
    image: "assets/img/research/soliton.svg",
    home: true,
    summary: "Solitary waves, optical solitons and bifurcations in nonlinear models.",
    text: "We derive and analyse travelling-wave and soliton solutions of nonlinear evolution equations arising in fluid dynamics, " +
          "optics and liquid crystals, including the Kadomtsev–Petviashvili, Calogero–Degasperis, Phi-4 and simplified modified " +
          "Camassa–Holm models. Using phase-plane and bifurcation analysis, we study how parameters such as friction and wind " +
          "change the shape and stability of these waves.",
    papers: [
      "10.1016/j.joes.2025.08.008",
      "10.1016/j.rinp.2024.107324",
      "10.1007/s11082-023-05641-8",
      "10.1016/j.padiff.2023.100588",
      "10.1016/j.padiff.2023.100561",
      "10.1080/25765299.2023.2216536"
    ]
  },
  {
    title: "Compartmental Models in Epidemiology",
    image: "assets/img/research/epidemic.svg",
    home: true,
    summary: "How do infections spread and interact in a population?",
    text: "We build and analyse compartmental models of infectious diseases, such as HIV/AIDS and HIV–HSV-2 co-infection, " +
          "to study how infections spread, their equilibrium states and stability, and the effect of interventions.",
    papers: [
      "Mathematical analysis of an HIV/AIDS epidemic model",
      "Mathematical study of HIV and HSV-2 co-infection"
    ]
  }
];
