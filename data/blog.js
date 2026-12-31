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
//           (for example an interactive page in blog/), e.g. "blog/brachistochrone-1.html"
//  more   : optional text for the button, e.g. "পড়ুন →" (default "Read more →")
//
//  Series: posts with the same "series" name are shown together as one card.
//  Give each of them "series", "part" (1, 2, 3, ...) and "short" (the part's short title),
//  and describe the series once in BLOG_SERIES below.
// =====================================================================
window.BLOG_SERIES = {
  brachistochrone: {
    topic: "ব্র্যাকিস্টোক্রোন সমস্যা",
    title: "সবচেয়ে ছোট পথ, নাকি সবচেয়ে দ্রুত পথ?",
    summary: "একটি বলের দ্রুততম পথ খুঁজতে গিয়ে কীভাবে জন্ম নিল গণিতের এক নতুন শাখা। প্রতিটি পর্বে আছে নিজে চালিয়ে দেখার মতো অ্যানিমেশন আর MATLAB কোড।",
    image: "blog/images/brachistochrone.svg"
  }
};

window.BLOG = [
  {
    slug: "sunflower",
    title: "সূর্যমুখীর বীজের রহস্য: সোনালি অনুপাত আর সোনালি কোণ",
    date: "2026-12-31",
    summary: "সূর্যমুখীর বীজগুলো কীভাবে সাজানো থাকে, আর কেন? আগে নিজে আন্দাজ করুন, তারপর প্যাঁচ গুনে, বর্গ সাজিয়ে আর নিজে বীজ বসিয়ে খুঁজে নিন ফিবোনাচ্চি সংখ্যা, সোনালি অনুপাত আর সোনালি কোণের রহস্য। MATLAB কোডসহ।",
    image: "blog/images/sunflower.svg",
    url: "blog/sunflower.html",
    more: "বিস্তারিত পড়ুন →"
  },
  {
    slug: "honeycomb",
    title: "মৌচাকের ঘরের রহস্য: প্রকৃতির ভেতরের গণিত",
    date: "2026-12-22",
    summary: "মৌচাকের প্রতিটা ঘর দেখতে কেমন, আর কেন? আগে নিজে আন্দাজ করুন, তারপর অ্যানিমেশনে দেখুন ফাঁক ছাড়া মেঝে ঢাকা, সবচেয়ে কম মোম আর নরম মোমের পদার্থবিজ্ঞান। MATLAB কোডসহ।",
    image: "blog/images/honeycomb.svg",
    url: "blog/honeycomb.html",
    more: "বিস্তারিত পড়ুন →"
  },
  {
    slug: "dido",
    title: "এক দড়িতে সবচেয়ে বেশি জমি: রানি দিদোর সমস্যা",
    date: "2026-12-20",
    summary: "একই দৈর্ঘ্যের দড়ি দিয়ে কোন আকার সবচেয়ে বেশি জায়গা ঘিরে রাখে, আর কেন? রানি দিদোর (Dido) কিংবদন্তি থেকে শুরু করে তিনটি সহজ ধাপে উত্তর। নিজে চালিয়ে দেখার মতো অ্যানিমেশন আর MATLAB কোডসহ।",
    image: "blog/images/dido.svg",
    url: "blog/dido.html",
    more: "বিস্তারিত পড়ুন →"
  },
  {
    slug: "brachistochrone-3",
    series: "brachistochrone", part: 3, short: "একটি প্রশ্ন, একটি নতুন শাখা",
    title: "সবচেয়ে ছোট পথ, নাকি সবচেয়ে দ্রুত পথ? (পর্ব ৩)",
    date: "2026-12-19",
    summary: "একটি প্রশ্ন, একটি নতুন শাখা: সাইক্লয়েডকে হারানোর চেষ্টা করুন, দেখুন কেন তা অসম্ভব, আর জানুন কীভাবে জন্ম নিল ক্যালকুলাস অব ভেরিয়েশনস (Calculus of Variations)। সঙ্গে টটোক্রোনের চমক আর MATLAB কোড।",
    image: "",
    url: "blog/brachistochrone-3.html",
    more: "বিস্তারিত পড়ুন →"
  },
  {
    slug: "brachistochrone-2",
    series: "brachistochrone", part: 2, short: "সিংহের থাবা: নিউটনের এক রাত",
    title: "সবচেয়ে ছোট পথ, নাকি সবচেয়ে দ্রুত পথ? (পর্ব ২)",
    date: "2026-12-19",
    summary: "সিংহের থাবা: নিউটন (Newton) কীভাবে এক রাতে সমাধান করলেন, উত্তর কেন সাইক্লয়েড, আর আলোর পথ ধরে ইয়োহান বার্নুলির (Johann Bernoulli) চমৎকার সমাধান। সঙ্গে আছে অ্যানিমেশন আর MATLAB কোড।",
    image: "",
    url: "blog/brachistochrone-2.html",
    more: "বিস্তারিত পড়ুন →"
  },
  {
    slug: "brachistochrone",
    series: "brachistochrone", part: 1, short: "সমস্যা ও ইউরোপের প্রতি চ্যালেঞ্জ",
    title: "সবচেয়ে ছোট পথ, নাকি সবচেয়ে দ্রুত পথ? (পর্ব ১)",
    date: "2026-12-19",
    summary: "ব্র্যাকিস্টোক্রোন সমস্যা: একটি বলের দ্রুততম পথ খুঁজতে গিয়ে কীভাবে জন্ম নিল গণিতের এক নতুন শাখা। আগে অনুমান করুন, তারপর বলের দৌড় চালিয়ে মিলিয়ে নিন।",
    image: "blog/images/brachistochrone.svg",
    url: "blog/brachistochrone-1.html",
    more: "বিস্তারিত পড়ুন →"
  }
];
