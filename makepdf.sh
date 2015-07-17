# shell script to combine all markdown files into a pdf
echo "Converting md -> pdf"
pandoc Home.md repos.md Overview.md Versions.md Methods.md Tools.md Scripts.md Notes.md --latex-engine=xelatex --from=markdown_github+backtick_code_blocks -o HDEM_Methods.pdf -V geometry:margin=1in
