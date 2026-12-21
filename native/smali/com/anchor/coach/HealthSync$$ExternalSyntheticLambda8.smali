.class public final synthetic Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/anchor/coach/HealthSync$Each;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda8;->f$0:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final on(Ljava/util/List;)V
    .registers 3

    iget-object v0, p0, Lcom/anchor/coach/HealthSync$$ExternalSyntheticLambda8;->f$0:Lorg/json/JSONObject;

    invoke-static {v0, p1}, Lcom/anchor/coach/HealthSync;->lambda$read$8(Lorg/json/JSONObject;Ljava/util/List;)V

    return-void
.end method
