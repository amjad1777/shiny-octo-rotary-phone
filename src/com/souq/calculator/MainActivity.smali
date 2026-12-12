.class public Lcom/souq/calculator/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.smali"

.field private totalCents:J
.field private itemCount:I
.field private itemsText:Ljava/lang/StringBuilder;
.field private listView:Landroid/widget/TextView;
.field private totalView:Landroid/widget/TextView;

.method public constructor <init>()V
    .locals 2
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/souq/calculator/MainActivity;->totalCents:J
    const/4 v0, 0
    iput v0, p0, Lcom/souq/calculator/MainActivity;->itemCount:I
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    iput-object v0, p0, Lcom/souq/calculator/MainActivity;->itemsText:Ljava/lang/StringBuilder;
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    const-string v0, "activity_main"
    const-string v1, "layout"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V
    const-string v0, "itemsList"
    const-string v1, "id"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {v3, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/souq/calculator/MainActivity;->listView:Landroid/widget/TextView;
    const-string v0, "total"
    const-string v1, "id"
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v3, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/souq/calculator/MainActivity;->totalView:Landroid/widget/TextView;
    invoke-direct {p0}, Lcom/souq/calculator/MainActivity;->refreshTotal()V
    return-void
.end method

.method private getField(Ljava/lang/String;)Landroid/widget/EditText;
    .locals 3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "id"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    return-object v0
.end method

.method private parseDigits(Ljava/lang/String;)I
    .locals 5
    const/4 v0, 0
    if-nez p1, :cond_start
    return v0
    :cond_start
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v1
    const/4 v2, 0
    :goto_loop
    if-ge v2, v1, :end_loop
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v4, 48
    if-ge v3, v4, :next_char
    const/16 v4, 57
    if-le v3, v4, :next_char
    :valid_digit
    mul-int/lit8 v0, v0, 10
    add-int/lit8 v4, v3, -48
    add-int/2addr v0, v4
    :next_char
    add-int/lit8 v2, v2, 1
    goto :goto_loop
    :end_loop
    return v0
.end method

.method public addItem(Landroid/view/View;)V
    .locals 8
    const-string v0, "productName"
    invoke-direct {p0, v0}, Lcom/souq/calculator/MainActivity;->getField(Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    const-string v1, "riyals"
    invoke-direct {p0, v1}, Lcom/souq/calculator/MainActivity;->getField(Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct {p0, v1}, Lcom/souq/calculator/MainActivity;->parseDigits(Ljava/lang/String;)I
    move-result v1
    const-string v2, "halalas"
    invoke-direct {p0, v2}, Lcom/souq/calculator/MainActivity;->getField(Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v2
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct {p0, v2}, Lcom/souq/calculator/MainActivity;->parseDigits(Ljava/lang/String;)I
    move-result v2
    const-string v3, "quantity"
    invoke-direct {p0, v3}, Lcom/souq/calculator/MainActivity;->getField(Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v3
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct {p0, v3}, Lcom/souq/calculator/MainActivity;->parseDigits(Ljava/lang/String;)I
    move-result v3
    const/4 v4, 1
    if-gtz v3, :quantity_ok
    move v3, v4
    :quantity_ok
    if-ge v2, v4, :halala_ok
    const/4 v2, 0
    :halala_ok
    const/16 v4, 99
    if-le v2, v4, :halala_limit
    const/16 v2, 99
    :halala_limit
    mul-int/lit8 v1, v1, 100
    add-int/2addr v1, v2
    mul-int/2addr v1, v3
    int-to-long v1, v1
    iget-wide v4, p0, Lcom/souq/calculator/MainActivity;->totalCents:J
    add-long/2addr v4, v1
    iput-wide v4, p0, Lcom/souq/calculator/MainActivity;->totalCents:J
    iget v4, p0, Lcom/souq/calculator/MainActivity;->itemCount:I
    add-int/lit8 v4, v4, 1
    iput v4, p0, Lcom/souq/calculator/MainActivity;->itemCount:I
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v5
    if-lez v5, :add_line
    goto :use_default_name
    :use_default_name
    const-string v0, "منتج"
    :add_line
    iget-object v5, p0, Lcom/souq/calculator/MainActivity;->itemsText:Ljava/lang/StringBuilder;
    iget v6, p0, Lcom/souq/calculator/MainActivity;->itemCount:I
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, ". "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, "  × "
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, "  —  "
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-direct {p0, v1}, Lcom/souq/calculator/MainActivity;->formatCents(J)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, "\n"
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v0, p0, Lcom/souq/calculator/MainActivity;->listView:Landroid/widget/TextView;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-direct {p0}, Lcom/souq/calculator/MainActivity;->refreshTotal()V
    const-string v0, "riyals"
    invoke-direct {p0, v0}, Lcom/souq/calculator/MainActivity;->getField(Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v0
    const-string v1, ""
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const-string v0, "halalas"
    invoke-direct {p0, v0}, Lcom/souq/calculator/MainActivity;->getField(Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v0
    const-string v1, ""
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const-string v0, "productName"
    invoke-direct {p0, v0}, Lcom/souq/calculator/MainActivity;->getField(Ljava/lang/String;)Landroid/widget/EditText;
    move-result-object v0
    const-string v1, ""
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public clearItems(Landroid/view/View;)V
    .locals 3
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/souq/calculator/MainActivity;->totalCents:J
    const/4 v0, 0
    iput v0, p0, Lcom/souq/calculator/MainActivity;->itemCount:I
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    iput-object v0, p0, Lcom/souq/calculator/MainActivity;->itemsText:Ljava/lang/StringBuilder;
    iget-object v0, p0, Lcom/souq/calculator/MainActivity;->listView:Landroid/widget/TextView;
    const-string v1, "لا توجد مشتريات بعد"
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    invoke-direct {p0}, Lcom/souq/calculator/MainActivity;->refreshTotal()V
    return-void
.end method

.method private formatCents(J)Ljava/lang/String;
    .locals 8
    const-wide/16 v2, 100
    div-long v4, p1, v2
    rem-long v6, p1, v2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, " ر.س "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-wide/16 v2, 10
    cmp-long v2, v6, v2
    if-gez v2, :halala_double
    const-string v1, "0"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :halala_double
    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, " هـ"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private refreshTotal()V
    .locals 2
    iget-object v0, p0, Lcom/souq/calculator/MainActivity;->totalView:Landroid/widget/TextView;
    iget-wide v1, p0, Lcom/souq/calculator/MainActivity;->totalCents:J
    invoke-direct {p0, v1, v2}, Lcom/souq/calculator/MainActivity;->formatCents(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method
