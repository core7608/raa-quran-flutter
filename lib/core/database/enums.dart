/// Shared enums stored in the local database.
///
/// Drift stores enums as text (their stable names), so reordering values is
/// safe. Never rename a value without a migration.
library;

/// How the user identifies. Optional by design.
enum Gender { male, female, preferNotToSay }

/// What a stored reference points at. RAA content ranges from Quran verses
/// to whole books, so references are polymorphic: a kind plus a stable id.
enum ContentKind {
  /// A single ayah, id like `2:255` (surah:ayah).
  quranAyah,

  /// A whole surah, id like `2`.
  quranSurah,

  /// A book in the library, id from the book catalog.
  book,

  /// Anything else that is addressed by a stable string id.
  other,
}

/// The kind of resource a download row tracks.
enum DownloadResourceType {
  quranPage,
  quranAudio,
  translation,
  tafsir,
  book,
}

/// Lifecycle of a downloaded resource.
enum DownloadState { queued, downloading, completed, failed, cancelled }
