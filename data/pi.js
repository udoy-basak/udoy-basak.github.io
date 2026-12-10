// =====================================================================
//  PRINCIPAL INVESTIGATOR  —  shown at the top of the People page
//  Text fields may contain simple HTML such as <a href="...">link</a>.
// =====================================================================
window.PI = {
  name: "Udoy Sankar Basak, PhD",
  title: "Associate Professor, Department of Mathematics",
  affiliation: "Pabna University of Science and Technology, Pabna, Bangladesh",

  // Photo: put a file in assets/img/people/ and write its path here,
  // e.g. "assets/img/people/udoy.jpg". A web address also works.
  photo: "assets/img/people/udoy_basak.jpg",

  cv: "assets/pdf/Udoy_Basak_CV.pdf",

  // Short "Background" box under the name: [what, where]. No years here.
  background: [
    ["Postdoctoral Researcher", "Max Planck Institute of Animal Behavior and University of Konstanz, Konstanz, Germany"],
    ["PhD in Life Science", "Hokkaido University, Sapporo, Japan"],
    ["MSc in Applied Mathematics", "Department of Mathematics, University of Dhaka, Bangladesh"],
    ["BSc (Honours) in Mathematics", "Department of Mathematics, University of Dhaka, Bangladesh"]
  ],

  bio: [
    "How do simple interactions between individuals give rise to complex collective behaviour? I am interested in " +
    "understanding the mathematical principles of self-organization in biological systems, using mathematics, statistics, " +
    "and computational approaches.",
    "My research investigates collective movement in animal groups, particularly fish and locusts. Using individual tracking " +
    "and information theory, I study how individuals interact and influence one another to produce coordinated group behaviour. " +
    "I also use particle image velocimetry (PIV), an approach from fluid dynamics, to characterize large-scale movement patterns " +
    "and active turbulence in animal groups.",
    "Alongside experimental research, I develop and investigate computational models and simulations of collective motion to " +
    "understand how individual interactions generate emergent group dynamics. I am also interested in nonlinear mathematical " +
    "physics, particularly nonlinear wave equations, solitary waves, and bifurcation analysis."
  ],

  interests: ["Collective behaviour", "Information theory and causal inference", "Biophysics", "Fluid dynamics",
              "Time-series analysis", "Nonlinear waves and solitons"],

  // Newest first. "years" is free text.
  positions: [
    { years: "present", role: "Postdoctoral Fellow", place: "Max Planck Institute" },  // EDIT: add the institute name and start year
    { years: "2022 – present", role: "Associate Professor, Department of Mathematics", place: "Pabna University of Science and Technology" },
    { years: "2020 – 2021", role: "Research Assistant, Molecule & Life Nonlinear Sciences Laboratory", place: "Hokkaido University, Japan" },
    { years: "2016 – 2022", role: "Assistant Professor, Department of Mathematics", place: "Pabna University of Science and Technology" },
    { years: "2014 – 2016", role: "Lecturer, Department of Mathematics", place: "Pabna University of Science and Technology" }
  ],

  education: [
    { years: "2017 – 2021", degree: "PhD in Life Science", place: "Hokkaido University, Sapporo, Japan" },
    { years: "2010 – 2011", degree: "MSc in Applied Mathematics", place: "University of Dhaka, Bangladesh" },
    { years: "2006 – 2010", degree: "BSc (Honours) in Mathematics", place: "University of Dhaka, Bangladesh" }
  ],

  grants: [
    "University Grants Commission of Bangladesh, 2022–2023",
    "Pabna University of Science and Technology research grants: 2015–2016, 2021–2022, 2022–2023"
  ],

  memberships: [
    "Biophysical Society of Japan",
    "Society for Industrial and Applied Mathematics (SIAM)",
    "Bangladesh Mathematical Society (life member)"
  ]
};
