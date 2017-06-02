doc="Scoping-Protocol"

asciidoctor -b docbook $doc.asciidoc -o $doc.docbook
pandoc -f docbook $doc.docbook -o $doc.docx

doc="Scoping-FAQ"

asciidoctor -b docbook $doc.asciidoc -o $doc.docbook
pandoc -f docbook $doc.docbook -o $doc.docx

doc="Scoping-Documentation"

asciidoctor -b docbook $doc.asciidoc -o $doc.docbook
pandoc -f docbook $doc.docbook -o $doc.docx
