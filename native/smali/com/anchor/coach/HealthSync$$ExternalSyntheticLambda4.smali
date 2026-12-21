.class public final synthetic Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/anchor/coach/HealthSync$Each;


# instance fields
.field public final synthetic f$0:Ljava/time/ZoneId;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Ljava/time/ZoneId;Lorg/json/JSONObject;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda4;->f$0:Ljava/time/ZoneId;

    iput-object p2, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda4;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final on(Ljava/util/List;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda4;->f$0:Ljava/time/ZoneId;

    iget-object v1, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda4;->f$1:Lorg/json/JSONObject;

    invoke-static {v0, v1, p1}, Lcom/anchor/coach/HealthSync;->lambda$read$4(Ljava/time/ZoneId;Lorg/json/JSONObject;Ljava/util/List;)V

    return-void
.end method
