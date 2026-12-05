// =====================================================================
//  RESEARCH  —  focus areas and current projects
//  Each block between { } is one research area.
//  image : a file in assets/img/research/ (SVG, PNG or JPG).
//  credit: optional small line under the figure, e.g. its source and licence.
//  home  : true -> also show the area on the home page.
//  papers: related papers, listed under the topic on the Research page.
//          Write each paper's DOI, exactly as in data/publications.js.
//          For a paper without a DOI, write the start of its title.
//          Title, journal, year and the DOI/PDF buttons are filled in
//          automatically from data/publications.js (newest first).
// =====================================================================
window.RESEARCH = [
  {
    title: "Inferring Causal Interactions in Collective Behaviour",
    image: "assets/img/research/interaction.svg",
    home: true,
    summary: "Who influences whom, how quickly, and over what distance?",
    text: "From images and videos of moving animals and cells, we track individuals and extract their positions over time. " +
          "Combining these trajectories with information theory, in particular transfer entropy, we infer the direction of " +
          "causal influence between individuals and identify leaders and followers. Building on this, we developed a scheme " +
          "to infer the interaction delay, how long one individual takes to respond to another, and the interaction distance, " +
          "the maximum distance over which two agents interact. We also distinguish direct from indirect influence, detect " +
          "hidden mediators between pairs of individuals, and decompose information flow into the distinct modes that " +
          "underlie collective cohesion.",
    papers: [
      "10.1007/978-3-032-26123-6_8",
      "10.1038/s41598-025-04436-z",
      "10.2142/biophysico.bppb-v21.s014",
      "10.1063/5.0135053",
      "10.1126/sciadv.abj1720",
      "10.1063/5.0034467",
      "10.2142/biophysico.bppb-v18.015",
      "10.1103/physreve.102.012404"
    ]
  },
  {
    title: "Collective Dynamics and Flow Fields",
    image: "assets/img/research/piv_cells.png",
    credit: "Figure from Basak et al., Scientific Reports (2023), CC BY 4.0.",
    home: true,
    summary: "How can large-scale flow patterns reveal the dynamics of collective systems?",
    text: "When individual tracking becomes difficult due to cell overlap, high density or image noise, we use particle image velocimetry (PIV) " +
          "to quantify collective motion. Borrowing an Eulerian perspective from fluid dynamics, we characterize large-scale flow patterns, vortices " +
          "and spatiotemporal dynamics in cell colonies and animal groups, providing a complementary view of collective behaviour.",
    papers: [
      "10.1038/s41598-026-61774-2",
      "10.1038/s41598-023-39635-z"
    ]
  },
  {
    title: "Nonlinear Waves and Solitons",
    image: "assets/img/research/waves_phase_plane.jpg",
    credit: "Figure from Islam et al., Journal of Ocean Engineering and Science (2025), CC BY-NC-ND 4.0.",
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
