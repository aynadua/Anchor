.class Lcom/anchor/coach/HealthSync$2;
.super Ljava/lang/Object;
.source "HealthSync.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/anchor/coach/HealthSync;->records(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/lang/Class;Landroid/health/connect/TimeInstantRangeFilter;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Each;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/health/connect/ReadRecordsResponse<",
        "TT;>;",
        "Landroid/health/connect/HealthConnectException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$each:Lcom/anchor/coach/HealthSync$Each;

.field final synthetic val$finish:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/anchor/coach/HealthSync$Each;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 158
    iput-object p1, p0, Lcom/anchor/coach/HealthSync$2;->val$each:Lcom/anchor/coach/HealthSync$Each;

    iput-object p2, p0, Lcom/anchor/coach/HealthSync$2;->val$finish:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/health/connect/HealthConnectException;)V
    .registers 2

    .line 163
    iget-object p1, p0, Lcom/anchor/coach/HealthSync$2;->val$finish:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 158
    check-cast p1, Landroid/health/connect/HealthConnectException;

    invoke-virtual {p0, p1}, Lcom/anchor/coach/HealthSync$2;->onError(Landroid/health/connect/HealthConnectException;)V

    return-void
.end method

.method public onResult(Landroid/health/connect/ReadRecordsResponse;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/ReadRecordsResponse<",
            "TT;>;)V"
        }
    .end annotation

    .line 160
    :try_start_0
    iget-object v0, p0, Lcom/anchor/coach/HealthSync$2;->val$each:Lcom/anchor/coach/HealthSync$Each;

    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsResponse;->getRecords()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/anchor/coach/HealthSync$Each;->on(Ljava/util/List;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_9

    .line 161
    :catch_9
    iget-object p1, p0, Lcom/anchor/coach/HealthSync$2;->val$finish:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 158
    check-cast p1, Landroid/health/connect/ReadRecordsResponse;

    invoke-virtual {p0, p1}, Lcom/anchor/coach/HealthSync$2;->onResult(Landroid/health/connect/ReadRecordsResponse;)V

    return-void
.end method
