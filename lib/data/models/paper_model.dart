class PaperModel {
  final String id;
  final String title;
  final List<String> authors;
  final String venue; // journal/conference
  final String year;
  final String abstractText;
  final int citations;
  final String field;
  final String pdfPreviewUrl;

  const PaperModel({
    required this.id,
    required this.title,
    required this.authors,
    required this.venue,
    required this.year,
    required this.abstractText,
    this.citations = 0,
    required this.field,
    required this.pdfPreviewUrl,
  });
}
