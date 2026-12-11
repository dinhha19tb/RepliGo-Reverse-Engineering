.class public abstract Lcom/google/api/client/json/JsonGenerator;
.super Ljava/lang/Object;
.source "JsonGenerator.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private serialize(ZLjava/lang/Object;)V
    .locals 19
    .param p1, "isJsonString"    # Z
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 126
    if-nez p2, :cond_0

    .line 197
    .end local p2    # "value":Ljava/lang/Object;
    :goto_0
    return-void

    .line 129
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_0
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v16

    .line 130
    .local v16, "valueClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static/range {p2 .. p2}, Lcom/google/api/client/util/Data;->isNull(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_1

    .line 131
    invoke-virtual/range {p0 .. p0}, Lcom/google/api/client/json/JsonGenerator;->writeNull()V

    goto :goto_0

    .line 132
    :cond_1
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/String;

    move/from16 v17, v0

    if-eqz v17, :cond_2

    .line 133
    check-cast p2, Ljava/lang/String;

    .end local p2    # "value":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeString(Ljava/lang/String;)V

    goto :goto_0

    .line 134
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_2
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/Number;

    move/from16 v17, v0

    if-eqz v17, :cond_e

    .line 135
    if-eqz p1, :cond_3

    .line 136
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeString(Ljava/lang/String;)V

    goto :goto_0

    .line 137
    :cond_3
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/math/BigDecimal;

    move/from16 v17, v0

    if-eqz v17, :cond_4

    .line 138
    check-cast p2, Ljava/math/BigDecimal;

    .end local p2    # "value":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeNumber(Ljava/math/BigDecimal;)V

    goto :goto_0

    .line 139
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_4
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/math/BigInteger;

    move/from16 v17, v0

    if-eqz v17, :cond_5

    .line 140
    check-cast p2, Ljava/math/BigInteger;

    .end local p2    # "value":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeNumber(Ljava/math/BigInteger;)V

    goto :goto_0

    .line 141
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_5
    move-object/from16 v0, p2

    instance-of v0, v0, Lcom/google/common/primitives/UnsignedInteger;

    move/from16 v17, v0

    if-eqz v17, :cond_6

    .line 142
    check-cast p2, Lcom/google/common/primitives/UnsignedInteger;

    .end local p2    # "value":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeNumber(Lcom/google/common/primitives/UnsignedInteger;)V

    goto :goto_0

    .line 143
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_6
    move-object/from16 v0, p2

    instance-of v0, v0, Lcom/google/common/primitives/UnsignedLong;

    move/from16 v17, v0

    if-eqz v17, :cond_7

    .line 144
    check-cast p2, Lcom/google/common/primitives/UnsignedLong;

    .end local p2    # "value":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeNumber(Lcom/google/common/primitives/UnsignedLong;)V

    goto :goto_0

    .line 145
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_7
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/Long;

    move/from16 v17, v0

    if-eqz v17, :cond_8

    .line 146
    check-cast p2, Ljava/lang/Long;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    move-object/from16 v0, p0

    move-wide/from16 v1, v17

    invoke-virtual {v0, v1, v2}, Lcom/google/api/client/json/JsonGenerator;->writeNumber(J)V

    goto/16 :goto_0

    .line 147
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_8
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/Float;

    move/from16 v17, v0

    if-eqz v17, :cond_a

    .line 148
    check-cast p2, Ljava/lang/Number;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Number;->floatValue()F

    move-result v10

    .line 149
    .local v10, "floatValue":F
    invoke-static {v10}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v17

    if-nez v17, :cond_9

    invoke-static {v10}, Ljava/lang/Float;->isNaN(F)Z

    move-result v17

    if-nez v17, :cond_9

    const/16 v17, 0x1

    :goto_1
    invoke-static/range {v17 .. v17}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 150
    move-object/from16 v0, p0

    invoke-virtual {v0, v10}, Lcom/google/api/client/json/JsonGenerator;->writeNumber(F)V

    goto/16 :goto_0

    .line 149
    :cond_9
    const/16 v17, 0x0

    goto :goto_1

    .line 151
    .end local v10    # "floatValue":F
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_a
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/Integer;

    move/from16 v17, v0

    if-nez v17, :cond_b

    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/Short;

    move/from16 v17, v0

    if-nez v17, :cond_b

    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/Byte;

    move/from16 v17, v0

    if-eqz v17, :cond_c

    .line 152
    :cond_b
    check-cast p2, Ljava/lang/Number;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Number;->intValue()I

    move-result v17

    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeNumber(I)V

    goto/16 :goto_0

    .line 154
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_c
    check-cast p2, Ljava/lang/Number;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    .line 155
    .local v4, "doubleValue":D
    invoke-static {v4, v5}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v17

    if-nez v17, :cond_d

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v17

    if-nez v17, :cond_d

    const/16 v17, 0x1

    :goto_2
    invoke-static/range {v17 .. v17}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 156
    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lcom/google/api/client/json/JsonGenerator;->writeNumber(D)V

    goto/16 :goto_0

    .line 155
    :cond_d
    const/16 v17, 0x0

    goto :goto_2

    .line 158
    .end local v4    # "doubleValue":D
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_e
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/Boolean;

    move/from16 v17, v0

    if-eqz v17, :cond_f

    .line 159
    check-cast p2, Ljava/lang/Boolean;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v17

    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeBoolean(Z)V

    goto/16 :goto_0

    .line 160
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_f
    move-object/from16 v0, p2

    instance-of v0, v0, Lcom/google/api/client/util/DateTime;

    move/from16 v17, v0

    if-eqz v17, :cond_10

    .line 161
    check-cast p2, Lcom/google/api/client/util/DateTime;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-virtual/range {p2 .. p2}, Lcom/google/api/client/util/DateTime;->toStringRfc3339()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/google/api/client/json/JsonGenerator;->writeString(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 162
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_10
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/lang/Iterable;

    move/from16 v17, v0

    if-nez v17, :cond_11

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Class;->isArray()Z

    move-result v17

    if-eqz v17, :cond_13

    .line 163
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/google/api/client/json/JsonGenerator;->writeStartArray()V

    .line 164
    invoke-static/range {p2 .. p2}, Lcom/google/api/client/util/Types;->iterableOf(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .local v11, "i$":Ljava/util/Iterator;
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_12

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 165
    .local v15, "o":Ljava/lang/Object;
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-direct {v0, v1, v15}, Lcom/google/api/client/json/JsonGenerator;->serialize(ZLjava/lang/Object;)V

    goto :goto_3

    .line 167
    .end local v15    # "o":Ljava/lang/Object;
    :cond_12
    invoke-virtual/range {p0 .. p0}, Lcom/google/api/client/json/JsonGenerator;->writeEndArray()V

    goto/16 :goto_0

    .line 168
    .end local v11    # "i$":Ljava/util/Iterator;
    :cond_13
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Class;->isEnum()Z

    move-result v17

    if-eqz v17, :cond_15

    .line 169
    check-cast p2, Ljava/lang/Enum;

    .end local p2    # "value":Ljava/lang/Object;
    invoke-static/range {p2 .. p2}, Lcom/google/api/client/util/FieldInfo;->of(Ljava/lang/Enum;)Lcom/google/api/client/util/FieldInfo;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/google/api/client/util/FieldInfo;->getName()Ljava/lang/String;

    move-result-object v14

    .line 170
    .local v14, "name":Ljava/lang/String;
    if-nez v14, :cond_14

    .line 171
    invoke-virtual/range {p0 .. p0}, Lcom/google/api/client/json/JsonGenerator;->writeNull()V

    goto/16 :goto_0

    .line 173
    :cond_14
    move-object/from16 v0, p0

    invoke-virtual {v0, v14}, Lcom/google/api/client/json/JsonGenerator;->writeString(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 176
    .end local v14    # "name":Ljava/lang/String;
    .restart local p2    # "value":Ljava/lang/Object;
    :cond_15
    invoke-virtual/range {p0 .. p0}, Lcom/google/api/client/json/JsonGenerator;->writeStartObject()V

    .line 178
    move-object/from16 v0, p2

    instance-of v0, v0, Ljava/util/Map;

    move/from16 v17, v0

    if-eqz v17, :cond_17

    move-object/from16 v0, p2

    instance-of v0, v0, Lcom/google/api/client/util/GenericData;

    move/from16 v17, v0

    if-nez v17, :cond_17

    const/4 v13, 0x1

    .line 179
    .local v13, "isMapNotGenericData":Z
    :goto_4
    if-eqz v13, :cond_18

    const/4 v3, 0x0

    .line 180
    .local v3, "classInfo":Lcom/google/api/client/util/ClassInfo;
    :goto_5
    invoke-static/range {p2 .. p2}, Lcom/google/api/client/util/Data;->mapOf(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .restart local v11    # "i$":Ljava/util/Iterator;
    :cond_16
    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 181
    .local v6, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    .line 182
    .local v9, "fieldValue":Ljava/lang/Object;
    if-eqz v9, :cond_16

    .line 183
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 185
    .local v8, "fieldName":Ljava/lang/String;
    if-eqz v13, :cond_19

    .line 186
    move/from16 v12, p1

    .line 191
    .local v12, "isJsonStringForField":Z
    :goto_7
    move-object/from16 v0, p0

    invoke-virtual {v0, v8}, Lcom/google/api/client/json/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    .line 192
    move-object/from16 v0, p0

    invoke-direct {v0, v12, v9}, Lcom/google/api/client/json/JsonGenerator;->serialize(ZLjava/lang/Object;)V

    goto :goto_6

    .line 178
    .end local v3    # "classInfo":Lcom/google/api/client/util/ClassInfo;
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v8    # "fieldName":Ljava/lang/String;
    .end local v9    # "fieldValue":Ljava/lang/Object;
    .end local v11    # "i$":Ljava/util/Iterator;
    .end local v12    # "isJsonStringForField":Z
    .end local v13    # "isMapNotGenericData":Z
    :cond_17
    const/4 v13, 0x0

    goto :goto_4

    .line 179
    .restart local v13    # "isMapNotGenericData":Z
    :cond_18
    invoke-static/range {v16 .. v16}, Lcom/google/api/client/util/ClassInfo;->of(Ljava/lang/Class;)Lcom/google/api/client/util/ClassInfo;

    move-result-object v3

    goto :goto_5

    .line 188
    .restart local v3    # "classInfo":Lcom/google/api/client/util/ClassInfo;
    .restart local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .restart local v8    # "fieldName":Ljava/lang/String;
    .restart local v9    # "fieldValue":Ljava/lang/Object;
    .restart local v11    # "i$":Ljava/util/Iterator;
    :cond_19
    invoke-virtual {v3, v8}, Lcom/google/api/client/util/ClassInfo;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 189
    .local v7, "field":Ljava/lang/reflect/Field;
    if-eqz v7, :cond_1a

    const-class v17, Lcom/google/api/client/json/JsonString;

    move-object/from16 v0, v17

    invoke-virtual {v7, v0}, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v17

    if-eqz v17, :cond_1a

    const/4 v12, 0x1

    .restart local v12    # "isJsonStringForField":Z
    :goto_8
    goto :goto_7

    .end local v12    # "isJsonStringForField":Z
    :cond_1a
    const/4 v12, 0x0

    goto :goto_8

    .line 195
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    .end local v7    # "field":Ljava/lang/reflect/Field;
    .end local v8    # "fieldName":Ljava/lang/String;
    .end local v9    # "fieldValue":Ljava/lang/Object;
    :cond_1b
    invoke-virtual/range {p0 .. p0}, Lcom/google/api/client/json/JsonGenerator;->writeEndObject()V

    goto/16 :goto_0
.end method


# virtual methods
.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public enablePrettyPrint()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 212
    return-void
.end method

.method public abstract flush()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getFactory()Lcom/google/api/client/json/JsonFactory;
.end method

.method public final serialize(Ljava/lang/Object;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 122
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/google/api/client/json/JsonGenerator;->serialize(ZLjava/lang/Object;)V

    .line 123
    return-void
.end method

.method public abstract writeBoolean(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeEndArray()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeEndObject()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeFieldName(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNull()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(D)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(F)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(Lcom/google/common/primitives/UnsignedInteger;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(Lcom/google/common/primitives/UnsignedLong;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(Ljava/math/BigDecimal;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeNumber(Ljava/math/BigInteger;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeStartArray()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeStartObject()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeString(Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
