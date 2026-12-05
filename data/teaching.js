// =====================================================================
//  TEACHING  —  courses and lecture notes
//
//  To add a course, copy the example block below (remove the "//" at the
//  start of its lines), paste it inside the [ ], and edit it.
//  Lecture notes: upload the PDFs to the folder teaching/<course code>/ on
//  GitHub (Add file > Upload files), then list them under "notes".
//
//  code       : course code, e.g. "MATH 2201"
//  title      : course title
//  level      : e.g. "Undergraduate, 2nd year" or "Graduate (MSc)"
//  semester   : e.g. "Spring 2027" or "2026–27"
//  current    : true for courses you are teaching now (shown first)
//  description: one or two sentences about the course ("" for none)
//  syllabus   : link or file of the syllabus ("" for none)
//  notes      : list of { title, file } — one per lecture note
// =====================================================================
window.TEACHING = [
  // {
  //   code: "MATH 2201",
  //   title: "Ordinary Differential Equations",
  //   level: "Undergraduate, 2nd year",
  //   semester: "Spring 2027",
  //   current: true,
  //   description: "First-order equations, linear systems, stability and phase-plane analysis.",
  //   syllabus: "teaching/MATH2201/syllabus.pdf",
  //   notes: [
  //     { title: "Lecture 1: Introduction", file: "teaching/MATH2201/lecture01.pdf" },
  //     { title: "Lecture 2: First-order equations", file: "teaching/MATH2201/lecture02.pdf" }
  //   ]
  // },
  {
    code: "VTK",
    title: "Collective Animal Behaviour",
    level: "MSc course, University of Konstanz and Max Planck Institute of Animal Behavior",
    semester: "Winter semester 2026–27",
    current: false,
    description: "Guest lecture (week of 2 November 2026): Information Theory in Collective Motion — quantifying interaction in moving groups, " +
                 "from correlation and Granger causality to entropy, mutual information, time-delayed mutual information and transfer entropy.",
    syllabus: "",
    notes: [
      { title: "Information Theory in Collective Motion: Quantifying Interaction in Moving Groups (slides)",
        file: "teaching/VTK2026/Basak_Information_Theory_in_Collective_Motion.pdf" }
    ]
  },
];
