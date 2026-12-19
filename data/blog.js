// =====================================================================
//  BLOG  —  list of blog posts (the page shows newest first)
//
//  To add a post:
//   1. Write the post as a text file in blog/posts/, e.g.
//      blog/posts/2027-01-15-why-locusts-swarm.md   (see README.md for the format)
//   2. Add a block below with the same file name.
//
//  slug   : short name used in the post's web address (letters, numbers, dashes)
//  title  : post title
//  date   : "YYYY-MM-DD"
//  summary: one or two sentences shown in the list
//  image  : optional picture shown in the list, e.g. "blog/images/swarm.jpg" ("" for none)
//  file   : the post's text file
//  url    : optional — use instead of "file" when the post is its own web page
//           (for example an interactive page in blog/), e.g. "blog/brachistochrone.html"
//  more   : optional text for the button, e.g. "পড়ুন →" (default "Read more →")
// =====================================================================
window.BLOG = [
  {
    slug: "brachistochrone",
    title: "সবচেয়ে ছোট পথ, নাকি সবচেয়ে দ্রুত পথ?",
    date: "2026-12-19",
    summary: "ব্র্যাকিস্টোক্রোন সমস্যা: একটি বলের দ্রুততম পথ খুঁজতে গিয়ে কীভাবে জন্ম নিল গণিতের এক নতুন শাখা। আগে অনুমান করুন, তারপর বলের দৌড় চালিয়ে মিলিয়ে নিন।",
    image: "blog/images/brachistochrone.svg",
    url: "blog/brachistochrone.html",
    more: "পড়ুন ও দৌড় চালিয়ে দেখুন →"
  }
];
