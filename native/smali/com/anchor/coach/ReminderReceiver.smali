.class public Lcom/anchor/coach/ReminderReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ReminderReceiver.java"


# static fields
.field static final CHANNEL:Ljava/lang/String; = "anchor_coach"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$sampleSteps$0(Landroid/hardware/SensorManager;Landroid/hardware/SensorEventListener;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 3

    .line 69
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_6

    :catch_6
    return-void
.end method

.method static notify(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 34
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_b

    return-void

    .line 36
    :cond_b
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Coach reminders"

    const/4 v3, 0x3

    const-string v4, "anchor_coach"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 37
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/anchor/coach/MainActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0xc000000

    const/4 v3, 0x0

    invoke-static {p0, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 39
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sget p0, Lcom/anchor/coach/R$drawable;->ic_stat:I

    .line 40
    invoke-virtual {v2, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const v2, -0xeeeeef

    .line 41
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 42
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 43
    invoke-virtual {p0, p3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance p2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {p2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 44
    invoke-virtual {p2, p3}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 45
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 p2, 0x1

    .line 46
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 47
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    add-int/lit8 p1, p1, 0x64

    .line 48
    :try_start_5c
    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_5f
    .catch Ljava/lang/SecurityException; {:try_start_5c .. :try_end_5f} :catch_5f

    :catch_5f
    return-void
.end method

.method private sampleSteps(Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 7

    .line 52
    invoke-static {p1}, Lcom/anchor/coach/StepTracker;->permitted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void

    .line 53
    :cond_a
    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    if-nez v0, :cond_16

    const/4 v1, 0x0

    goto :goto_1c

    :cond_16
    const/16 v1, 0x13

    .line 54
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    :goto_1c
    if-nez v1, :cond_22

    .line 55
    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void

    .line 56
    :cond_22
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 57
    new-instance v3, Lcom/anchor/coach/ReminderReceiver$1;

    invoke-direct {v3, p0, p1, v0, p2}, Lcom/anchor/coach/ReminderReceiver$1;-><init>(Lcom/anchor/coach/ReminderReceiver;Landroid/content/Context;Landroid/hardware/SensorManager;Landroid/content/BroadcastReceiver$PendingResult;)V

    const/4 p1, 0x3

    .line 68
    invoke-virtual {v0, v3, v1, p1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 69
    new-instance p1, Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;

    invoke-direct {p1, v0, v3, p2}, Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;-><init>(Landroid/hardware/SensorManager;Landroid/hardware/SensorEventListener;Landroid/content/BroadcastReceiver$PendingResult;)V

    const-wide/16 v0, 0x1f40

    invoke-virtual {v2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 23
    const-string v0, "sample"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 24
    invoke-static {p1}, Lcom/anchor/coach/Reminders;->scheduleSample(Landroid/content/Context;)V

    .line 25
    invoke-virtual {p0}, Lcom/anchor/coach/ReminderReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/anchor/coach/ReminderReceiver;->sampleSteps(Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    return-void

    .line 28
    :cond_17
    const-string v0, "idx"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 29
    invoke-static {p1, v0}, Lcom/anchor/coach/Reminders;->scheduleOne(Landroid/content/Context;I)V

    .line 30
    const-string v1, "title"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "text"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz v1, :cond_38

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_38

    invoke-static {p1, v0, v1, p2}, Lcom/anchor/coach/ReminderReceiver;->notify(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    :cond_38
    invoke-virtual {p0}, Lcom/anchor/coach/ReminderReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/anchor/coach/ReminderReceiver;->sampleSteps(Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    return-void
.end method
