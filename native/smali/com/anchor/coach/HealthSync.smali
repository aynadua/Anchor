.class final Lcom/anchor/coach/HealthSync;
.super Ljava/lang/Object;
.source "HealthSync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/anchor/coach/HealthSync$Conv;,
        Lcom/anchor/coach/HealthSync$Each;
    }
.end annotation


# static fields
.field static final PERMS:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smput(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 2

    invoke-static {p0, p1}, Lcom/anchor/coach/HealthSync;->put(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    .line 47
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.health.READ_STEPS"

    aput-object v2, v0, v1

    sput-object v0, Lcom/anchor/coach/HealthSync;->PERMS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static agg(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;Landroid/health/connect/datatypes/AggregationType;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Conv;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/health/connect/HealthConnectManager;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/time/LocalDateTime;",
            "Ljava/time/LocalDateTime;",
            "Landroid/health/connect/datatypes/AggregationType<",
            "TT;>;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/lang/Runnable;",
            "Lcom/anchor/coach/HealthSync$Conv;",
            ")V"
        }
    .end annotation

    .line 134
    invoke-virtual {p7}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 136
    :try_start_3
    new-instance p7, Landroid/health/connect/AggregateRecordsRequest$Builder;

    new-instance v0, Landroid/health/connect/LocalTimeRangeFilter$Builder;

    invoke-direct {v0}, Landroid/health/connect/LocalTimeRangeFilter$Builder;-><init>()V

    .line 137
    invoke-virtual {v0, p2}, Landroid/health/connect/LocalTimeRangeFilter$Builder;->setStartTime(Ljava/time/LocalDateTime;)Landroid/health/connect/LocalTimeRangeFilter$Builder;

    move-result-object p2

    invoke-virtual {p2, p3}, Landroid/health/connect/LocalTimeRangeFilter$Builder;->setEndTime(Ljava/time/LocalDateTime;)Landroid/health/connect/LocalTimeRangeFilter$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/health/connect/LocalTimeRangeFilter$Builder;->build()Landroid/health/connect/LocalTimeRangeFilter;

    move-result-object p2

    invoke-direct {p7, p2}, Landroid/health/connect/AggregateRecordsRequest$Builder;-><init>(Landroid/health/connect/TimeRangeFilter;)V

    invoke-virtual {p7, p4}, Landroid/health/connect/AggregateRecordsRequest$Builder;->addAggregationType(Landroid/health/connect/datatypes/AggregationType;)Landroid/health/connect/AggregateRecordsRequest$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/health/connect/AggregateRecordsRequest$Builder;->build()Landroid/health/connect/AggregateRecordsRequest;

    move-result-object p2

    const/4 p3, 0x1

    .line 138
    invoke-static {p3}, Ljava/time/Period;->ofDays(I)Ljava/time/Period;

    move-result-object p3

    new-instance p7, Lcom/anchor/coach/HealthSync$1;

    move-object v0, p7

    move-object v1, p4

    move-object v2, p6

    move-object v3, p5

    move-object v4, p9

    move-object v5, p8

    invoke-direct/range {v0 .. v5}, Lcom/anchor/coach/HealthSync$1;-><init>(Landroid/health/connect/datatypes/AggregationType;Lorg/json/JSONObject;Ljava/lang/String;Lcom/anchor/coach/HealthSync$Conv;Ljava/lang/Runnable;)V

    invoke-virtual {p0, p2, p3, p1, p7}, Landroid/health/connect/HealthConnectManager;->aggregateGroupByPeriod(Landroid/health/connect/AggregateRecordsRequest;Ljava/time/Period;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_35

    goto :goto_38

    .line 150
    :catchall_35
    invoke-interface {p8}, Ljava/lang/Runnable;->run()V

    :goto_38
    return-void
.end method

.method private static day(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/lang/String;
    .registers 2

    .line 179
    invoke-virtual {p0, p1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static has(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    .line 58
    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static hcm(Landroid/content/Context;)Landroid/health/connect/HealthConnectManager;
    .registers 3

    .line 54
    invoke-static {}, Lcom/anchor/coach/HealthSync;->supported()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 55
    :cond_8
    :try_start_8
    const-class v0, Landroid/health/connect/HealthConnectManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/health/connect/HealthConnectManager;
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_11

    return-object p0

    :catchall_11
    return-object v1
.end method

.method private static hm(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/lang/String;
    .registers 3

    .line 182
    invoke-virtual {p0, p1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p0

    .line 183
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/time/ZonedDateTime;->getHour()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Ljava/time/ZonedDateTime;->getMinute()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%02d:%02d"

    invoke-static {p1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$read$0(Ljava/util/concurrent/atomic/AtomicInteger;Lorg/json/JSONObject;Ljava/util/function/Consumer;)V
    .registers 3

    .line 83
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result p0

    if-nez p0, :cond_13

    monitor-enter p1

    :try_start_7
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    monitor-exit p1

    goto :goto_13

    :catchall_10
    move-exception p0

    monitor-exit p1
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_10

    throw p0

    :cond_13
    :goto_13
    return-void
.end method

.method static synthetic lambda$read$1(Ljava/lang/Object;)D
    .registers 3

    .line 86
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    long-to-double v0, v0

    return-wide v0
.end method

.method static synthetic lambda$read$2(Ljava/lang/Object;)D
    .registers 5

    .line 87
    check-cast p0, Landroid/health/connect/datatypes/units/Energy;

    invoke-virtual {p0}, Landroid/health/connect/datatypes/units/Energy;->getInCalories()D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method static synthetic lambda$read$3(Ljava/lang/Object;)D
    .registers 5

    .line 88
    check-cast p0, Landroid/health/connect/datatypes/units/Energy;

    invoke-virtual {p0}, Landroid/health/connect/datatypes/units/Energy;->getInCalories()D

    move-result-wide v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method static synthetic lambda$read$4(Ljava/time/ZoneId;Lorg/json/JSONObject;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_78

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/ExerciseSessionRecord;

    .line 93
    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/anchor/coach/HealthSync;->day(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v1

    .line 94
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 95
    const-string v3, "type"

    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getExerciseType()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 96
    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getEndTime()Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v3

    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v5

    sub-long/2addr v3, v5

    long-to-double v3, v3

    const-wide v5, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    const-string v5, "min"

    invoke-virtual {v2, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 97
    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v3

    invoke-static {v3, p0}, Lcom/anchor/coach/HealthSync;->hm(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "start"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 98
    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getTitle()Ljava/lang/CharSequence;

    move-result-object v3

    if-nez v3, :cond_5d

    const-string v0, ""

    goto :goto_65

    :cond_5d
    invoke-virtual {v0}, Landroid/health/connect/datatypes/ExerciseSessionRecord;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_65
    const-string v3, "title"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    invoke-static {p1, v1}, Lcom/anchor/coach/HealthSync;->put(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "sessions"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    :cond_78
    return-void
.end method

.method static synthetic lambda$read$5(Ljava/time/ZoneId;Lorg/json/JSONObject;Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 103
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_75

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/SleepSessionRecord;

    .line 104
    invoke-virtual {v0}, Landroid/health/connect/datatypes/SleepSessionRecord;->getEndTime()Ljava/time/Instant;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/anchor/coach/HealthSync;->day(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v1

    .line 105
    invoke-static {p1, v1}, Lcom/anchor/coach/HealthSync;->put(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 106
    invoke-virtual {v0}, Landroid/health/connect/datatypes/SleepSessionRecord;->getEndTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-virtual {v0}, Landroid/health/connect/datatypes/SleepSessionRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-double v2, v2

    const-wide v4, 0x414b774000000000L    # 3600000.0

    div-double/2addr v2, v4

    .line 107
    const-string v4, "sleep"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 108
    const-string v6, "hours"

    if-eqz v5, :cond_46

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    cmpl-double v5, v2, v7

    if-lez v5, :cond_4

    .line 109
    :cond_46
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    mul-double/2addr v2, v7

    .line 110
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    div-double/2addr v2, v7

    invoke-virtual {v5, v6, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 111
    invoke-virtual {v0}, Landroid/health/connect/datatypes/SleepSessionRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-static {v2, p0}, Lcom/anchor/coach/HealthSync;->hm(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "bed"

    invoke-virtual {v5, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 112
    invoke-virtual {v0}, Landroid/health/connect/datatypes/SleepSessionRecord;->getEndTime()Ljava/time/Instant;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/anchor/coach/HealthSync;->hm(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "wake"

    invoke-virtual {v5, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_4

    :cond_75
    return-void
.end method

.method static synthetic lambda$read$6(Lorg/json/JSONObject;Ljava/time/ZoneId;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 118
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/WeightRecord;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/WeightRecord;->getTime()Ljava/time/Instant;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/anchor/coach/HealthSync;->day(Ljava/time/Instant;Ljava/time/ZoneId;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/anchor/coach/HealthSync;->put(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0}, Landroid/health/connect/datatypes/WeightRecord;->getWeight()Landroid/health/connect/datatypes/units/Mass;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    move-result-wide v2

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-double v2, v2

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    div-double/2addr v2, v4

    const-string v0, "weight"

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_4

    :cond_35
    return-void
.end method

.method static synthetic lambda$read$7(Ljava/time/ZoneId;Lorg/json/JSONObject;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 121
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/datatypes/MenstruationPeriodRecord;

    .line 122
    invoke-virtual {v0}, Landroid/health/connect/datatypes/MenstruationPeriodRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v1

    invoke-virtual {v0}, Landroid/health/connect/datatypes/MenstruationPeriodRecord;->getEndTime()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v0

    .line 123
    :goto_28
    invoke-virtual {v1, v0}, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {v1}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/anchor/coach/HealthSync;->put(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "period"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-wide/16 v2, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v1

    goto :goto_28

    :cond_43
    return-void
.end method

.method static synthetic lambda$read$8(Lorg/json/JSONObject;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/StepsRecord;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/StepsRecord;->getStartTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/StepsRecord;->getEndTime()Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/StepsRecord;->getCount()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/health/connect/datatypes/StepsRecord;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v2

    invoke-virtual {v2}, Landroid/health/connect/datatypes/Metadata;->getDataOrigin()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v2

    invoke-virtual {v2}, Landroid/health/connect/datatypes/DataOrigin;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x3b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_9

    :cond_56
    const-string v1, "stepRecs"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method private static put(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 169
    monitor-enter p0

    .line 170
    :try_start_1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_19

    .line 172
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_1b

    .line 173
    :try_start_c
    const-string v1, "sessions"

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_19} :catch_19
    .catchall {:try_start_c .. :try_end_19} :catchall_1b

    .line 175
    :catch_19
    :cond_19
    :try_start_19
    monitor-exit p0

    return-object v0

    :catchall_1b
    move-exception p1

    .line 176
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_19 .. :try_end_1d} :catchall_1b

    throw p1
.end method

.method static read(Landroid/content/Context;ILjava/util/function/Consumer;)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 74
    invoke-static/range {p0 .. p0}, Lcom/anchor/coach/HealthSync;->hcm(Landroid/content/Context;)Landroid/health/connect/HealthConnectManager;

    move-result-object v11

    .line 75
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    if-nez v11, :cond_15

    .line 76
    const-string v0, "{}"

    invoke-interface {v1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 77
    :cond_15
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v13

    .line 78
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v14

    .line 79
    invoke-static {v14}, Ljava/time/LocalDate;->now(Ljava/time/ZoneId;)Ljava/time/LocalDate;

    move-result-object v2

    const/4 v3, 0x1

    add-int/lit8 v4, p1, -0x1

    int-to-long v4, v4

    .line 80
    invoke-virtual {v2, v4, v5}, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    move-result-object v15

    const-wide/16 v4, 0x1

    invoke-virtual {v2, v4, v5}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    move-result-object v10

    const-wide/16 v4, 0xc

    .line 81
    invoke-virtual {v15, v4, v5}, Ljava/time/LocalDateTime;->minusHours(J)Ljava/time/LocalDateTime;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/time/LocalDateTime;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object v9

    invoke-virtual {v10, v14}, Ljava/time/LocalDateTime;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object v8

    .line 82
    new-instance v7, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v7, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 83
    new-instance v6, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda0;

    invoke-direct {v6, v7, v12, v1}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;Lorg/json/JSONObject;Ljava/util/function/Consumer;)V

    .line 86
    const-string v1, "android.permission.health.READ_STEPS"

    invoke-static {v0, v1}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_85

    sget-object v5, Landroid/health/connect/datatypes/StepsRecord;->STEPS_COUNT_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    new-instance v16, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda1;

    invoke-direct/range {v16 .. v16}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda1;-><init>()V

    const-string v17, "steps"

    move-object v1, v11

    move-object v2, v13

    move-object v3, v15

    move-object v4, v10

    move-object/from16 v18, v6

    move-object/from16 v6, v17

    move-object/from16 v17, v7

    move-object v7, v12

    move-object/from16 v19, v14

    move-object v14, v8

    move-object/from16 v8, v17

    move-object/from16 p1, v14

    move-object v14, v9

    move-object/from16 v9, v18

    move-object/from16 v20, v10

    move-object/from16 v10, v16

    invoke-static/range {v1 .. v10}, Lcom/anchor/coach/HealthSync;->agg(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;Landroid/health/connect/datatypes/AggregationType;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Conv;)V

    goto :goto_90

    :cond_85
    move-object/from16 v18, v6

    move-object/from16 v17, v7

    move-object/from16 p1, v8

    move-object/from16 v20, v10

    move-object/from16 v19, v14

    move-object v14, v9

    .line 87
    :goto_90
    const-string v1, "android.permission.health.READ_ACTIVE_CALORIES_BURNED"

    invoke-static {v0, v1}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ae

    sget-object v5, Landroid/health/connect/datatypes/ActiveCaloriesBurnedRecord;->ACTIVE_CALORIES_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    new-instance v10, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda2;

    invoke-direct {v10}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda2;-><init>()V

    const-string v6, "activeKcal"

    move-object v1, v11

    move-object v2, v13

    move-object v3, v15

    move-object/from16 v4, v20

    move-object v7, v12

    move-object/from16 v8, v17

    move-object/from16 v9, v18

    invoke-static/range {v1 .. v10}, Lcom/anchor/coach/HealthSync;->agg(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;Landroid/health/connect/datatypes/AggregationType;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Conv;)V

    .line 88
    :cond_ae
    const-string v1, "android.permission.health.READ_TOTAL_CALORIES_BURNED"

    invoke-static {v0, v1}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_cc

    sget-object v5, Landroid/health/connect/datatypes/TotalCaloriesBurnedRecord;->ENERGY_TOTAL:Landroid/health/connect/datatypes/AggregationType;

    new-instance v10, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda3;

    invoke-direct {v10}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda3;-><init>()V

    const-string v6, "totalKcal"

    move-object v1, v11

    move-object v2, v13

    move-object v3, v15

    move-object/from16 v4, v20

    move-object v7, v12

    move-object/from16 v8, v17

    move-object/from16 v9, v18

    invoke-static/range {v1 .. v10}, Lcom/anchor/coach/HealthSync;->agg(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;Landroid/health/connect/datatypes/AggregationType;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Conv;)V

    .line 90
    :cond_cc
    new-instance v1, Landroid/health/connect/TimeInstantRangeFilter$Builder;

    invoke-direct {v1}, Landroid/health/connect/TimeInstantRangeFilter$Builder;-><init>()V

    invoke-virtual {v1, v14}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->setStartTime(Ljava/time/Instant;)Landroid/health/connect/TimeInstantRangeFilter$Builder;

    move-result-object v1

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->setEndTime(Ljava/time/Instant;)Landroid/health/connect/TimeInstantRangeFilter$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->build()Landroid/health/connect/TimeInstantRangeFilter;

    move-result-object v8

    .line 91
    const-string v1, "android.permission.health.READ_EXERCISE"

    invoke-static {v0, v1}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_fb

    const-class v3, Landroid/health/connect/datatypes/ExerciseSessionRecord;

    new-instance v7, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda4;

    move-object/from16 v9, v19

    invoke-direct {v7, v9, v12}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda4;-><init>(Ljava/time/ZoneId;Lorg/json/JSONObject;)V

    move-object v1, v11

    move-object v2, v13

    move-object v4, v8

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-static/range {v1 .. v7}, Lcom/anchor/coach/HealthSync;->records(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/lang/Class;Landroid/health/connect/TimeInstantRangeFilter;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Each;)V

    goto :goto_fd

    :cond_fb
    move-object/from16 v9, v19

    .line 102
    :goto_fd
    const-string v1, "android.permission.health.READ_SLEEP"

    invoke-static {v0, v1}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_116

    const-class v3, Landroid/health/connect/datatypes/SleepSessionRecord;

    new-instance v7, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda5;

    invoke-direct {v7, v9, v12}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda5;-><init>(Ljava/time/ZoneId;Lorg/json/JSONObject;)V

    move-object v1, v11

    move-object v2, v13

    move-object v4, v8

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-static/range {v1 .. v7}, Lcom/anchor/coach/HealthSync;->records(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/lang/Class;Landroid/health/connect/TimeInstantRangeFilter;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Each;)V

    .line 117
    :cond_116
    const-string v1, "android.permission.health.READ_WEIGHT"

    invoke-static {v0, v1}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12f

    const-class v3, Landroid/health/connect/datatypes/WeightRecord;

    new-instance v7, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda6;

    invoke-direct {v7, v12, v9}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda6;-><init>(Lorg/json/JSONObject;Ljava/time/ZoneId;)V

    move-object v1, v11

    move-object v2, v13

    move-object v4, v8

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    invoke-static/range {v1 .. v7}, Lcom/anchor/coach/HealthSync;->records(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/lang/Class;Landroid/health/connect/TimeInstantRangeFilter;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Each;)V

    .line 120
    :cond_12f
    const-string v1, "android.permission.health.READ_MENSTRUATION"

    invoke-static {v0, v1}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_148

    const-class v2, Landroid/health/connect/datatypes/MenstruationPeriodRecord;

    new-instance v6, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda7;

    invoke-direct {v6, v9, v12}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda7;-><init>(Ljava/time/ZoneId;Lorg/json/JSONObject;)V

    move-object v0, v11

    move-object v1, v13

    move-object v3, v8

    move-object/from16 v4, v17

    move-object/from16 v5, v18

    invoke-static/range {v0 .. v6}, Lcom/anchor/coach/HealthSync;->records(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/lang/Class;Landroid/health/connect/TimeInstantRangeFilter;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Each;)V

    .line 126
    :cond_148
    move-object/from16 v0, p0

    const-string v1, "android.permission.health.READ_STEPS"

    invoke-static {v0, v1}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_184

    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v1

    const-wide/32 v2, 0x16da0

    invoke-virtual {v1, v2, v3}, Ljava/time/Instant;->minusSeconds(J)Ljava/time/Instant;

    move-result-object v2

    const-wide/16 v3, 0xe10

    invoke-virtual {v1, v3, v4}, Ljava/time/Instant;->plusSeconds(J)Ljava/time/Instant;

    move-result-object v1

    new-instance v3, Landroid/health/connect/TimeInstantRangeFilter$Builder;

    invoke-direct {v3}, Landroid/health/connect/TimeInstantRangeFilter$Builder;-><init>()V

    invoke-virtual {v3, v2}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->setStartTime(Ljava/time/Instant;)Landroid/health/connect/TimeInstantRangeFilter$Builder;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->setEndTime(Ljava/time/Instant;)Landroid/health/connect/TimeInstantRangeFilter$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/health/connect/TimeInstantRangeFilter$Builder;->build()Landroid/health/connect/TimeInstantRangeFilter;

    move-result-object v3

    const-class v2, Landroid/health/connect/datatypes/StepsRecord;

    new-instance v6, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda8;

    invoke-direct {v6, v12}, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda8;-><init>(Lorg/json/JSONObject;)V

    move-object v0, v11

    move-object v1, v13

    move-object/from16 v4, v17

    move-object/from16 v5, v18

    invoke-static/range {v0 .. v6}, Lcom/anchor/coach/HealthSync;->records(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/lang/Class;Landroid/health/connect/TimeInstantRangeFilter;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Each;)V

    :cond_184
    invoke-interface/range {v18 .. v18}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private static records(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/lang/Class;Landroid/health/connect/TimeInstantRangeFilter;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Each;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/health/connect/datatypes/Record;",
            ">(",
            "Landroid/health/connect/HealthConnectManager;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/health/connect/TimeInstantRangeFilter;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/lang/Runnable;",
            "Lcom/anchor/coach/HealthSync$Each<",
            "TT;>;)V"
        }
    .end annotation

    .line 155
    invoke-virtual {p4}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 157
    :try_start_3
    new-instance p4, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    invoke-direct {p4, p2}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;-><init>(Ljava/lang/Class;)V

    invoke-virtual {p4, p3}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->setTimeRangeFilter(Landroid/health/connect/TimeRangeFilter;)Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    move-result-object p2

    const/16 p3, 0x3e8

    invoke-virtual {p2, p3}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->setPageSize(I)Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->build()Landroid/health/connect/ReadRecordsRequestUsingFilters;

    move-result-object p2

    .line 158
    new-instance p3, Lcom/anchor/coach/HealthSync$2;

    invoke-direct {p3, p6, p5}, Lcom/anchor/coach/HealthSync$2;-><init>(Lcom/anchor/coach/HealthSync$Each;Ljava/lang/Runnable;)V

    invoke-virtual {p0, p2, p1, p3}, Landroid/health/connect/HealthConnectManager;->readRecords(Landroid/health/connect/ReadRecordsRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1f

    goto :goto_22

    .line 165
    :catchall_1f
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    :goto_22
    return-void
.end method

.method static status(Landroid/content/Context;)Ljava/lang/String;
    .registers 9

    .line 61
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 63
    :try_start_5
    invoke-static {p0}, Lcom/anchor/coach/HealthSync;->hcm(Landroid/content/Context;)Landroid/health/connect/HealthConnectManager;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_f

    move v1, v3

    goto :goto_10

    :cond_f
    move v1, v2

    .line 64
    :goto_10
    const-string v4, "available"

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 65
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    if-eqz v1, :cond_3a

    .line 66
    sget-object v1, Lcom/anchor/coach/HealthSync;->PERMS:[Ljava/lang/String;

    array-length v5, v1

    :goto_1f
    if-ge v2, v5, :cond_3a

    aget-object v6, v1, v2

    invoke-static {p0, v6}, Lcom/anchor/coach/HealthSync;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_37

    const/16 v7, 0x2e

    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    add-int/2addr v7, v3

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 67
    :cond_3a
    const-string p0, "granted"

    invoke-virtual {v0, p0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_3f} :catch_3f

    .line 69
    :catch_3f
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static supported()Z
    .registers 2

    .line 51
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method
