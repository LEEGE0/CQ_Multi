package kr.cq.common.quiz;

public final class QuizGate {
    public static final long DECISION_BUDGET_MS = 9000;
    public static final long CONFIRM_RETRY_MS = 1800;
    public static final long MAX_FRAME_AGE_MS = 1200;
    public static final long MAX_VOTE_GAP_MS = 4000;
    private boolean blocking;
    private int candidate;
    private boolean confirmDelivered;
    private boolean confirmPending;
    private int confirmVotes;
    private int missing;
    private boolean pending;
    private long replayCount;
    private boolean replayPending;
    private boolean resultSeen;
    private boolean sent;
    private long targetHash;
    private int votes;
    private long firstConfirm = -1;
    private long lastConfirmVote = -1;
    private long confirmRequested = -1;
    private long lastConfirm = -1;
    private long questionSince = -1;
    private long lastReplay = -1;
    private long replayRequested = -1;
    private long lastFrame = -1;
    private long lastVote = -1;
    private long firstVote = -1;
    private long missingSince = -1;

    public static final class Decision {
        public final int answerRank;
        public final boolean blockNormal;
        public final boolean confirm;
        public final boolean replay;
        public final boolean resumed;
        public final String status;
        public final int x;
        public final int y;

        private Decision(boolean z, boolean z2, int i, String str) {
            this(z, z2, i, str, false);
        }

        private Decision(boolean z, boolean z2, int i, String str, boolean z3) {
            this(z, z2, i, str, z3, false);
        }

        private Decision(boolean z, boolean z2, int i, String str, boolean z3, boolean z4) {
            int i2;
            this.blockNormal = z;
            this.resumed = z2;
            this.answerRank = i;
            this.replay = z3;
            this.confirm = z4;
            int i3 = 0;
            if (z4) {
                i2 = 384;
            } else if (z3) {
                i2 = 590;
            } else {
                i2 = i == 0 ? 0 : new int[]{0, 162, 260, 357, 455}[i];
            }
            this.x = i2;
            if (z4) {
                i3 = 350;
            } else if (z3 || i > 0) {
                i3 = 368;
            }
            this.y = i3;
            this.status = str;
        }
    }

    public boolean isBlocking() {
        return this.blocking;
    }

    public boolean answerPending(int i) {
        return this.pending && this.votes > 0 && this.candidate == i;
    }

    public void deferAction() {
        this.pending = false;
        this.replayPending = false;
        this.confirmPending = false;
    }

    public void onDetected() {
        this.blocking = true;
    }

    /** Starts only the recovery timer; old observations cannot supply an answer or touch. */
    public void onDetected(long capturedAt) {
        this.blocking = true;
        if (this.questionSince < 0 && capturedAt >= 0) this.questionSince = capturedAt;
    }

    public void reset() {
        this.resultSeen = false;
        this.confirmPending = false;
        this.confirmDelivered = false;
        clearConfirmVotes();
        this.confirmRequested = -1L;
        this.lastConfirm = -1L;
        this.replayPending = false;
        this.replayCount = 0L;
        this.questionSince = -1L;
        this.lastReplay = -1L;
        this.replayRequested = -1L;
        this.blocking = false;
        this.sent = false;
        this.pending = false;
        this.candidate = 0;
        this.votes = 0;
        this.missing = 0;
        this.lastFrame = -1L;
        this.lastVote = -1L;
        this.firstVote = -1L;
        this.missingSince = -1L;
        this.targetHash = 0L;
    }

    public void suspend() {
        clearVotes();
        clearConfirmVotes();
        this.missing = 0;
        this.missingSince = -1L;
        this.lastFrame = -1L;
    }

    public void confirmSent(boolean z, long j) {
        if (this.confirmPending) {
            this.confirmPending = false;
            this.confirmDelivered = z;
            this.lastConfirm = Math.max(this.confirmRequested, j);
            clearConfirmVotes();
        }
    }

    public void answerSent(boolean z) {
        if (this.pending) {
            this.sent = z && this.votes > 0;
            this.pending = false;
        }
    }

    public void replaySent(boolean z) {
        if (z && this.replayPending) {
            this.replayCount++;
        }
        this.replayPending = false;
        this.lastReplay = this.replayRequested;
    }

    private Decision waiting(long j, String str) {
        long jMax = Math.max(this.questionSince, this.lastReplay);
        if (jMax >= 0 && j - jMax >= DECISION_BUDGET_MS) {
            this.replayPending = true;
            this.replayRequested = j;
            return new Decision(true, false, 0, "퀴즈 · 다시 보기 " + (this.replayCount + 1), true);
        }
        return new Decision(true, false, 0, str);
    }

    private void clearVotes() {
        this.candidate = 0;
        this.votes = 0;
        this.lastVote = -1L;
        this.firstVote = -1L;
    }

    private void clearConfirmVotes() {
        this.confirmVotes = 0;
        this.firstConfirm = -1L;
        this.lastConfirmVote = -1L;
    }

    public Decision step(QuizVision.Observation observation, long j, long j2, boolean z) {
        if (!z) {
            suspend();
            return new Decision(true, false, 0, "일시정지 · 게임 화면 대기");
        }
        if (observation == null || j > j2 || j2 - j > MAX_FRAME_AGE_MS) {
            clearVotes();
            clearConfirmVotes();
            return new Decision(true, false, 0, "최신 화면 대기");
        }
        if (j <= this.lastFrame) {
            return new Decision(true, false, 0, "새 화면 대기");
        }
        if (this.lastFrame >= 0 && j - this.lastFrame > MAX_VOTE_GAP_MS) {
            clearVotes();
            clearConfirmVotes();
            this.missing = 0;
            this.missingSince = -1L;
        }
        this.lastFrame = j;
        if (observation.present) {
            this.blocking = true;
            this.missing = 0;
            this.missingSince = -1L;
            if (this.questionSince < 0) {
                this.questionSince = j;
            }
            if (observation.result) {
                this.resultSeen = true;
            }
            if (this.resultSeen) {
                clearVotes();
                if (!observation.result || !observation.confirm) {
                    clearConfirmVotes();
                    return new Decision(true, false, 0, "퀴즈 결과 · 확인 버튼 대기");
                }
                if (this.lastConfirmVote < 0 || j - this.lastConfirmVote >= 180) {
                    if (this.confirmVotes == 0) {
                        this.firstConfirm = j;
                    }
                    this.lastConfirmVote = j;
                    this.confirmVotes++;
                }
                if (this.confirmPending || this.pending || this.replayPending) {
                    return new Decision(true, false, 0, "퀴즈 결과 · 터치 완료 대기");
                }
                if (this.lastConfirm >= 0 && j - this.lastConfirm < CONFIRM_RETRY_MS) {
                    return new Decision(true, false, 0, this.confirmDelivered ? "퀴즈 확인 입력 · 닫힘 대기" : "퀴즈 확인 · 재시도 대기");
                }
                if (this.confirmVotes >= 2 && j - this.firstConfirm >= 180) {
                    this.confirmPending = true;
                    this.confirmRequested = j;
                    return new Decision(true, false, 0, "퀴즈 성공 · 확인 입력", false, true);
                }
                return new Decision(true, false, 0, "퀴즈 성공 · 확인 버튼 재확인");
            }
            if (this.sent || this.pending) {
                return new Decision(true, false, 0, "퀴즈 답 입력 · 결과 대기");
            }
            if (observation.rank > 0 && this.votes == 0) {
                this.candidate = observation.rank;
                this.targetHash = observation.targetHash;
                this.votes = 1;
                this.firstVote = j;
                this.lastVote = j;
            }
            if (this.replayPending) {
                return new Decision(true, false, 0, "퀴즈 · 다시 보기 입력 완료 대기");
            }
            if (this.votes <= 0) {
                return waiting(j, "퀴즈 · " + observation.reason);
            }
            this.pending = true;
            return new Decision(true, false, this.candidate, "퀴즈 · " + this.candidate + "등 입력");
        }
        clearConfirmVotes();
        if (!this.blocking) {
            return new Decision(false, false, 0, "");
        }
        int i = this.missing;
        this.missing = i + 1;
        if (i == 0) {
            this.missingSince = j;
        }
        if (!this.confirmPending && this.missing >= 3 && j - this.missingSince >= 600) {
            reset();
            this.lastFrame = j;
            return new Decision(false, true, 0, "퀴즈 종료 · 재개");
        }
        return new Decision(true, false, 0, "퀴즈 창 닫힘 확인");
    }
}
