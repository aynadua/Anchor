.class Lcom/anchor/coach/HealthSync$1;
.super Ljava/lang/Object;
.source "HealthSync.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/anchor/coach/HealthSync;->agg(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Ljava/time/LocalDateTime;Ljava/time/LocalDateTime;Landroid/health/connect/datatypes/AggregationType;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/lang/Runnable;Lcom/anchor/coach/HealthSync$Conv;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Ljava/util/List<",
        "Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse<",
        "TT;>;>;",
        "Landroid/health/connect/HealthConnectException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$conv:Lcom/anchor/coach/HealthSync$Conv;

.field final synthetic val$finish:Ljava/lang/Runnable;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$out:Lorg/json/JSONObject;

.field final synthetic val$type:Landroid/health/connect/datatypes/AggregationType;


# direct methods
.method constructor <init>(Landroid/health/connect/datatypes/AggregationType;Lorg/json/JSONObject;Ljava/lang/String;Lcom/anchor/coach/HealthSync$Conv;Ljava/lang/Runnable;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 138
    iput-object p1, p0, Lcom/anchor/coach/HealthSync$1;->val$type:Landroid/health/connect/datatypes/AggregationType;

    iput-object p2, p0, Lcom/anchor/coach/HealthSync$1;->val$out:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/anchor/coach/HealthSync$1;->val$key:Ljava/lang/String;

    iput-object p4, p0, Lcom/anchor/coach/HealthSync$1;->val$conv:Lcom/anchor/coach/HealthSync$Conv;

    iput-object p5, p0, Lcom/anchor/coach/HealthSync$1;->val$finish:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/health/connect/HealthConnectException;)V
    .registers 2

    .line 148
    iget-object p1, p0, Lcom/anchor/coach/HealthSync$1;->val$finish:Ljava/lang/Runnable;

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

    .line 138
    check-cast p1, Landroid/health/connect/HealthConnectException;

    invoke-virtual {p0, p1}, Lcom/anchor/coach/HealthSync$1;->onError(Landroid/health/connect/HealthConnectException;)V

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

    .line 138
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/anchor/coach/HealthSync$1;->onResult(Ljava/util/List;)V

    return-void
.end method

.method public onResult(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse<",
            "TT;>;>;)V"
        }
    .end annotation

    .line 141
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse;

    .line 142
    iget-object v1, p0, Lcom/anchor/coach/HealthSync$1;->val$type:Landroid/health/connect/datatypes/AggregationType;

    invoke-virtual {v0, v1}, Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse;->get(Landroid/health/connect/datatypes/AggregationType;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 143
    iget-object v2, p0, Lcom/anchor/coach/HealthSync$1;->val$out:Lorg/json/JSONObject;

    invoke-virtual {v0}, Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse;->getStartTime()Ljava/time/LocalDateTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/LocalDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/anchor/coach/HealthSync;->-$$Nest$smput(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v2, p0, Lcom/anchor/coach/HealthSync$1;->val$key:Ljava/lang/String;

    iget-object v3, p0, Lcom/anchor/coach/HealthSync$1;->val$conv:Lcom/anchor/coach/HealthSync$Conv;

    invoke-interface {v3, v1}, Lcom/anchor/coach/HealthSync$Conv;->f(Ljava/lang/Object;)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_39} :catch_3a

    goto :goto_4

    .line 146
    :catch_3a
    :cond_3a
    iget-object p1, p0, Lcom/anchor/coach/HealthSync$1;->val$finish:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
