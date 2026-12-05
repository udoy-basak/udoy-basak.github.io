// =====================================================================
//  PEOPLE  —  current members and alumni
//  To add a person, copy one block { ... }, paste it below, and edit it.
//  photo: a file in assets/img/people/ (square images look best).
//         Leave "" to show the person's initials instead.
//  The PI is added automatically from data/pi.js.
// =====================================================================
window.PEOPLE = {
  current: [
    // EDIT: these two entries are examples. Replace them with real members.
    {
      name: "Example Student (placeholder)",
      role: "MSc student",
      photo: "",
      bio: "Works on information-theoretic analysis of animal trajectories.",
      email: "",
      links: { scholar: "", github: "", website: "" }
    },
    {
      name: "Example Researcher (placeholder)",
      role: "Research assistant",
      photo: "",
      bio: "Works on solitary-wave solutions of nonlinear evolution equations.",
      email: "",
      links: { scholar: "", github: "", website: "" }
    }
  ],

  alumni: [
    // Copy one block for each former member. The order here does not matter:
    // the website sorts alumni by session (newest first), then by roll number.
    //   photo  : a file in assets/img/people/ ("" shows initials).
    //            If the file is .jpeg instead of .jpg (or the other way round),
    //            the website finds it anyway.
    //   roll   : student roll number / ID ("" leaves it empty)
    //   session: academic session, e.g. "2017–18" (or use years: "2021 – 2023")
    //   now    : where the person went next ("" leaves it empty)
    {
      name: "Sadia Islam",
      photo: "assets/img/people/sadia_islam.jpeg",
      roll: "180325",
      session: "2017–18",
      role: "Bachelor thesis student",
      now: ""
    },
    {
      name: "Most. Mouluda Shohani",
      photo: "assets/img/people/mouluda_shohani.jpg",
      roll: "180339",
      session: "2017–18",
      role: "Bachelor thesis student",
      now: ""
    },
    {
      name: "Mst. Kakoly Akter",
      photo: "assets/img/people/kakoly_akter.jpg",
      roll: "180301",
      session: "2017–18",
      role: "Bachelor thesis student",
      now: ""
    },
    {
      name: "Maisha Tasfia",
      photo: "assets/img/people/maisha_tasfia.jpg",
      roll: "190329",
      session: "2018–19",
      role: "Bachelor thesis student",
      now: ""
    },
    {
      name: "Md. Farhad Hossain",
      photo: "assets/img/people/farhad_hossain.jpg",
      roll: "180320",
      session: "2017–18",
      role: "Bachelor thesis student",
      now: ""
    }
  ]
};
