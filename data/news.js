// =====================================================================
//  NEWS AND EVENTS  —  the order here does not matter; the site sorts by date.
//  date    : "YYYY-MM-DD", "YYYY-MM" or "YYYY"
//  type    : "news"  -> shown under News (papers, awards, announcements)
//            "event" -> talks, conferences, workshops. Shown under "Upcoming events"
//                       until the date has passed, then under "Past events".
//  location: optional, for events, e.g. "Hokkaido University, Sapporo, Japan"
//  text may contain simple HTML such as <a href="...">link</a>.
//
//  Example event:
//  { date: "2027-03-20", type: "event", title: "Invited talk at ...",
//    location: "City, Country", text: "Title of the talk." },
// =====================================================================
window.NEWS = [
  { date: "2026-12", type: "news",  title: "Our lab website is online",
    text: "News, people and publications will be posted here." },
  { date: "2023", type: "news",  title: "Paper in Scientific Reports",
    text: "Comparison of particle image velocimetry and the underlying agent dynamics in collectively moving self-propelled particles. " +
          "<a href=\"https://doi.org/10.1038/s41598-023-39635-z\">Read the paper</a>." },
  { date: "2022-08-06", type: "news",  title: "Promoted to Associate Professor",
    text: "Udoy Basak became Associate Professor in the Department of Mathematics at Pabna University of Science and Technology." },
  { date: "2022", type: "news",  title: "Paper in Science Advances",
    text: "Modes of information flow in collective cohesion. <a href=\"https://doi.org/10.1126/sciadv.abj1720\">Read the paper</a>." },
  { date: "2021-03-08", type: "event", title: "Talk at the Hokkaido–Tohoku Joint Meeting of Biophysics",
    text: "Inferring domain of interactions among a Dictyostelium discoideum colony from the ensembles of trajectories of cells." },
  { date: "2021-03", type: "news",  title: "PhD in Life Science, Hokkaido University",
    text: "Udoy Basak completed a PhD at Hokkaido University, Japan." }
];
