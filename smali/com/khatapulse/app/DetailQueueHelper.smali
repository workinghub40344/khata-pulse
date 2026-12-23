.class public final Lcom/khatapulse/app/DetailQueueHelper;
.super Ljava/lang/Object;
.source "DetailQueueHelper.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static handleParsedEntries(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/db/DatabaseHelper;Lcom/khatapulse/app/PrefsManager;Lcom/khatapulse/app/model/ParsedVoiceResult;)V
    .registers 24

    .line 17
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    iget-object v2, v1, Lcom/khatapulse/app/model/ParsedVoiceResult;->entries:Ljava/util/List;

    .line 18
    if-eqz v2, :cond_89

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_10

    goto/16 :goto_89

    .line 19
    :cond_10
    iget-object v1, v1, Lcom/khatapulse/app/model/ParsedVoiceResult;->spokenTranscript:Ljava/lang/String;

    .line 20
    invoke-virtual/range {p2 .. p2}, Lcom/khatapulse/app/PrefsManager;->isConfirmBeforeSave()Z

    move-result v3

    const/4 v14, 0x0

    if-nez v3, :cond_83

    .line 21
    nop

    .line 22
    const-wide/16 v3, -0x1

    move-wide v12, v3

    move v3, v14

    :goto_1e
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const-wide/16 v15, 0x0

    if-ge v3, v4, :cond_4e

    .line 23
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;

    .line 24
    iget-object v5, v4, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->personName:Ljava/lang/String;

    iget-object v6, v4, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->direction:Ljava/lang/String;

    iget-wide v7, v4, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->amount:D

    iget-object v9, v4, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->reason:Ljava/lang/String;

    iget-wide v10, v4, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->entryTimestamp:J

    const-string v17, "VOICE"

    move-object/from16 v4, p1

    move-wide/from16 v18, v12

    move-object/from16 v12, v17

    move-object v13, v1

    invoke-virtual/range {v4 .. v13}, Lcom/khatapulse/app/db/DatabaseHelper;->addTransaction(Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;JLjava/lang/String;Ljava/lang/String;)J

    move-result-wide v4

    .line 27
    cmp-long v6, v4, v15

    if-lez v6, :cond_49

    move-wide v12, v4

    goto :goto_4b

    :cond_49
    move-wide/from16 v12, v18

    .line 22
    :goto_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    .line 29
    :cond_4e
    move-wide/from16 v18, v12

    cmp-long v1, v12, v15

    if-lez v1, :cond_57

    .line 30
    invoke-static {v0, v12, v13}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1702(Lcom/khatapulse/app/CustomerDetailActivity;J)J

    .line 32
    :cond_57
    invoke-static/range {p0 .. p0}, Lcom/khatapulse/app/CustomerDetailActivity;->access$1600(Lcom/khatapulse/app/CustomerDetailActivity;)V

    .line 33
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_79

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " entries save ho gayi!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7b

    :cond_79
    const-string v1, "Entry save ho gayi!"

    .line 34
    :goto_7b
    invoke-static {v0, v1, v14}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 35
    return-void

    .line 37
    :cond_83
    move-object/from16 v3, p1

    invoke-static {v0, v3, v2, v14, v1}, Lcom/khatapulse/app/DetailQueueHelper;->showQueuedConfirmation(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/db/DatabaseHelper;Ljava/util/List;ILjava/lang/String;)V

    .line 38
    return-void

    .line 18
    :cond_89
    :goto_89
    return-void
.end method

.method static showQueuedConfirmation(Lcom/khatapulse/app/CustomerDetailActivity;Lcom/khatapulse/app/db/DatabaseHelper;Ljava/util/List;ILjava/lang/String;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/khatapulse/app/CustomerDetailActivity;",
            "Lcom/khatapulse/app/db/DatabaseHelper;",
            "Ljava/util/List<",
            "Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 46
    move/from16 v5, p3

    if-eqz p2, :cond_72

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v0

    if-lt v5, v0, :cond_c

    goto/16 :goto_72

    .line 47
    :cond_c
    invoke-interface/range {p2 .. p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;

    .line 48
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_44

    .line 49
    add-int/lit8 v1, v5, 0x1

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Entry Confirm Karein ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    goto :goto_47

    .line 50
    :cond_44
    const-string v1, "Entry Confirm Karein"

    move-object v6, v1

    .line 51
    :goto_47
    iget-object v7, v0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->personName:Ljava/lang/String;

    const/4 v8, 0x0

    iget-object v9, v0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->direction:Ljava/lang/String;

    iget-wide v10, v0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->amount:D

    iget-object v12, v0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->reason:Ljava/lang/String;

    iget-wide v13, v0, Lcom/khatapulse/app/model/ParsedVoiceResult$EntryItem;->entryTimestamp:J

    new-instance v15, Lcom/khatapulse/app/DetailQueueHelper$1;

    move-object v0, v15

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    move-object/from16 v3, p0

    move-object/from16 v4, p2

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/khatapulse/app/DetailQueueHelper$1;-><init>(Lcom/khatapulse/app/db/DatabaseHelper;Ljava/lang/String;Lcom/khatapulse/app/CustomerDetailActivity;Ljava/util/List;I)V

    move-object/from16 v2, p0

    move-object v3, v6

    move-object v4, v7

    move v5, v8

    move-object v6, v9

    move-wide v7, v10

    move-object v9, v12

    move-wide v10, v13

    move-object/from16 v12, p4

    move-object v13, v15

    invoke-static/range {v2 .. v13}, Lcom/khatapulse/app/ui/EntryDialogHelper;->showEntryDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;DLjava/lang/String;JLjava/lang/String;Lcom/khatapulse/app/ui/EntryDialogHelper$OnEntrySavedListener;)V

    .line 73
    return-void

    .line 46
    :cond_72
    :goto_72
    return-void
.end method
