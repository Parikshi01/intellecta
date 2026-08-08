import '../models/paper_model.dart';

class DummyPapers {
  DummyPapers._();

  static const paper = PaperModel(
    id: 'paper1',
    title: 'Surface-Code Error Correction Below Threshold at 105 Qubits',
    authors: ['E. Voss', 'T. Lindqvist', 'H. Amari', 'R. Okonkwo'],
    venue: 'Nature Physics',
    year: '2026',
    field: 'Quantum',
    citations: 34,
    pdfPreviewUrl: 'assets/images/paper_preview.png',
    abstractText:
        'We demonstrate a superconducting surface-code architecture achieving a logical error rate that decreases with increasing code distance, crossing the fault-tolerance threshold for the first time at 105 physical qubits. Our results indicate a path toward scalable, fault-tolerant quantum computation using near-term hardware, with a measured suppression factor of 2.3x per distance increment across five code distances (d=3 to d=11). We further characterize correlated error sources including cosmic-ray-induced bursts and propose leakage-aware decoding strategies that maintain performance under realistic noise conditions.',
  );

  static const relatedPapers = <PaperModel>[
    PaperModel(
      id: 'paper2',
      title: 'Leakage-Aware Decoding for Superconducting Qubits',
      authors: ['H. Amari', 'S. Fujimoto'],
      venue: 'PRX Quantum',
      year: '2025',
      field: 'Quantum',
      citations: 61,
      pdfPreviewUrl: '',
      abstractText: '',
    ),
    PaperModel(
      id: 'paper3',
      title: 'Scalable Cryogenic Control Electronics for 1000-Qubit Systems',
      authors: ['R. Okonkwo', 'M. Delacroix'],
      venue: 'IEEE Quantum Engineering',
      year: '2025',
      field: 'Quantum',
      citations: 22,
      pdfPreviewUrl: '',
      abstractText: '',
    ),
  ];
}
