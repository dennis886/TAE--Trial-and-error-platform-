Class ProgressEntry {
  Final String id;
  Final String goalId;
  Final String phaseId;
  Final String actionTaken;
  Final String outcome;
  Final String lessonsLearned;
  Final int difficultyRating; // 1-5
  Final DateTime createdAt;

  ProgressEntry({
    Required this.id,
    Required this.goalId,
    Required this.phaseId,
    Required this.actionTaken,
    Required this.outcome,
    Required this.lessonsLearned,
    Required this.difficultyRating,
    Required this.createdAt,
  });
}
