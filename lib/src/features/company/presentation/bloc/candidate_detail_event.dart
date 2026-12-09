sealed class CandidateDetailEvent {
  const CandidateDetailEvent();
}

class CandidateDetailFetchRequested extends CandidateDetailEvent {
  const CandidateDetailFetchRequested();
}

class CandidateDetailContactRequestSent extends CandidateDetailEvent {
  const CandidateDetailContactRequestSent();
}

class CandidateDetailBookmarkToggled extends CandidateDetailEvent {
  const CandidateDetailBookmarkToggled();
}

class CandidateDetailBookmarkSynced extends CandidateDetailEvent {
  const CandidateDetailBookmarkSynced(this.isSaved);
  final bool isSaved;
}
