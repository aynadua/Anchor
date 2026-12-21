.class public final synthetic Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/hardware/SensorManager;

.field public final synthetic f$1:Landroid/hardware/SensorEventListener;

.field public final synthetic f$2:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method public synthetic constructor <init>(Landroid/hardware/SensorManager;Landroid/hardware/SensorEventListener;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;->f$0:Landroid/hardware/SensorManager;

    iput-object p2, p0, Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;->f$1:Landroid/hardware/SensorEventListener;

    iput-object p3, p0, Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;->f$2:Landroid/content/BroadcastReceiver$PendingResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;->f$0:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;->f$1:Landroid/hardware/SensorEventListener;

    iget-object v2, p0, Lcom/anchor/coach/ReminderReceiver$$ExternalSyntheticLambda0;->f$2:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-static {v0, v1, v2}, Lcom/anchor/coach/ReminderReceiver;->lambda$sampleSteps$0(Landroid/hardware/SensorManager;Landroid/hardware/SensorEventListener;Landroid/content/BroadcastReceiver$PendingResult;)V

    return-void
.end method
