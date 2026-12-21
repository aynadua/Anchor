.class public final synthetic Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/anchor/coach/HealthSync$Each;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Ljava/time/ZoneId;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Ljava/time/ZoneId;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda6;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda6;->f$1:Ljava/time/ZoneId;

    return-void
.end method


# virtual methods
.method public final on(Ljava/util/List;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda6;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda6;->f$1:Ljava/time/ZoneId;

    invoke-static {v0, v1, p1}, Lcom/anchor/coach/HealthSync;->lambda$read$6(Lorg/json/JSONObject;Ljava/time/ZoneId;Ljava/util/List;)V

    return-void
.end method
