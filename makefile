source=ChastityResumeRevolution.md

title="Chastity's Resume Revolution"
subtitle="Curriculum Vitae of the Autistic Assembly Author"
author="Chastity White Rose"

push:
	git add .
	git commit -m "Chastity Resume Revolution Update"
	git push
book:
	pandoc $(source) -o Resume-Book.odt --reference-doc custom-reference.odt
ebook:
	pandoc $(source) -o ebook.epub -s --metadata title=$(title) --metadata subtitle=$(subtitle) --metadata author=$(author)
html:
	pandoc $(source) -o book.html
html-book:
	pandoc $(source) -o book.html -s --metadata title=$(title) --metadata subtitle=$(subtitle) --metadata author=$(author)
resume:
	pandoc Resume.md -o Resume.odt --reference-doc custom-reference.odt
