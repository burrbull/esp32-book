#import "config.typ": *
#import "typ/SUMMARY.typ": tree

/*#if tgt == "html" {
  let read = read.with(encoding: none)
  asset("assets/Atan2_60.svg", read("src/assets/Atan2_60.svg"))
}*/

#import "typbook/lib.typ": book
#let book_cfg = toml("book.toml")
#book(
  tgt,
  tree,
  lang,
  languages,
  book_title: book_cfg.book.title,
  git: book_cfg.output.html.git-repository-url,
)
