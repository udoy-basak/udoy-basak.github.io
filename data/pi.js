// =====================================================================
//  PRINCIPAL INVESTIGATOR  —  shown on the "PI" page
//  Text fields may contain simple HTML such as <a href="...">link</a>.
// =====================================================================
window.PI = {
  name: "Dr. Udoy Sankar Basak",
  title: "Associate Professor, Department of Mathematics",
  affiliation: "Pabna University of Science and Technology (PUST), Pabna, Bangladesh",

  // Photo: put a file in assets/img/people/ and write its path here,
  // e.g. "assets/img/people/udoy.jpg". A web address also works.
  photo: "https://pust.ac.bd/includes/images/teachers/IMG_9716_1.JPG",

  cv: "https://pust.ac.bd/includes/images/teachers/cv/Udoy_CV.pdf",

  bio: [
    "I study how self-organization emerges in biological systems, with a strong background in mathematics, statistics and programming.",
    "My current work investigates the collective movement of locusts. Using individual tracking of agents, I apply information theory " +
    "to infer the causal interactions that make up collective migration. In a complementary approach I use an Eulerian framework, " +
    "particle image velocimetry (PIV), to describe the large-scale flow patterns in locust swarms. By combining causality analysis " +
    "with PIV-based flow characterization, I aim to uncover the principles behind active turbulence in collective migration.",
    "I also work on nonlinear wave equations in mathematical physics, including solitary waves and bifurcation analysis."
  ],

  interests: ["Collective behavior", "Information theory and causal inference", "Biophysics", "Fluid dynamics",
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
