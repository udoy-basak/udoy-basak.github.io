// =====================================================================
//  PEOPLE  —  current members and alumni
//  To add a person, copy one block { ... }, paste it below, and edit it.
//  photo: a file in assets/img/people/ (square images look best).
//         Leave "" to show the person's initials instead.
//  The PI is added automatically from data/pi.js.
// =====================================================================
window.PEOPLE = {
  current: [
    // No current members at the moment. While this list is empty, the
    // "Current members" section is hidden on the People page.
    // To add a member, remove the "//" in front of the lines below and edit them:
    //
    // {
    //   name: "Jane Doe",
    //   role: "MSc thesis student",
    //   photo: "assets/img/people/jane_doe.jpg",
    //   bio: "Works on information-theoretic analysis of animal trajectories.",
    //   email: "",
    //   links: { scholar: "", github: "", website: "" }
    // },
  ],

  alumni: [
    // Copy one block for each former member. The order here does not matter:
    // within each group, the website sorts by session (newest first), then by roll number.
    //   photo  : a file in assets/img/people/ ("" shows initials).
    //            If the file is .jpeg instead of .jpg (or the other way round),
    //            the website finds it anyway.
    //   roll   : student roll number / ID ("" leaves it empty)
    //   session: academic session, e.g. "2017–18" (or use years: "2021 – 2023")
    //   role   : e.g. "Bachelor thesis student", "Master's thesis student", "PhD student".
    //            Alumni are grouped by it: PhD, Master's, Bachelor's, others.
    //   supervisor  : main supervisor's name, e.g. "Udoy S. Basak"
    //   coSupervisor: co-supervisor's name ("" if none). If you co-supervised,
    //                 put the main supervisor above and "Udoy S. Basak" here.
    //   supervisorLink / coSupervisorLink: optional web page for that person's
    //                 name (e.g. a university profile); leave out or "" for none.
    //   thesis : thesis title (shown for Master's and PhD students; "" leaves it empty)
    //   now    : where the person went next ("" leaves it empty)
    {
      name: "Md. Abde Mannaf",
      photo: "assets/img/people/abde_mannaf.jpg",
      roll: "140358",
      session: "2017–18",
      role: "Master's thesis student",
      thesis: "Modified Vicsek Model: Effect of Sight Angle",
      supervisor: "Prof. Dr. Md. Fazlul Hoque",
      supervisorLink: "https://pust.ac.bd/academic/departments/dept_teachers/dept_teachers_profile/100036",
      coSupervisor: "Udoy S. Basak",
      now: ""
    },
    {
      name: "Sanjoy Kumar Paul",
      photo: "assets/img/people/sanjoy_kumar_paul.jpg",
      roll: "140301",
      session: "2017–18",
      role: "Master's thesis student",
      thesis: "A Study on the Effect of Cutoff Distance on Information Transfer Among a Collectively Moving Group",
      supervisor: "Udoy S. Basak",
      coSupervisor: "",
      now: ""
    },
    {
      name: "Sadia Islam",
      photo: "assets/img/people/sadia_islam.jpeg",
      roll: "180325",
      session: "2017–18",
      role: "Bachelor thesis student",
      supervisor: "Udoy S. Basak",
      coSupervisor: "",
      now: "Lecturer (Part-time), Department of CSE, Lalon University of Science and Arts (LUSA), Kushtia"
    },
    {
      name: "Most. Mouluda Shohani",
      photo: "assets/img/people/mouluda_shohani.jpg",
      roll: "180339",
      session: "2017–18",
      role: "Bachelor thesis student",
      supervisor: "Udoy S. Basak",
      coSupervisor: "",
      now: ""
    },
    {
      name: "Mst. Kakoly Akter Mita",
      photo: "assets/img/people/kakoly_akter.jpg",
      roll: "180301",
      session: "2017–18",
      role: "Bachelor thesis student",
      supervisor: "Udoy S. Basak",
      coSupervisor: "",
      now: "Assistant Teacher (Mathematics), Rajshahi Cantonment Public School and College"
    },
    {
      name: "Misha Tasfia",
      photo: "assets/img/people/misha_tasfia.jpeg",
      roll: "190329",
      session: "2018–19",
      role: "Bachelor thesis student",
      supervisor: "Udoy S. Basak",
      coSupervisor: "",
      now: "Master's student, Pabna University of Science and Technology"
    },
    {
      name: "Md. Farhad Hossain",
      photo: "assets/img/people/farhad_hossain.jpg",
      roll: "180320",
      session: "2017–18",
      role: "Bachelor thesis student",
      supervisor: "Udoy S. Basak",
      coSupervisor: "",
      now: ""
    }
  ]
};
