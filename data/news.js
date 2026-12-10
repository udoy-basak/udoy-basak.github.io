// =====================================================================
//  NEWS AND EVENTS  —  the order here does not matter; the site sorts by date.
//  date    : "YYYY-MM-DD", "YYYY-MM" or "YYYY"
//  type    : "news"  -> shown under News (papers, awards, announcements)
//            "event" -> talks, conferences, workshops. Shown under "Upcoming events"
//                       until the date has passed, then under "Past events".
//  location: optional, for events, e.g. "Hokkaido University, Sapporo, Japan"
//  image   : optional photo, e.g. "assets/img/news/photo.jpg" (click to enlarge)
//  text may contain simple HTML such as <a href="...">link</a>.
//
//  Example event:
//  { date: "2027-03-20", type: "event", title: "Invited talk at ...",
//    location: "City, Country", text: "Title of the talk." },
// =====================================================================
window.NEWS = [
  { date: "2026-09-15", type: "news", title: "Press release: how single cells ‘surf’ chemical waves to form a collective",
    text: "Hokkaido University, with the University of Tokyo, the University of Osaka and Tokushima University, highlighted our " +
          "<em>Scientific Reports</em> paper on how Dictyostelium amoebae move together on waves of the chemical signal cAMP, " +
          "revealed by combining fluorescence imaging with particle image velocimetry at several levels of image blurring. " +
          "<a href=\"https://www.global.hokudai.ac.jp/news/27769/\">Read the press release</a> · " +
          "<a href=\"https://doi.org/10.1038/s41598-026-61774-2\">Read the paper</a>" +
          "<br><span class=\"small\">Picture: the researchers of the study as ‘surfers’, from the Hokkaido University press release " +
          "(portraits generated with ChatGPT Plus). Top row: Tamiki Komatsuzaki, Takeharu Nagai, Md. Motaleb Hossain, Satoshi Sawai; " +
          "bottom row: Sulimon Sattari, Mikito Toda, Udoy S. Basak, Kazuki Horikawa.</span>",
    image: "assets/img/news/hokudai2026_press_researchers.webp",
    imageAlt: "Illustrated portraits of the eight researchers of the study as surfers in the sea" },
  { date: "2026-06", type: "news", pinned: true, title: "Best Paper Award at ANTS 2026",
    text: "Our paper <em>Decoding Spatial and Temporal Influence in Collective Behavior Using Information Theory</em> " +
          "(Udoy S. Basak, Sulimon Sattari, Iacopo Hachen, Iain D. Couzin, Liang Li) won the Best Paper Award at " +
          "ANTS 2026, the 15th International Conference on Swarm Intelligence, held in Darmstadt, Germany, on 8–10 June 2026. " +
          "<a href=\"https://www.exc.uni-konstanz.de/collective-behaviour/news-and-events/news/details/konstanz-collective-behaviour-research-takes-centre-stage-at-ants-2026-and-wins-best-paper/\">Read the news</a> · " +
          "<a href=\"https://doi.org/10.1007/978-3-032-26123-6_8\">Read the paper</a> · " +
          "<a href=\"https://ants2026.org/\">ANTS 2026</a>",
    image: "assets/img/news/ants2026_best_paper.png",
    imageAlt: "Udoy S. Basak receiving the ANTS 2026 Best Paper Award certificate" },
  { date: "2026-06-08", type: "event", title: "Talk at ANTS 2026: Decoding Spatial and Temporal Influence in Collective Behavior Using Information Theory",
    location: "15th International Conference on Swarm Intelligence (ANTS 2026), Darmstadt, Germany, 8–10 June 2026",
    text: "Udoy S. Basak presented our work, which later received the conference's Best Paper Award. " +
          "<a href=\"https://ants2026.org/\">ANTS 2026</a> · <a href=\"https://doi.org/10.1007/978-3-032-26123-6_8\">Read the paper</a>",
    image: "assets/img/news/ants2026_talk.webp",
    imageAlt: "Udoy S. Basak presenting the virtual reality experiments with zebrafish at ANTS 2026 in Darmstadt" },
  { date: "2026-07-13", type: "event", title: "Talk at the CASCB Seminar Series: ANTS Conference recap",
    location: "Centre for the Advanced Study of Collective Behaviour, University of Konstanz, Germany",
    text: "Udoy Basak, Liang Li and Heiko Hamann presented their talks from ANTS 2026, including the Best Paper Award–winning work. " +
          "<a href=\"https://www.exc.uni-konstanz.de/collective-behaviour/news-and-events/events/events-detail/event/ants-conference-recap/\">Event details</a>" },
  { date: "2025-09-24", type: "event", title: "Talk at the Scyphy seminar: Decoding Collective Migration with Information Theory",
    location: "University of Konstanz, Germany",
    text: "An introduction to information-theoretic measures, from Shannon entropy to transfer entropy, and their use in " +
          "detecting interactions, leader–follower dynamics and information flow in collective animal behaviour. " +
          "<a href=\"https://www.geschichte.uni-konstanz.de/en/research/koenig/news-1/translate-to-englisch-veranstaltungen/translate-to-englisch-kalender-detail/event/scyphy-seminar-decoding-collective-migration-with-information-theory/\">Seminar details</a>" },
  // ----- one item per published paper (date = online publication date) -----
  { date: "2026-07-18", type: "news", title: "Paper published in Scientific Reports",
    text: "<em>Collective surfing of single cells on a chemo-attractant wave using multiscale Eulerian velocity vector field</em>, " +
          "by Sulimon Sattari, Md. Motaleb Hossain, Udoy S. Basak, Mikito Toda, Takeharu Nagai, Satoshi Sawai, Kazuki Horikawa and Tamiki Komatsuzaki, " +
          "is published in <em>Scientific Reports</em> 16, 26488 (2026). <a href=\"https://doi.org/10.1038/s41598-026-61774-2\">Read the paper</a>" },
  { date: "2026-05-22", type: "news", title: "Paper published in the ANTS 2026 proceedings",
    text: "<em>Decoding Spatial and Temporal Influence in Collective Behavior Using Information Theory</em>, " +
          "by Udoy S. Basak, Sulimon Sattari, Iacopo Hachen, Iain D. Couzin and Liang Li, is published in " +
          "<em>Swarm Intelligence: ANTS 2026</em>, Lecture Notes in Computer Science 16515, 95–108 (Springer, 2026). " +
          "<a href=\"https://doi.org/10.1007/978-3-032-26123-6_8\">Read the paper</a>" },
  { date: "2025-09-17", type: "news", title: "Paper published in the Journal of Ocean Engineering and Science",
    text: "<em>Phase plane bifurcation analysis of water wave dynamics in the simplified modified Camassa–Holm model with friction and wind effects</em>, " +
          "by Md. Ekramul Islam, Md. Abde Mannaf, Mst. Tania Khatun, Md. Azizur Rahman, M. Ali Akbar and Udoy S. Basak, " +
          "is published in the <em>Journal of Ocean Engineering and Science</em> 11(1), 1–12. " +
          "<a href=\"https://doi.org/10.1016/j.joes.2025.08.008\">Read the paper</a>" },
  { date: "2025-07-01", type: "news", title: "Paper published in Scientific Reports",
    text: "<em>Detecting existence of a hidden mediator between a pair of individual time series</em>, " +
          "by M. Mohiuddin, Udoy S. Basak, Md. Motaleb Hossain, Sulimon Sattari, Mikito Toda and Tamiki Komatsuzaki, " +
          "is published in <em>Scientific Reports</em> 15, 21610 (2025). <a href=\"https://doi.org/10.1038/s41598-025-04436-z\">Read the paper</a>" },
  { date: "2024-03-21", type: "news", title: "Paper published in Biophysics and Physicobiology",
    text: "<em>Inferring the roles of individuals in collective systems using information-theoretic measures of influence</em>, " +
          "by Sulimon Sattari, Udoy S. Basak, M. Mohiuddin, Mikito Toda and Tamiki Komatsuzaki, " +
          "is published in <em>Biophysics and Physicobiology</em> 21, e211014 (2024). <a href=\"https://doi.org/10.2142/biophysico.bppb-v21.s014\">Read the paper</a>" },
  { date: "2024-01-05", type: "news", title: "Paper published in Results in Physics",
    text: "<em>Dynamic behavior of optical self-control soliton in a liquid crystal model</em>, " +
          "by Md. Abde Mannaf, Md. Ekramul Islam, Habibul Bashar, Udoy S. Basak and M. Ali Akbar, " +
          "is published in <em>Results in Physics</em> 57, 107324 (2024). <a href=\"https://doi.org/10.1016/j.rinp.2024.107324\">Read the paper</a>" },
  { date: "2023-12-02", type: "news", title: "Paper published in Optical and Quantum Electronics",
    text: "<em>Optical solitons of SMCH model in mathematical physics: impact of wind and friction on wave</em>, " +
          "by Md. Abde Mannaf, Rajandra Chadra Bhowmik, Mst. Tania Khatun, Md. Ekramul Islam, Udoy S. Basak and M. Ali Akbar, " +
          "is published in <em>Optical and Quantum Electronics</em> 56, 71 (2024). <a href=\"https://doi.org/10.1007/s11082-023-05641-8\">Read the paper</a>" },
  { date: "2023-11-08", type: "news", title: "Paper published in Partial Differential Equations in Applied Mathematics",
    text: "<em>Unveiling parametric effects on optical solitons of the Phi-4 model in mathematical physics</em>, " +
          "by Md. Abde Mannaf, Rajandra Chadra Bhowmik, Mst. Tania Khatun, Md. Ekramul Islam, Udoy S. Basak and M. Ali Akbar, " +
          "is published in <em>Partial Differential Equations in Applied Mathematics</em> 8, 100588 (2023). " +
          "<a href=\"https://doi.org/10.1016/j.padiff.2023.100588\">Read the paper</a>" },
  { date: "2023-09-24", type: "news", title: "Paper published in Partial Differential Equations in Applied Mathematics",
    text: "<em>On traveling wave solutions with bifurcation analysis for the nonlinear potential Kadomtsev–Petviashvili and Calogero–Degasperis equations</em>, " +
          "by S. M. Rayhanul Islam and Udoy S. Basak, is published in <em>Partial Differential Equations in Applied Mathematics</em> 8, 100561 (2023). " +
          "<a href=\"https://doi.org/10.1016/j.padiff.2023.100561\">Read the paper</a>" },
  { date: "2023-08-02", type: "news", title: "Paper published in Scientific Reports",
    text: "<em>Comparison of particle image velocimetry and the underlying agents dynamics in collectively moving self propelled particles</em>, " +
          "by Udoy S. Basak, Sulimon Sattari, Md. Motaleb Hossain, Kazuki Horikawa, Mikito Toda and Tamiki Komatsuzaki, " +
          "is published in <em>Scientific Reports</em> 13, 12566 (2023). <a href=\"https://doi.org/10.1038/s41598-023-39635-z\">Read the paper</a>" },
  { date: "2023-05-26", type: "news", title: "Paper published in the Arab Journal of Basic and Applied Sciences",
    text: "<em>Solitary wave analysis of the Kadomtsev–Petviashvili model in mathematical physics</em>, " +
          "by Md. Ekramul Islam, Md. Motaleb Hossain, Khalifa Mohammad Helal, Udoy S. Basak, Rajandra Chadra Bhowmik and M. A. Akbar, " +
          "is published in the <em>Arab Journal of Basic and Applied Sciences</em> 30(1), 329–340 (2023). " +
          "<a href=\"https://doi.org/10.1080/25765299.2023.2216536\">Read the paper</a>" },
  { date: "2023-03-07", type: "news", title: "Paper published in AIP Advances",
    text: "<em>Inferring interaction domains of collectively moving agents with varying radius of influence</em>, " +
          "by Udoy S. Basak, Md. Ekramul Islam and Sulimon Sattari, is published in <em>AIP Advances</em> 13(3), 035312 (2023). " +
          "<a href=\"https://doi.org/10.1063/5.0135053\">Read the paper</a>" },
  { date: "2021-05-14", type: "news", title: "Paper published in Biophysics and Physicobiology",
    text: "<em>Transfer entropy dependent on distance among agents in quantifying leader-follower relationships</em>, " +
          "by Udoy S. Basak, Sulimon Sattari, Md. Motaleb Hossain, Kazuki Horikawa and Tamiki Komatsuzaki, " +
          "is published in <em>Biophysics and Physicobiology</em> 18, 131–144 (2021). <a href=\"https://doi.org/10.2142/biophysico.bppb-v18.015\">Read the paper</a>" },
  { date: "2021-01-15", type: "news", title: "Paper published in The Journal of Chemical Physics",
    text: "<em>An information-theoretic approach to infer the underlying interaction domain among elements from finite length trajectories in a noisy environment</em>, " +
          "by Udoy S. Basak, Sulimon Sattari, Md. Motaleb Hossain, Kazuki Horikawa and Tamiki Komatsuzaki, " +
          "is published in <em>The Journal of Chemical Physics</em> 154(3), 034901 (2021). <a href=\"https://doi.org/10.1063/5.0034467\">Read the paper</a>" },
  { date: "2015", type: "news", title: "Paper published in the American Journal of Mathematics and Statistics",
    text: "<em>Mathematical analysis of an HIV/AIDS epidemic model</em>, by Udoy S. Basak, Bimal Kumar Datta and Prodip Kumar Ghose, " +
          "is published in the <em>American Journal of Mathematics and Statistics</em> 5(5), 253–258 (2015)." },
  { date: "2015", type: "news", title: "Paper published in the American Journal of Mathematics and Statistics",
    text: "<em>Mathematical study of HIV and HSV-2 co-infection</em>, by Udoy S. Basak, J. Nayeem and C. Podder, " +
          "is published in the <em>American Journal of Mathematics and Statistics</em> 5(1), 15–23 (2015)." },
  { date: "2025-02-07", type: "news", title: "Presenter Award at the 3rd National Mathematics Conference 2024",
    location: "A. F. Mujibur Rahman Foundation – Bangladesh Mathematical Society 3rd National Mathematics Conference 2024, " +
              "Department of Mathematics, BUET, Dhaka, 6–7 February 2025",
    text: "Udoy S. Basak received the Presenter Award for the paper <em>Exploring the Movement of Dictyostelium Discoideum Cells " +
          "Through Information-Theoretic Approaches</em> (with S. Sattari and T. Komatsuzaki).",
    image: "assets/img/news/nmc2024_presenter_award.jpg",
    imageAlt: "Presenter Award certificate from the 3rd National Mathematics Conference 2024 for Udoy S. Basak" },
  { date: "2023-01-14", type: "news", title: "Best Oral Presentation of the session",
    location: "A. F. Mujibur Rahman – Bangladesh Mathematical Society National Mathematics Conference 2022, Jahangirnagar University, 13–14 January 2023",
    text: "Udoy S. Basak received the award for the best oral presentation of his session at the Bangladesh Mathematical Society's " +
          "National Mathematics Conference 2022.",
    image: "assets/img/news/bms2023_best_oral_presentation.jpg",
    imageAlt: "Udoy S. Basak holding his certificate at the Bangladesh Mathematical Society National Mathematics Conference" },
  { date: "2022-12-08", type: "event", title: "Talk at ICAMAS-2022, Calcutta Mathematical Society",
    location: "Calcutta Mathematical Society, Kolkata, India (8–10 December 2022)",
    text: "Presentation at the International Conference on Algebra, Mathematical Analysis and Simulation (ICAMAS-2022), " +
          "organised by the Calcutta Mathematical Society. " +
          "<a href=\"https://calmathsociety.co.in/\">Calcutta Mathematical Society</a>",
    image: "assets/img/news/icamas2022_calcutta_math_society.jpg",
    imageAlt: "Conference participants in front of the Calcutta Mathematical Society building at ICAMAS-2022" },
  { date: "2022-03-10", type: "news", title: "Press coverage: The Aggie on how individuals share information in a collective",
    text: "The California Aggie (UC Davis) reported on our <em>Science Advances</em> study with UC Davis, which uses information theory " +
          "to reveal different modes of information flow between leaders and followers in collective motion. " +
          "<a href=\"https://theaggie.org/2022/03/10/information-theory-research-helps-explain-how-individuals-interact-in-a-collective/\">Read the article</a> · " +
          "<a href=\"https://doi.org/10.1126/sciadv.abj1720\">Read the paper</a>" +
          "<br><span class=\"small\">Graphic: red shapes are leaders, blue shapes followers, and the lines show information flow; " +
          "leaders influence followers, and followers also influence each other. Credit: Tamiki Komatsuzaki.</span>",
    image: "assets/img/news/sciadv2022_information_flow.webp",
    imageAlt: "Graphic of cells as leaders (red) and followers (blue) connected by lines of information flow" },
  { date: "2022-02-09", type: "news", title: "Paper published in Science Advances",
    text: "<em>Modes of information flow in collective cohesion</em>, by Sulimon Sattari, Udoy S. Basak, Ryan G. James, " +
          "Louis W. Perrin, James P. Crutchfield and Tamiki Komatsuzaki, is published in <em>Science Advances</em> 8(6), eabj1720. " +
          "<a href=\"https://doi.org/10.1126/sciadv.abj1720\">Read the paper</a>" },
  { date: "2021-03-08", type: "event", title: "Talk at the Hokkaido–Tohoku Joint Meeting of Biophysics",
    text: "Inferring domain of interactions among a Dictyostelium discoideum colony from the ensembles of trajectories of cells." },
  { date: "2019-05-31", type: "event", title: "Poster at Awaji Yumebutai International Conference Center",
    location: "Awaji Yumebutai International Conference Center, Awaji Island, Hyogo, Japan",
    text: "Poster: <em>An information-theoretic approach toward identifying the leader(s) in Dictyostelium discoideum colony</em>, " +
          "by Udoy S. Basak, Sulimon Sattari, Kazuki Horikawa and Tamiki Komatsuzaki.",
    image: "assets/img/news/awaji2019_poster.jpg",
    imageAlt: "Udoy S. Basak with his poster on identifying leaders in a Dictyostelium discoideum colony" },
  { date: "2019-08-04", type: "event", title: "The 1st International Training Course for Singularity Biology",
    location: "Osaka University Suita Campus and RIKEN Center for Biosystems Dynamics Research, Osaka, Japan (4–9 August 2019)",
    text: "Attended the international training course of the MEXT “Singularity Biology” project: hands-on training in " +
          "state-of-the-art microscopy, single-cell analysis and image processing, with lectures and design-thinking brainstorming. " +
          "<a href=\"https://singularity-bio.jp/eng/training2019/\">Course page</a>",
    image: "assets/img/news/singularity2019_training_course.jpg",
    imageAlt: "Participants of the 1st International Training Course for Singularity Biology with their brainstorming poster" },
  { date: "2019-10-10", type: "event", title: "Talk at Hiroshima University",
    location: "Hiroshima University, Japan",
    text: "Presented our research on detecting leaders in collectively moving groups using information flow.",
    image: "assets/img/news/hiroshima2019_talk.jpg",
    imageAlt: "Udoy S. Basak presenting research on leaders and information flow at Hiroshima University" },
  { date: "2020-07-09", type: "news", title: "Paper published in Physical Review E",
    text: "<em>Inferring domain of interactions among particles from ensemble of trajectories</em>, by Udoy S. Basak, Sulimon Sattari, " +
          "Kazuki Horikawa and Tamiki Komatsuzaki, is published in <em>Physical Review E</em> 102, 012404. " +
          "<a href=\"https://doi.org/10.1103/physreve.102.012404\">Read the paper</a>" }
];
