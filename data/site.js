// =====================================================================
//  SITE SETTINGS  —  lab name, mission, contact, openings
//  Edit the text between the quotes. Keep the commas and brackets.
//  Text marked "EDIT" is a placeholder that you should replace.
// =====================================================================
window.SITE = {
  // The lab's main name, shown large at the top of every page
  labName: "Mathematical Biology & Complex Systems Lab",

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

  // The one-paragraph mission shown on the home page
    mission:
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
      text: "We are looking for motivated PhD candidates to work on collective behaviour and complex systems, " +
            "combining mathematics, information theory and computation with data from real animal and cell groups.",
      points: [
        "Possible topics: causal interactions and information flow in animal groups, leadership, flow fields of collective motion, models of collective behaviour",
        "Background in mathematics, physics, statistics, computer science or a related field",
        "Programming experience (MATLAB, Python or C++) and an interest in biology",
        "Candidates who want to apply for PhD scholarships or fellowships to work with us are encouraged to get in touch early"
      ],
      subject: "PhD application"
    },
    {
      title: "MSc thesis projects",
      text: "MSc students can do their thesis on a focused research question in one of our topics, " +
            "with the possibility of continuing to a publication.",
      points: [
        "Information-theoretic analysis of trajectories (e.g. transfer entropy, leader–follower relations)",
        "Simulation of collective motion models (e.g. Vicsek-type models)",
        "Nonlinear waves and solitons in mathematical physics",
        "Programming experience is helpful but not required; we help you learn"
      ],
      subject: "MSc thesis"
    }
  ],
  howToApply:
    "Send an email with a short note about your interests, your CV, and your transcripts. " +
    "Please use the subject line shown for the position (for example \"PhD application\").",
  joinContactNote: "Happy to answer questions about positions, projects or collaborations."
};
