import bibtexparser
from bibtexparser.bwriter import BibTexWriter

def filter_bibtex_fields(input_file, output_file):
    """
    Filter a BibTeX file while preserving fields according to entry type.

    Rules:
      - General fields: author, title, year, pages, publisher, institution
      - article: journal, volume, number
      - inproceedings: booktitle
      - book-like entries: keep extended book details
    """

    general_fields = {
        'author', 'title', 'year', 'pages', 'publisher', 'institution'
    }

    article_fields = {
        'journal', 'volume', 'number'
    }

    inproceedings_fields = {
        'booktitle'
    }

    # Common detailed fields for book-related BibTeX types
    book_fields = {
        'author', 'editor', 'title', 'publisher', 'institution', 'year',
        'volume', 'number', 'series', 'address',
        'month', 'note', 'isbn', 'chapter', 'pages'
    }

    # Fields for @techreport entries
    # All standard techreport fields: https://www.bibtex.com/e/techreport/
    techreport_fields = {
        'author',       # required
        'title',        # required
        'institution',  # required
        'year',         # required
        #'type',         # optional: type of report (e.g. "Research Report")
        #'number',       # optional: report number
        #'address',      # optional: institution address
        #'month',        # optional
        #'note',         # optional
        #'url',          # optional
        #'doi',          # optional
    }

    book_like_types = {'book', 'inbook', 'incollection', 'proceedings'}

    with open(input_file, 'r', encoding='utf-8') as f:
        bibtex_str = f.read()

    bib_database = bibtexparser.loads(bibtex_str)

    for entry in bib_database.entries:
        entry_type = entry.get('ENTRYTYPE', '').lower()

        if entry_type == 'article':
            allowed_fields = general_fields | article_fields

        elif entry_type == 'inproceedings':
            allowed_fields = general_fields | inproceedings_fields

        elif entry_type in book_like_types:
            allowed_fields = book_fields

        else:
            # Default fallback for other entry types
            allowed_fields = general_fields

        fields_to_remove = [
            key for key in entry.keys()
            if key not in ('ID', 'ENTRYTYPE') and key.lower() not in allowed_fields
        ]

        for field in fields_to_remove:
            del entry[field]

    writer = BibTexWriter()
    writer.indent = '  '

    with open(output_file, 'w', encoding='utf-8') as f:
        f.write(writer.write(bib_database))

    print(f"Filtered BibTeX file saved to {output_file}")


if __name__ == "__main__":
    input_path = "references.bib"
    output_path = "references_filtered.bib"
    filter_bibtex_fields(input_path, output_path)