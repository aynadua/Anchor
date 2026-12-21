.class public Lcom/anchor/coach/Reminders;
.super Ljava/lang/Object;
.source "Reminders.java"


# static fields
.field static final STEP_SAMPLE_ID:I = 0x3e7


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static cancel(Landroid/content/Context;I)V
    .registers 5

    .line 66
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 67
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/anchor/coach/ReminderReceiver;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "remind"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x24000000

    invoke-static {p0, p1, v1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz p0, :cond_23

    .line 69
    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-virtual {p0}, Landroid/app/PendingIntent;->cancel()V

    :cond_23
    return-void
.end method

.method static next(IILorg/json/JSONArray;)J
    .registers 13

    .line 74
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    const/16 v3, 0x9

    if-ge v2, v3, :cond_61

    .line 76
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    const/4 v4, 0x6

    .line 77
    invoke-virtual {v3, v4, v2}, Ljava/util/Calendar;->add(II)V

    const/16 v4, 0xb

    .line 78
    invoke-virtual {v3, v4, p0}, Ljava/util/Calendar;->set(II)V

    const/16 v4, 0xc

    .line 79
    invoke-virtual {v3, v4, p1}, Ljava/util/Calendar;->set(II)V

    const/16 v4, 0xd

    .line 80
    invoke-virtual {v3, v4, v1}, Ljava/util/Calendar;->set(II)V

    const/16 v4, 0xe

    .line 81
    invoke-virtual {v3, v4, v1}, Ljava/util/Calendar;->set(II)V

    .line 82
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x7530

    add-long/2addr v6, v8

    cmp-long v4, v4, v6

    if-gtz v4, :cond_36

    goto :goto_59

    :cond_36
    if-eqz p2, :cond_5c

    .line 83
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_5c

    const/4 v4, 0x7

    .line 84
    invoke-virtual {v3, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    move v6, v1

    move v7, v6

    .line 86
    :goto_47
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_57

    invoke-virtual {p2, v6}, Lorg/json/JSONArray;->optInt(I)I

    move-result v8

    if-ne v8, v4, :cond_54

    move v7, v5

    :cond_54
    add-int/lit8 v6, v6, 0x1

    goto :goto_47

    :cond_57
    if-nez v7, :cond_5c

    :goto_59
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 89
    :cond_5c
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    return-wide p0

    .line 91
    :cond_61
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p0

    const-wide/32 v0, 0x5265c00

    add-long/2addr p0, v0

    return-wide p0
.end method

.method static save(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    .line 19
    const-string v0, "rem"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 20
    const-string v2, "count"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    :goto_d
    if-ge v1, v2, :cond_15

    .line 21
    invoke-static {p0, v1}, Lcom/anchor/coach/Reminders;->cancel(Landroid/content/Context;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 22
    :cond_15
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "json"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 23
    invoke-static {p0}, Lcom/anchor/coach/Reminders;->scheduleAll(Landroid/content/Context;)V

    return-void
.end method

.method private static schedule(Landroid/content/Context;ILorg/json/JSONObject;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    const-string v0, "days"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 48
    const-string v1, "h"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "m"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v1, v2, v0}, Lcom/anchor/coach/Reminders;->next(IILorg/json/JSONArray;)J

    move-result-wide v0

    .line 49
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/anchor/coach/ReminderReceiver;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "remind"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "idx"

    .line 50
    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "title"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "text"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 51
    invoke-static {p0, p1, v0, v1, p2}, Lcom/anchor/coach/Reminders;->scheduleAt(Landroid/content/Context;IJLandroid/content/Intent;)V

    return-void
.end method

.method static scheduleAll(Landroid/content/Context;)V
    .registers 6

    .line 27
    const-string v0, "rem"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 30
    :try_start_7
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "json"

    const-string v4, "[]"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 31
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_18} :catch_25

    :goto_18
    if-ge v1, v3, :cond_26

    .line 32
    :try_start_1a
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {p0, v1, v4}, Lcom/anchor/coach/Reminders;->schedule(Landroid/content/Context;ILorg/json/JSONObject;)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_21} :catch_24

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :catch_24
    move v1, v3

    :catch_25
    move v3, v1

    .line 34
    :cond_26
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "count"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/16 v0, 0x34

    const/4 v1, 0x0

    const/16 v2, 0x17

    .line 36
    invoke-static {v2, v0, v1}, Lcom/anchor/coach/Reminders;->next(IILorg/json/JSONArray;)J

    move-result-wide v0

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/anchor/coach/ReminderReceiver;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "sample"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/16 v3, 0x3e7

    invoke-static {p0, v3, v0, v1, v2}, Lcom/anchor/coach/Reminders;->scheduleAt(Landroid/content/Context;IJLandroid/content/Intent;)V

    return-void
.end method

.method private static scheduleAt(Landroid/content/Context;IJLandroid/content/Intent;)V
    .registers 7

    .line 55
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const/high16 v1, 0xc000000

    .line 56
    invoke-static {p0, p1, p4, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    const/4 p1, 0x0

    .line 58
    invoke-virtual {v0, p1, p2, p3, p0}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method static scheduleOne(Landroid/content/Context;I)V
    .registers 6

    .line 41
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    const-string v1, "rem"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "json"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 42
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p1, v1, :cond_21

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/anchor/coach/Reminders;->schedule(Landroid/content/Context;ILorg/json/JSONObject;)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_21

    :catch_21
    :cond_21
    return-void
.end method

.method static scheduleSample(Landroid/content/Context;)V
    .registers 5

    const/16 v0, 0x34

    const/4 v1, 0x0

    const/16 v2, 0x17

    .line 62
    invoke-static {v2, v0, v1}, Lcom/anchor/coach/Reminders;->next(IILorg/json/JSONArray;)J

    move-result-wide v0

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/anchor/coach/ReminderReceiver;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "sample"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/16 v3, 0x3e7

    invoke-static {p0, v3, v0, v1, v2}, Lcom/anchor/coach/Reminders;->scheduleAt(Landroid/content/Context;IJLandroid/content/Intent;)V

    return-void
.end method
