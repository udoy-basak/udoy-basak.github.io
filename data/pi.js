// =====================================================================
//  PRINCIPAL INVESTIGATOR  —  shown at the top of the People page
//  Text fields may contain simple HTML such as <a href="...">link</a>.
// =====================================================================
window.PI = {
  name: "Udoy Sankar Basak, PhD",
  title: "Associate Professor, Department of Mathematics",
  affiliation: "Pabna University of Science and Technology (PUST), Pabna, Bangladesh",

  // Photo: put a file in assets/img/people/ and write its path here,
  // e.g. "assets/img/people/udoy.jpg". A web address also works.
  photo: "https://pust.ac.bd/includes/images/teachers/IMG_9716_1.JPG",

  cv: "https://pust.ac.bd/includes/images/teachers/cv/Udoy_CV.pdf",

  bio: [
    "How does a swarm of locusts, or a colony of cells, move as one without any central control? I am fascinated by how " +
    "order emerges from simple interactions in living systems, and I explore this question with the tools of mathematics, " +
    "statistics and computation.",
    "My current research follows locusts on the march. By tracking every individual in a group, I use information theory to " +
    "reveal who influences whom: the hidden web of causal interactions that holds a migrating swarm together. Then I zoom out. " +
    "With particle image velocimetry (PIV), a technique borrowed from fluid dynamics, I treat the swarm as a flowing fluid and " +
    "map its large-scale currents and vortices. By bringing these two views together, individuals and flows, I aim to uncover " +
    "the principles behind active turbulence in collective migration.",
    "Beyond living systems, I am drawn to the mathematics of waves. I study solitary waves and bifurcations in nonlinear " +
    "equations of mathematical physics: waves that keep their shape as they travel, and the tipping points where their " +
    "behaviour suddenly changes."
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
