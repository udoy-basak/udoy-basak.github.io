// =====================================================================
//  SITE SETTINGS  —  lab name, mission, contact, openings
//  Edit the text between the quotes. Keep the commas and brackets.
//  Text marked "EDIT" is a placeholder that you should replace.
// =====================================================================
window.SITE = {
  // The lab's main name, shown large at the top of every page
  labName: "Collective & Nonlinear Dynamics Lab",

  // Second, short name shown under the main name
  labShortName: "Basak Lab",

  // Private visitor statistics (only you can see them), via GoatCounter.
  // Put your GoatCounter account code here, e.g. "basaklab" for basaklab.goatcounter.com.
  // Leave "" to switch counting off.
  goatcounter: "basaklab",

  // Logo shown in the header and on the home page ("" to hide).
  // To change it, replace assets/img/logo.svg (the MATLAB version is in logo_matlab/).
  logo: "assets/img/logo.svg",

  // Short form of the department, used in the page header
  institutionShort: "Department of Mathematics, Pabna University of Science and Technology",

  // One short line under the lab name
  tagline: "Collective Behaviour · Mathematical Biology · Complex Systems · Information Theory · Nonlinear Dynamics",

  institution: "Department of Mathematics, Pabna University of Science and Technology",

  // Short mission shown on the home page (keep it to two sentences)
  mission:
    "We study how simple interactions between individuals create collective behaviour, in animal groups, " +
    "cells and nonlinear waves. We combine data, information theory and mathematical models.",

  // Three highlight cards under the moving picture on the home page
  highlights: [
    { label: "Award", title: "Best Paper Award, ANTS 2026",
      text: "15th International Conference on Swarm Intelligence, Darmstadt", link: "news.html" },
    { label: "Publication", title: "Science Advances (2022)",
      text: "Modes of information flow in collective cohesion", link: "https://doi.org/10.1126/sciadv.abj1720" },
    { label: "Press", title: "Hokkaido University press release (2026)",
      text: "How single cells ‘surf’ chemical waves to form a collective", link: "https://www.global.hokudai.ac.jp/news/27769/" }
  ],

  // The full paragraph, shown at the top of the Research page
  missionFull:
    "Our research lies at the intersection of mathematical biology and complex systems. " +
    "We use mathematics, statistics and computation to understand how interactions among " +
    "individual components give rise to collective behaviour, coordination and emergent patterns. " +
    "From the collective movement of animals and the dynamics of cellular systems to information " +
    "transfer, biological flows and nonlinear waves, we investigate the principles underlying " +
    "complex dynamical phenomena. Our approaches combine quantitative data analysis, information " +
    "theory, individual tracking, mathematical modelling, computer simulations and the analysis " +
    "of nonlinear equations.",

  // One sentence at the top of the Research page
  researchIntro:
    "We use mathematics, information theory and computation to understand collective behaviour, " +
    "biological flows, nonlinear waves and the spread of infectious diseases.",

  // Your name as it appears in author lists; it is shown in bold on the Publications page
  highlightAuthor: "Udoy S. Basak",

  contact: {
    email: "udoy@pust.ac.bd",
    address: [
      "Department of Mathematics",
      "Pabna University of Science and Technology",
      "Pabna 6600, Bangladesh"
    ]
  },

  // Links in the footer and on the PI page. Leave "" to hide a link.
  links: {
    scholar: "https://scholar.google.com/citations?user=0qT81zUAAAAJ&hl=en",
    orcid: "https://orcid.org/0000-0001-8650-4581",
    researchgate: "https://www.researchgate.net/profile/Udoy-Basak",
    github: "https://github.com/udoy-basak",
    linkedin: ""
  },

  // ----- Join us page -----
  // Openings are shown in this order. Each has a title, a short text, a list of
  // points ("what you will do / what we look for"), and the email subject to use.
  // Set "openings: []" if there are none.
  joinIntro:
    "We are always looking for curious, motivated people who enjoy working with data, models and code " +
    "to understand how collective behaviour emerges in living systems.",
  openings: [
    {
      title: "PhD positions",
      text: "Potential PhD candidates are advised to contact the PI.",
      // "Possible funding" line (may contain links)
      funding: "PUST Research and Technology Transfer Cell, or government fellowships such as the " +
               "<a href=\"https://most.gov.bd/\">National Science and Technology (NST) Fellowship</a> (Ministry of Science and Technology) and the " +
               "<a href=\"https://stft.gov.bd/\">Science and Technology Fellowship Trust</a>.",
      subject: "PhD application"
    },
    {
      title: "MSc thesis",
      text: "Potential MSc candidates are advised to contact the PI.",
      funding: "PUST Research and Technology Transfer Cell, or the government " +
               "<a href=\"https://most.gov.bd/\">National Science and Technology (NST) Fellowship</a> (Ministry of Science and Technology).",
      subject: "MSc thesis"
    },
    {
      title: "Collaborations",
      text: "We welcome collaborations with researchers studying <strong>collective motion</strong> who want to apply information theory " +
            "to their data: for example, to detect interactions, leader–follower relations, causal influence or information flow. " +
            "Systems we can work with include:",
      points: [
        "<strong>animal groups:</strong> fish schools, bird flocks, insects such as locusts, ants and bees, and mammals",
        "<strong>cells and microorganisms:</strong> amoebae such as <em>Dictyostelium</em>, bacteria, migrating cells and tissues",
        "<strong>humans:</strong> crowds, pedestrians and social groups",
        "<strong>robot and drone swarms</strong>, and other self-propelled agents",
        "<strong>any time series</strong> from interacting units, such as neural, physiological or ecological recordings"
      ],
      after: [
        "We are also happy to collaborate on modelling collective motion and on nonlinear waves.",
        "If you are interested, please email the PI with a short description of your system and data."
      ],
      button: "Email the PI",
      subject: "Collaboration"
    }
  ],
  howToApply:
    "Email the PI with a short note about your interests, your CV and your transcripts.",
  joinContactNote: "Happy to answer questions about positions, projects or collaborations."
};
