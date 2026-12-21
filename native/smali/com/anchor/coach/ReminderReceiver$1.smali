.class Lcom/anchor/coach/ReminderReceiver$1;
.super Ljava/lang/Object;
.source "ReminderReceiver.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/anchor/coach/ReminderReceiver;->sampleSteps(Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field done:Z

.field final synthetic this$0:Lcom/anchor/coach/ReminderReceiver;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$pr:Landroid/content/BroadcastReceiver$PendingResult;

.field final synthetic val$sm:Landroid/hardware/SensorManager;


# direct methods
.method constructor <init>(Lcom/anchor/coach/ReminderReceiver;Landroid/content/Context;Landroid/hardware/SensorManager;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/anchor/coach/ReminderReceiver$1;->this$0:Lcom/anchor/coach/ReminderReceiver;

    iput-object p2, p0, Lcom/anchor/coach/ReminderReceiver$1;->val$c:Landroid/content/Context;

    iput-object p3, p0, Lcom/anchor/coach/ReminderReceiver$1;->val$sm:Landroid/hardware/SensorManager;

    iput-object p4, p0, Lcom/anchor/coach/ReminderReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 4

    .line 60
    iget-boolean v0, p0, Lcom/anchor/coach/ReminderReceiver$1;->done:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, Lcom/anchor/coach/ReminderReceiver$1;->done:Z

    .line 62
    iget-object v0, p0, Lcom/anchor/coach/ReminderReceiver$1;->val$c:Landroid/content/Context;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget p1, p1, v1

    invoke-static {v0, p1}, Lcom/anchor/coach/StepTracker;->record(Landroid/content/Context;F)V

    invoke-static {v0}, Lcom/anchor/coach/StepTracker;->logSample(Landroid/content/Context;)V

    .line 63
    iget-object p1, p0, Lcom/anchor/coach/ReminderReceiver$1;->val$sm:Landroid/hardware/SensorManager;

    invoke-virtual {p1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 64
    iget-object p1, p0, Lcom/anchor/coach/ReminderReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {p1}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void
.end method
