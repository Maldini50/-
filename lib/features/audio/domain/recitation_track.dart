class RecitationTrack {
  const RecitationTrack({required this.id, required this.title, required this.reciter, required this.durationLabel, required this.audioUrl});
  final String id;
  final String title;
  final String reciter;
  final String durationLabel;
  final String audioUrl;
}

const List<RecitationTrack> kRecitationTracks = [
  RecitationTrack(id: 'fatiha_alafasy', title: 'سورة الفاتحة', reciter: 'مشاري راشد العفاسي', durationLabel: '00:46', audioUrl: 'https://server8.mp3quran.net/afs/001.mp3'),
  RecitationTrack(id: 'ikhlas_alafasy', title: 'سورة الإخلاص', reciter: 'مشاري راشد العفاسي', durationLabel: '00:14', audioUrl: 'https://server8.mp3quran.net/afs/112.mp3'),
  RecitationTrack(id: 'falaq_alafasy', title: 'سورة الفلق', reciter: 'مشاري راشد العفاسي', durationLabel: '00:22', audioUrl: 'https://server8.mp3quran.net/afs/113.mp3'),
  RecitationTrack(id: 'nas_alafasy', title: 'سورة الناس', reciter: 'مشاري راشد العفاسي', durationLabel: '00:28', audioUrl: 'https://server8.mp3quran.net/afs/114.mp3'),
  RecitationTrack(id: 'mulk_husary', title: 'سورة الملك', reciter: 'محمود خليل الحصري', durationLabel: '08:15', audioUrl: 'https://server13.mp3quran.net/husr/067.mp3'),
];
