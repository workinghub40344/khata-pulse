.class public final Lcom/khatapulse/app/tts/HindiNumberConverter;
.super Ljava/lang/Object;
.source "HindiNumberConverter.java"


# static fields
.field private static final ZERO_TO_99:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 101

    .line 9
    const-string v99, "\u0905\u091f\u094d\u0920\u093e\u0928\u0935\u0947"

    const-string v100, "\u0928\u093f\u0928\u094d\u092f\u093e\u0928\u0935\u0947"

    const-string v1, "\u0936\u0942\u0928\u094d\u092f"

    const-string v2, "\u090f\u0915"

    const-string v3, "\u0926\u094b"

    const-string v4, "\u0924\u0940\u0928"

    const-string v5, "\u091a\u093e\u0930"

    const-string v6, "\u092a\u093e\u0901\u091a"

    const-string v7, "\u091b\u0939"

    const-string v8, "\u0938\u093e\u0924"

    const-string v9, "\u0906\u0920"

    const-string v10, "\u0928\u094c"

    const-string v11, "\u0926\u0938"

    const-string v12, "\u0917\u094d\u092f\u093e\u0930\u0939"

    const-string v13, "\u092c\u093e\u0930\u0939"

    const-string v14, "\u0924\u0947\u0930\u0939"

    const-string v15, "\u091a\u094c\u0926\u0939"

    const-string v16, "\u092a\u0902\u0926\u094d\u0930\u0939"

    const-string v17, "\u0938\u094b\u0932\u0939"

    const-string v18, "\u0938\u0924\u094d\u0930\u0939"

    const-string v19, "\u0905\u0920\u093e\u0930\u0939"

    const-string v20, "\u0909\u0928\u094d\u0928\u0940\u0938"

    const-string v21, "\u092c\u0940\u0938"

    const-string v22, "\u0907\u0915\u094d\u0915\u0940\u0938"

    const-string v23, "\u092c\u093e\u0908\u0938"

    const-string v24, "\u0924\u0947\u0908\u0938"

    const-string v25, "\u091a\u094c\u092c\u0940\u0938"

    const-string v26, "\u092a\u091a\u094d\u091a\u0940\u0938"

    const-string v27, "\u091b\u092c\u094d\u092c\u0940\u0938"

    const-string v28, "\u0938\u0924\u094d\u0924\u093e\u0908\u0938"

    const-string v29, "\u0905\u091f\u094d\u0920\u093e\u0908\u0938"

    const-string v30, "\u0909\u0928\u0924\u0940\u0938"

    const-string v31, "\u0924\u0940\u0938"

    const-string v32, "\u0907\u0915\u0924\u0940\u0938"

    const-string v33, "\u092c\u0924\u094d\u0924\u0940\u0938"

    const-string v34, "\u0924\u0948\u0902\u0924\u0940\u0938"

    const-string v35, "\u091a\u094c\u0902\u0924\u0940\u0938"

    const-string v36, "\u092a\u0948\u0902\u0924\u0940\u0938"

    const-string v37, "\u091b\u0924\u094d\u0924\u0940\u0938"

    const-string v38, "\u0938\u0948\u0902\u0924\u0940\u0938"

    const-string v39, "\u0905\u0921\u093c\u0924\u0940\u0938"

    const-string v40, "\u0909\u0928\u0924\u093e\u0932\u0940\u0938"

    const-string v41, "\u091a\u093e\u0932\u0940\u0938"

    const-string v42, "\u0907\u0915\u0924\u093e\u0932\u0940\u0938"

    const-string v43, "\u092c\u092f\u093e\u0932\u0940\u0938"

    const-string v44, "\u0924\u0948\u0902\u0924\u093e\u0932\u0940\u0938"

    const-string v45, "\u091a\u0935\u093e\u0932\u0940\u0938"

    const-string v46, "\u092a\u0948\u0902\u0924\u093e\u0932\u0940\u0938"

    const-string v47, "\u091b\u093f\u092f\u093e\u0932\u0940\u0938"

    const-string v48, "\u0938\u0948\u0902\u0924\u093e\u0932\u0940\u0938"

    const-string v49, "\u0905\u0921\u093c\u0924\u093e\u0932\u0940\u0938"

    const-string v50, "\u0909\u0928\u091a\u093e\u0938"

    const-string v51, "\u092a\u091a\u093e\u0938"

    const-string v52, "\u0907\u0915\u094d\u092f\u093e\u0935\u0928"

    const-string v53, "\u092c\u093e\u0935\u0928"

    const-string v54, "\u0924\u093f\u0930\u092a\u0928"

    const-string v55, "\u091a\u094c\u0935\u0928"

    const-string v56, "\u092a\u091a\u092a\u0928"

    const-string v57, "\u091b\u092a\u094d\u092a\u0928"

    const-string v58, "\u0938\u0924\u094d\u0924\u093e\u0935\u0928"

    const-string v59, "\u0905\u091f\u094d\u0920\u093e\u0935\u0928"

    const-string v60, "\u0909\u0928\u0938\u0920"

    const-string v61, "\u0938\u093e\u0920"

    const-string v62, "\u0907\u0915\u0938\u0920"

    const-string v63, "\u092c\u093e\u0938\u0920"

    const-string v64, "\u0924\u093f\u0930\u0938\u0920"

    const-string v65, "\u091a\u094c\u0902\u0938\u0920"

    const-string v66, "\u092a\u0948\u0902\u0938\u0920"

    const-string v67, "\u091b\u093f\u092f\u093e\u0938\u0920"

    const-string v68, "\u0938\u0921\u093c\u0938\u0920"

    const-string v69, "\u0905\u0921\u093c\u0938\u0920"

    const-string v70, "\u0909\u0928\u0939\u0924\u094d\u0924\u0930"

    const-string v71, "\u0938\u0924\u094d\u0924\u0930"

    const-string v72, "\u0907\u0915\u0939\u0924\u094d\u0924\u0930"

    const-string v73, "\u092c\u0939\u0924\u094d\u0924\u0930"

    const-string v74, "\u0924\u093f\u0939\u0924\u094d\u0924\u0930"

    const-string v75, "\u091a\u094c\u0939\u0924\u094d\u0924\u0930"

    const-string v76, "\u092a\u091a\u0939\u0924\u094d\u0924\u0930"

    const-string v77, "\u091b\u093f\u0939\u0924\u094d\u0924\u0930"

    const-string v78, "\u0938\u0924\u0939\u0924\u094d\u0924\u0930"

    const-string v79, "\u0905\u0920\u0939\u0924\u094d\u0924\u0930"

    const-string v80, "\u0909\u0928\u093e\u0938\u0940"

    const-string v81, "\u0905\u0938\u094d\u0938\u0940"

    const-string v82, "\u0907\u0915\u094d\u092f\u093e\u0938\u0940"

    const-string v83, "\u092c\u092f\u093e\u0938\u0940"

    const-string v84, "\u0924\u093f\u0930\u093e\u0938\u0940"

    const-string v85, "\u091a\u094c\u0930\u093e\u0938\u0940"

    const-string v86, "\u092a\u091a\u093e\u0938\u0940"

    const-string v87, "\u091b\u093f\u092f\u093e\u0938\u0940"

    const-string v88, "\u0938\u0924\u094d\u0924\u093e\u0938\u0940"

    const-string v89, "\u0905\u091f\u094d\u0920\u093e\u0938\u0940"

    const-string v90, "\u0928\u0935\u093e\u0938\u0940"

    const-string v91, "\u0928\u092c\u094d\u092c\u0947"

    const-string v92, "\u0907\u0915\u094d\u092f\u093e\u0928\u0935\u0947"

    const-string v93, "\u092c\u093e\u0928\u0935\u0947"

    const-string v94, "\u0924\u093f\u0930\u093e\u0928\u0935\u0947"

    const-string v95, "\u091a\u094c\u0930\u093e\u0928\u0935\u0947"

    const-string v96, "\u092a\u091a\u093e\u0928\u0935\u0947"

    const-string v97, "\u091b\u093f\u092f\u093e\u0928\u0935\u0947"

    const-string v98, "\u0938\u0924\u094d\u0924\u093e\u0928\u0935\u0947"

    filled-new-array/range {v1 .. v100}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/khatapulse/app/tts/HindiNumberConverter;->ZERO_TO_99:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method public static formatRupeesInHindi(D)Ljava/lang/String;
    .locals 5

    .line 68
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    .line 69
    const-wide/16 v0, 0x64

    div-long v2, p0, v0

    .line 70
    rem-long/2addr p0, v0

    .line 72
    const-wide/16 v0, 0x0

    cmp-long v4, p0, v0

    if-nez v4, :cond_0

    .line 73
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v3}, Lcom/khatapulse/app/tts/HindiNumberConverter;->toWords(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0930\u0941\u092a\u092f\u0947"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 75
    :cond_0
    cmp-long v0, v2, v0

    const-string v1, " \u092a\u0948\u0938\u0947"

    if-nez v0, :cond_1

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, p1}, Lcom/khatapulse/app/tts/HindiNumberConverter;->toWords(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 78
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v3}, Lcom/khatapulse/app/tts/HindiNumberConverter;->toWords(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u0930\u0941\u092a\u092f\u0947 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0, p1}, Lcom/khatapulse/app/tts/HindiNumberConverter;->toWords(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toWords(J)Ljava/lang/String;
    .locals 13

    .line 27
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 28
    neg-long p0, p0

    invoke-static {p0, p1}, Lcom/khatapulse/app/tts/HindiNumberConverter;->toWords(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 30
    :cond_0
    const-wide/16 v2, 0x64

    cmp-long v4, p0, v2

    if-gez v4, :cond_1

    .line 31
    sget-object v0, Lcom/khatapulse/app/tts/HindiNumberConverter;->ZERO_TO_99:[Ljava/lang/String;

    long-to-int p0, p0

    aget-object p0, v0, p0

    return-object p0

    .line 34
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 35
    const-wide/32 v5, 0x989680

    div-long v7, p0, v5

    .line 36
    rem-long/2addr p0, v5

    .line 37
    const-wide/32 v5, 0x186a0

    div-long v9, p0, v5

    .line 38
    rem-long/2addr p0, v5

    .line 39
    const-wide/16 v5, 0x3e8

    div-long v11, p0, v5

    .line 40
    rem-long/2addr p0, v5

    .line 41
    div-long v5, p0, v2

    .line 42
    rem-long/2addr p0, v2

    .line 44
    cmp-long v2, v7, v0

    if-lez v2, :cond_2

    .line 45
    invoke-static {v7, v8}, Lcom/khatapulse/app/tts/HindiNumberConverter;->toWords(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u0915\u0930\u094b\u0921\u093c"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    :cond_2
    cmp-long v2, v9, v0

    const/16 v3, 0x20

    if-lez v2, :cond_4

    .line 48
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 49
    :cond_3
    invoke-static {v9, v10}, Lcom/khatapulse/app/tts/HindiNumberConverter;->toWords(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " \u0932\u093e\u0916"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    :cond_4
    cmp-long v2, v11, v0

    if-lez v2, :cond_6

    .line 52
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_5

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 53
    :cond_5
    invoke-static {v11, v12}, Lcom/khatapulse/app/tts/HindiNumberConverter;->toWords(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " \u0939\u091c\u093c\u093e\u0930"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    :cond_6
    cmp-long v2, v5, v0

    if-lez v2, :cond_8

    .line 56
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_7

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 57
    :cond_7
    sget-object v2, Lcom/khatapulse/app/tts/HindiNumberConverter;->ZERO_TO_99:[Ljava/lang/String;

    long-to-int v5, v5

    aget-object v2, v2, v5

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " \u0938\u094c"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    :cond_8
    cmp-long v0, p0, v0

    if-lez v0, :cond_a

    .line 60
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_9

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 61
    :cond_9
    sget-object v0, Lcom/khatapulse/app/tts/HindiNumberConverter;->ZERO_TO_99:[Ljava/lang/String;

    long-to-int p0, p0

    aget-object p0, v0, p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    :cond_a
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
