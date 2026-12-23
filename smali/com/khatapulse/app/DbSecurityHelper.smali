.class public final Lcom/khatapulse/app/DbSecurityHelper;
.super Ljava/lang/Object;
.source "DbSecurityHelper.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static escapeSqlLike(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 14
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 15
    :cond_5
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "%"

    const-string v1, "\\%"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "_"

    const-string v1, "\\_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getOrInsertCustomer(Landroid/database/sqlite/SQLiteDatabase;Landroid/content/ContentValues;)J
    .registers 4

    .line 43
    const-string v0, "name_lower"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 44
    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_30

    .line 45
    const-string v1, "SELECT id FROM customers WHERE name_lower = ?"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 47
    :try_start_18
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 48
    const/4 p0, 0x0

    invoke-interface {v0, p0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p0
    :try_end_23
    .catchall {:try_start_18 .. :try_end_23} :catchall_2b

    .line 51
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 48
    return-wide p0

    .line 51
    :cond_27
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 52
    goto :goto_30

    .line 51
    :catchall_2b
    move-exception p0

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 52
    throw p0

    .line 54
    :cond_30
    :goto_30
    const-string v0, "customers"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static newUsDecimalFormat()Ljava/text/DecimalFormat;
    .registers 3

    .line 58
    new-instance v0, Ljava/text/DecimalFormat;

    new-instance v1, Ljava/text/DecimalFormatSymbols;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2}, Ljava/text/DecimalFormatSymbols;-><init>(Ljava/util/Locale;)V

    const-string v2, "0.##"

    invoke-direct {v0, v2, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;Ljava/text/DecimalFormatSymbols;)V

    return-object v0
.end method

.method public static normalizeTxType(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 34
    const-string v0, "GAVE"

    if-nez p0, :cond_5

    return-object v0

    .line 35
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 36
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    const-string v1, "RECEIVED"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_1f

    .line 39
    :cond_1e
    return-object v0

    .line 37
    :cond_1f
    :goto_1f
    return-object p0
.end method

.method public static sanitizeCsvCell(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 19
    const-string v0, "\"\""

    if-nez p0, :cond_5

    return-object v0

    .line 20
    :cond_5
    nop

    .line 21
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_53

    .line 22
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 23
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 24
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_20

    :cond_1c
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 25
    :goto_20
    const/16 v3, 0x3d

    if-eq v2, v3, :cond_40

    const/16 v4, 0x2b

    if-eq v2, v4, :cond_40

    const/16 v5, 0x2d

    if-eq v2, v5, :cond_40

    const/16 v6, 0x40

    if-eq v2, v6, :cond_40

    const/16 v7, 0x9

    if-eq v2, v7, :cond_40

    const/16 v7, 0xd

    if-eq v2, v7, :cond_40

    if-eq v1, v3, :cond_40

    if-eq v1, v4, :cond_40

    if-eq v1, v5, :cond_40

    if-ne v1, v6, :cond_53

    .line 27
    :cond_40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 30
    :cond_53
    const-string v1, "\""

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
