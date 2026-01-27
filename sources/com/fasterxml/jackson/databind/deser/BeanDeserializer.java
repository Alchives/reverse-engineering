package com.fasterxml.jackson.databind.deser;

import com.fasterxml.jackson.core.JsonParser;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.JsonToken;
import com.fasterxml.jackson.databind.BeanDescription;
import com.fasterxml.jackson.databind.DeserializationContext;
import com.fasterxml.jackson.databind.JsonDeserializer;
import com.fasterxml.jackson.databind.deser.impl.BeanAsArrayDeserializer;
import com.fasterxml.jackson.databind.deser.impl.BeanPropertyMap;
import com.fasterxml.jackson.databind.deser.impl.ExternalTypeHandler;
import com.fasterxml.jackson.databind.deser.impl.ObjectIdReader;
import com.fasterxml.jackson.databind.deser.impl.PropertyBasedCreator;
import com.fasterxml.jackson.databind.deser.impl.PropertyValueBuffer;
import com.fasterxml.jackson.databind.util.NameTransformer;
import com.fasterxml.jackson.databind.util.TokenBuffer;
import java.io.IOException;
import java.io.Serializable;
import java.util.HashSet;
import java.util.Map;

/* loaded from: classes.dex */
public class BeanDeserializer extends BeanDeserializerBase implements Serializable {
    private static final long serialVersionUID = 1;

    public BeanDeserializer(BeanDeserializerBuilder beanDeserializerBuilder, BeanDescription beanDescription, BeanPropertyMap beanPropertyMap, Map<String, SettableBeanProperty> map, HashSet<String> hashSet, boolean z, boolean z2) {
        super(beanDeserializerBuilder, beanDescription, beanPropertyMap, map, hashSet, z, z2);
    }

    /* access modifiers changed from: protected */
    public BeanDeserializer(BeanDeserializerBase beanDeserializerBase) {
        super(beanDeserializerBase, beanDeserializerBase._ignoreAllUnknown);
    }

    protected BeanDeserializer(BeanDeserializerBase beanDeserializerBase, boolean z) {
        super(beanDeserializerBase, z);
    }

    /* access modifiers changed from: protected */
    public BeanDeserializer(BeanDeserializerBase beanDeserializerBase, NameTransformer nameTransformer) {
        super(beanDeserializerBase, nameTransformer);
    }

    public BeanDeserializer(BeanDeserializerBase beanDeserializerBase, ObjectIdReader objectIdReader) {
        super(beanDeserializerBase, objectIdReader);
    }

    public BeanDeserializer(BeanDeserializerBase beanDeserializerBase, HashSet<String> hashSet) {
        super(beanDeserializerBase, hashSet);
    }

    @Override // com.fasterxml.jackson.databind.deser.BeanDeserializerBase, com.fasterxml.jackson.databind.JsonDeserializer
    public JsonDeserializer<Object> unwrappingDeserializer(NameTransformer nameTransformer) {
        if (getClass() != BeanDeserializer.class) {
            return this;
        }
        return new BeanDeserializer(this, nameTransformer);
    }

    @Override // com.fasterxml.jackson.databind.deser.BeanDeserializerBase
    public BeanDeserializer withObjectIdReader(ObjectIdReader objectIdReader) {
        return new BeanDeserializer(this, objectIdReader);
    }

    @Override // com.fasterxml.jackson.databind.deser.BeanDeserializerBase
    public BeanDeserializer withIgnorableProperties(HashSet<String> hashSet) {
        return new BeanDeserializer(this, hashSet);
    }

    @Override // com.fasterxml.jackson.databind.deser.BeanDeserializerBase
    protected BeanDeserializerBase asArrayDeserializer() {
        return new BeanAsArrayDeserializer(this, this._beanProperties.getPropertiesInInsertionOrder());
    }

    @Override // com.fasterxml.jackson.databind.JsonDeserializer
    public Object deserialize(JsonParser jsonParser, DeserializationContext deserializationContext) throws IOException, JsonProcessingException {
        JsonToken currentToken = jsonParser.getCurrentToken();
        if (currentToken != JsonToken.START_OBJECT) {
            return _deserializeOther(jsonParser, deserializationContext, currentToken);
        }
        if (this._vanillaProcessing) {
            return vanillaDeserialize(jsonParser, deserializationContext, jsonParser.nextToken());
        }
        jsonParser.nextToken();
        if (this._objectIdReader != null) {
            return deserializeWithObjectId(jsonParser, deserializationContext);
        }
        return deserializeFromObject(jsonParser, deserializationContext);
    }

    protected final Object _deserializeOther(JsonParser jsonParser, DeserializationContext deserializationContext, JsonToken jsonToken) throws IOException, JsonProcessingException {
        if (jsonToken == null) {
            return _missingToken(jsonParser, deserializationContext);
        }
        switch (AnonymousClass1.$SwitchMap$com$fasterxml$jackson$core$JsonToken[jsonToken.ordinal()]) {
            case 1:
                return deserializeFromString(jsonParser, deserializationContext);
            case 2:
                return deserializeFromNumber(jsonParser, deserializationContext);
            case 3:
                return deserializeFromDouble(jsonParser, deserializationContext);
            case 4:
                return jsonParser.getEmbeddedObject();
            case 5:
            case 6:
                return deserializeFromBoolean(jsonParser, deserializationContext);
            case 7:
                return deserializeFromArray(jsonParser, deserializationContext);
            case 8:
            case 9:
                if (this._vanillaProcessing) {
                    return vanillaDeserialize(jsonParser, deserializationContext, jsonToken);
                }
                if (this._objectIdReader != null) {
                    return deserializeWithObjectId(jsonParser, deserializationContext);
                }
                return deserializeFromObject(jsonParser, deserializationContext);
            default:
                throw deserializationContext.mappingException(handledType());
        }
    }

    /* access modifiers changed from: package-private */
    /* renamed from: com.fasterxml.jackson.databind.deser.BeanDeserializer$1  reason: invalid class name */
    /* loaded from: classes.dex */
    public static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$fasterxml$jackson$core$JsonToken;

        static {
            int[] iArr = new int[JsonToken.values().length];
            $SwitchMap$com$fasterxml$jackson$core$JsonToken = iArr;
            try {
                iArr[JsonToken.VALUE_STRING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$fasterxml$jackson$core$JsonToken[JsonToken.VALUE_NUMBER_INT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$fasterxml$jackson$core$JsonToken[JsonToken.VALUE_NUMBER_FLOAT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$fasterxml$jackson$core$JsonToken[JsonToken.VALUE_EMBEDDED_OBJECT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$fasterxml$jackson$core$JsonToken[JsonToken.VALUE_TRUE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$fasterxml$jackson$core$JsonToken[JsonToken.VALUE_FALSE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$fasterxml$jackson$core$JsonToken[JsonToken.START_ARRAY.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$fasterxml$jackson$core$JsonToken[JsonToken.FIELD_NAME.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$fasterxml$jackson$core$JsonToken[JsonToken.END_OBJECT.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }

    protected Object _missingToken(JsonParser jsonParser, DeserializationContext deserializationContext) throws JsonProcessingException {
        throw deserializationContext.endOfInputException(handledType());
    }

    @Override // com.fasterxml.jackson.databind.JsonDeserializer
    public Object deserialize(JsonParser jsonParser, DeserializationContext deserializationContext, Object obj) throws IOException, JsonProcessingException {
        Class<?> activeView;
        if (this._injectables != null) {
            injectValues(deserializationContext, obj);
        }
        if (this._unwrappedPropertyHandler != null) {
            return deserializeWithUnwrapped(jsonParser, deserializationContext, obj);
        }
        if (this._externalTypeIdHandler != null) {
            return deserializeWithExternalTypeId(jsonParser, deserializationContext, obj);
        }
        JsonToken currentToken = jsonParser.getCurrentToken();
        if (currentToken == JsonToken.START_OBJECT) {
            currentToken = jsonParser.nextToken();
        }
        if (this._needViewProcesing && (activeView = deserializationContext.getActiveView()) != null) {
            return deserializeWithView(jsonParser, deserializationContext, obj, activeView);
        }
        while (currentToken == JsonToken.FIELD_NAME) {
            String currentName = jsonParser.getCurrentName();
            jsonParser.nextToken();
            SettableBeanProperty find = this._beanProperties.find(currentName);
            if (find != null) {
                try {
                    find.deserializeAndSet(jsonParser, deserializationContext, obj);
                } catch (Exception e) {
                    wrapAndThrow(e, obj, currentName, deserializationContext);
                }
            } else {
                handleUnknownVanilla(jsonParser, deserializationContext, obj, currentName);
            }
            currentToken = jsonParser.nextToken();
        }
        return obj;
    }

    private final Object vanillaDeserialize(JsonParser jsonParser, DeserializationContext deserializationContext, JsonToken jsonToken) throws IOException, JsonProcessingException {
        Object createUsingDefault = this._valueInstantiator.createUsingDefault(deserializationContext);
        while (jsonToken == JsonToken.FIELD_NAME) {
            String currentName = jsonParser.getCurrentName();
            jsonParser.nextToken();
            SettableBeanProperty find = this._beanProperties.find(currentName);
            if (find != null) {
                try {
                    find.deserializeAndSet(jsonParser, deserializationContext, createUsingDefault);
                } catch (Exception e) {
                    wrapAndThrow(e, createUsingDefault, currentName, deserializationContext);
                }
            } else {
                handleUnknownVanilla(jsonParser, deserializationContext, createUsingDefault, currentName);
            }
            jsonToken = jsonParser.nextToken();
        }
        return createUsingDefault;
    }

    @Override // com.fasterxml.jackson.databind.deser.BeanDeserializerBase
    public Object deserializeFromObject(JsonParser jsonParser, DeserializationContext deserializationContext) throws IOException, JsonProcessingException {
        Class<?> activeView;
        Object objectId;
        if (!this._nonStandardCreation) {
            Object createUsingDefault = this._valueInstantiator.createUsingDefault(deserializationContext);
            if (jsonParser.canReadObjectId() && (objectId = jsonParser.getObjectId()) != null) {
                _handleTypedObjectId(jsonParser, deserializationContext, createUsingDefault, objectId);
            }
            if (this._injectables != null) {
                injectValues(deserializationContext, createUsingDefault);
            }
            if (this._needViewProcesing && (activeView = deserializationContext.getActiveView()) != null) {
                return deserializeWithView(jsonParser, deserializationContext, createUsingDefault, activeView);
            }
            JsonToken currentToken = jsonParser.getCurrentToken();
            while (currentToken == JsonToken.FIELD_NAME) {
                String currentName = jsonParser.getCurrentName();
                jsonParser.nextToken();
                SettableBeanProperty find = this._beanProperties.find(currentName);
                if (find != null) {
                    try {
                        find.deserializeAndSet(jsonParser, deserializationContext, createUsingDefault);
                    } catch (Exception e) {
                        wrapAndThrow(e, createUsingDefault, currentName, deserializationContext);
                    }
                } else {
                    handleUnknownVanilla(jsonParser, deserializationContext, createUsingDefault, currentName);
                }
                currentToken = jsonParser.nextToken();
            }
            return createUsingDefault;
        } else if (this._unwrappedPropertyHandler != null) {
            return deserializeWithUnwrapped(jsonParser, deserializationContext);
        } else {
            if (this._externalTypeIdHandler != null) {
                return deserializeWithExternalTypeId(jsonParser, deserializationContext);
            }
            Object deserializeFromObjectUsingNonDefault = deserializeFromObjectUsingNonDefault(jsonParser, deserializationContext);
            if (this._injectables != null) {
                injectValues(deserializationContext, deserializeFromObjectUsingNonDefault);
            }
            return deserializeFromObjectUsingNonDefault;
        }
    }

    @Override // com.fasterxml.jackson.databind.deser.BeanDeserializerBase
    protected Object _deserializeUsingPropertyBased(JsonParser jsonParser, DeserializationContext deserializationContext) throws IOException, JsonProcessingException {
        Object obj;
        PropertyBasedCreator propertyBasedCreator = this._propertyBasedCreator;
        PropertyValueBuffer startBuilding = propertyBasedCreator.startBuilding(jsonParser, deserializationContext, this._objectIdReader);
        JsonToken currentToken = jsonParser.getCurrentToken();
        Object obj2 = null;
        TokenBuffer tokenBuffer = null;
        while (currentToken == JsonToken.FIELD_NAME) {
            String currentName = jsonParser.getCurrentName();
            jsonParser.nextToken();
            SettableBeanProperty findCreatorProperty = propertyBasedCreator.findCreatorProperty(currentName);
            if (findCreatorProperty != null) {
                if (startBuilding.assignParameter(findCreatorProperty.getCreatorIndex(), findCreatorProperty.deserialize(jsonParser, deserializationContext))) {
                    jsonParser.nextToken();
                    try {
                        obj2 = propertyBasedCreator.build(deserializationContext, startBuilding);
                    } catch (Exception e) {
                        wrapAndThrow(e, this._beanType.getRawClass(), currentName, deserializationContext);
                    }
                    if (obj2.getClass() != this._beanType.getRawClass()) {
                        return handlePolymorphic(jsonParser, deserializationContext, obj2, tokenBuffer);
                    }
                    if (tokenBuffer != null) {
                        obj2 = handleUnknownProperties(deserializationContext, obj2, tokenBuffer);
                    }
                    return deserialize(jsonParser, deserializationContext, obj2);
                }
            } else if (!startBuilding.readIdProperty(currentName)) {
                SettableBeanProperty find = this._beanProperties.find(currentName);
                if (find != null) {
                    startBuilding.bufferProperty(find, find.deserialize(jsonParser, deserializationContext));
                } else if (this._ignorableProps != null && this._ignorableProps.contains(currentName)) {
                    handleIgnoredProperty(jsonParser, deserializationContext, handledType(), currentName);
                } else if (this._anySetter != null) {
                    startBuilding.bufferAnyProperty(this._anySetter, currentName, this._anySetter.deserialize(jsonParser, deserializationContext));
                } else {
                    if (tokenBuffer == null) {
                        tokenBuffer = new TokenBuffer(jsonParser);
                    }
                    tokenBuffer.writeFieldName(currentName);
                    tokenBuffer.copyCurrentStructure(jsonParser);
                }
            }
            currentToken = jsonParser.nextToken();
        }
        try {
            obj = propertyBasedCreator.build(deserializationContext, startBuilding);
        } catch (Exception e2) {
            wrapInstantiationProblem(e2, deserializationContext);
            obj = null;
        }
        if (tokenBuffer == null) {
            return obj;
        }
        if (obj.getClass() != this._beanType.getRawClass()) {
            return handlePolymorphic(null, deserializationContext, obj, tokenBuffer);
        }
        return handleUnknownProperties(deserializationContext, obj, tokenBuffer);
    }

    protected final Object deserializeWithView(JsonParser jsonParser, DeserializationContext deserializationContext, Object obj, Class<?> cls) throws IOException, JsonProcessingException {
        JsonToken currentToken = jsonParser.getCurrentToken();
        while (currentToken == JsonToken.FIELD_NAME) {
            String currentName = jsonParser.getCurrentName();
            jsonParser.nextToken();
            SettableBeanProperty find = this._beanProperties.find(currentName);
            if (find == null) {
                handleUnknownVanilla(jsonParser, deserializationContext, obj, currentName);
            } else if (!find.visibleInView(cls)) {
                jsonParser.skipChildren();
            } else {
                try {
                    find.deserializeAndSet(jsonParser, deserializationContext, obj);
                } catch (Exception e) {
                    wrapAndThrow(e, obj, currentName, deserializationContext);
                }
            }
            currentToken = jsonParser.nextToken();
        }
        return obj;
    }

    protected Object deserializeWithUnwrapped(JsonParser jsonParser, DeserializationContext deserializationContext) throws IOException, JsonProcessingException {
        if (this._delegateDeserializer != null) {
            return this._valueInstantiator.createUsingDelegate(deserializationContext, this._delegateDeserializer.deserialize(jsonParser, deserializationContext));
        }
        if (this._propertyBasedCreator != null) {
            return deserializeUsingPropertyBasedWithUnwrapped(jsonParser, deserializationContext);
        }
        TokenBuffer tokenBuffer = new TokenBuffer(jsonParser);
        tokenBuffer.writeStartObject();
        Object createUsingDefault = this._valueInstantiator.createUsingDefault(deserializationContext);
        if (this._injectables != null) {
            injectValues(deserializationContext, createUsingDefault);
        }
        Class<?> activeView = this._needViewProcesing ? deserializationContext.getActiveView() : null;
        while (jsonParser.getCurrentToken() != JsonToken.END_OBJECT) {
            String currentName = jsonParser.getCurrentName();
            jsonParser.nextToken();
            SettableBeanProperty find = this._beanProperties.find(currentName);
            if (find != null) {
                if (activeView == null || find.visibleInView(activeView)) {
                    try {
                        find.deserializeAndSet(jsonParser, deserializationContext, createUsingDefault);
                    } catch (Exception e) {
                        wrapAndThrow(e, createUsingDefault, currentName, deserializationContext);
                    }
                } else {
                    jsonParser.skipChildren();
                }
            } else if (this._ignorableProps == null || !this._ignorableProps.contains(currentName)) {
                tokenBuffer.writeFieldName(currentName);
                tokenBuffer.copyCurrentStructure(jsonParser);
                if (this._anySetter != null) {
                    try {
                        this._anySetter.deserializeAndSet(jsonParser, deserializationContext, createUsingDefault, currentName);
                    } catch (Exception e2) {
                        wrapAndThrow(e2, createUsingDefault, currentName, deserializationContext);
                    }
                }
            } else {
                handleIgnoredProperty(jsonParser, deserializationContext, createUsingDefault, currentName);
            }
            jsonParser.nextToken();
        }
        tokenBuffer.writeEndObject();
        this._unwrappedPropertyHandler.processUnwrapped(jsonParser, deserializationContext, createUsingDefault, tokenBuffer);
        return createUsingDefault;
    }

    protected Object deserializeWithUnwrapped(JsonParser jsonParser, DeserializationContext deserializationContext, Object obj) throws IOException, JsonProcessingException {
        JsonToken currentToken = jsonParser.getCurrentToken();
        if (currentToken == JsonToken.START_OBJECT) {
            currentToken = jsonParser.nextToken();
        }
        TokenBuffer tokenBuffer = new TokenBuffer(jsonParser);
        tokenBuffer.writeStartObject();
        Class<?> activeView = this._needViewProcesing ? deserializationContext.getActiveView() : null;
        while (currentToken == JsonToken.FIELD_NAME) {
            String currentName = jsonParser.getCurrentName();
            SettableBeanProperty find = this._beanProperties.find(currentName);
            jsonParser.nextToken();
            if (find != null) {
                if (activeView == null || find.visibleInView(activeView)) {
                    try {
                        find.deserializeAndSet(jsonParser, deserializationContext, obj);
                    } catch (Exception e) {
                        wrapAndThrow(e, obj, currentName, deserializationContext);
                    }
                } else {
                    jsonParser.skipChildren();
                }
            } else if (this._ignorableProps == null || !this._ignorableProps.contains(currentName)) {
                tokenBuffer.writeFieldName(currentName);
                tokenBuffer.copyCurrentStructure(jsonParser);
                if (this._anySetter != null) {
                    this._anySetter.deserializeAndSet(jsonParser, deserializationContext, obj, currentName);
                }
            } else {
                handleIgnoredProperty(jsonParser, deserializationContext, obj, currentName);
            }
            currentToken = jsonParser.nextToken();
        }
        tokenBuffer.writeEndObject();
        this._unwrappedPropertyHandler.processUnwrapped(jsonParser, deserializationContext, obj, tokenBuffer);
        return obj;
    }

    /* JADX WARNING: Code restructure failed: missing block: B:12:0x003d, code lost:
        if (r4 != com.fasterxml.jackson.core.JsonToken.FIELD_NAME) goto L_0x004a;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:13:0x003f, code lost:
        r7.nextToken();
        r2.copyCurrentStructure(r7);
        r4 = r7.nextToken();
     */
    /* JADX WARNING: Code restructure failed: missing block: B:14:0x004a, code lost:
        r2.writeEndObject();
     */
    /* JADX WARNING: Code restructure failed: missing block: B:15:0x0057, code lost:
        if (r0.getClass() != r6._beanType.getRawClass()) goto L_0x0060;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:17:0x005f, code lost:
        return r6._unwrappedPropertyHandler.processUnwrapped(r7, r8, r0, r2);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:18:0x0060, code lost:
        r2.close();
     */
    /* JADX WARNING: Code restructure failed: missing block: B:19:0x0069, code lost:
        throw r8.mappingException("Can not create polymorphic instances with unwrapped values");
     */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    protected java.lang.Object deserializeUsingPropertyBasedWithUnwrapped(com.fasterxml.jackson.core.JsonParser r7, com.fasterxml.jackson.databind.DeserializationContext r8) throws java.io.IOException, com.fasterxml.jackson.core.JsonProcessingException {
        /*
            r6 = this;
            com.fasterxml.jackson.databind.deser.impl.PropertyBasedCreator r0 = r6._propertyBasedCreator
            com.fasterxml.jackson.databind.deser.impl.ObjectIdReader r1 = r6._objectIdReader
            com.fasterxml.jackson.databind.deser.impl.PropertyValueBuffer r1 = r0.startBuilding(r7, r8, r1)
            com.fasterxml.jackson.databind.util.TokenBuffer r2 = new com.fasterxml.jackson.databind.util.TokenBuffer
            r2.<init>(r7)
            r2.writeStartObject()
            com.fasterxml.jackson.core.JsonToken r3 = r7.getCurrentToken()
        L_0x0014:
            com.fasterxml.jackson.core.JsonToken r4 = com.fasterxml.jackson.core.JsonToken.FIELD_NAME
            if (r3 != r4) goto L_0x00bb
            java.lang.String r3 = r7.getCurrentName()
            r7.nextToken()
            com.fasterxml.jackson.databind.deser.SettableBeanProperty r4 = r0.findCreatorProperty(r3)
            if (r4 == 0) goto L_0x0075
            java.lang.Object r5 = r4.deserialize(r7, r8)
            int r4 = r4.getCreatorIndex()
            boolean r4 = r1.assignParameter(r4, r5)
            if (r4 == 0) goto L_0x00b5
            com.fasterxml.jackson.core.JsonToken r4 = r7.nextToken()
            java.lang.Object r0 = r0.build(r8, r1)     // Catch: Exception -> 0x006a
        L_0x003b:
            com.fasterxml.jackson.core.JsonToken r1 = com.fasterxml.jackson.core.JsonToken.FIELD_NAME
            if (r4 != r1) goto L_0x004a
            r7.nextToken()
            r2.copyCurrentStructure(r7)
            com.fasterxml.jackson.core.JsonToken r4 = r7.nextToken()
            goto L_0x003b
        L_0x004a:
            r2.writeEndObject()
            java.lang.Class r1 = r0.getClass()
            com.fasterxml.jackson.databind.JavaType r3 = r6._beanType
            java.lang.Class r3 = r3.getRawClass()
            if (r1 != r3) goto L_0x0060
            com.fasterxml.jackson.databind.deser.impl.UnwrappedPropertyHandler r1 = r6._unwrappedPropertyHandler
            java.lang.Object r7 = r1.processUnwrapped(r7, r8, r0, r2)
            return r7
        L_0x0060:
            r2.close()
            java.lang.String r7 = "Can not create polymorphic instances with unwrapped values"
            com.fasterxml.jackson.databind.JsonMappingException r7 = r8.mappingException(r7)
            throw r7
        L_0x006a:
            r4 = move-exception
            com.fasterxml.jackson.databind.JavaType r5 = r6._beanType
            java.lang.Class r5 = r5.getRawClass()
            r6.wrapAndThrow(r4, r5, r3, r8)
            goto L_0x00b5
        L_0x0075:
            boolean r4 = r1.readIdProperty(r3)
            if (r4 == 0) goto L_0x007c
            goto L_0x00b5
        L_0x007c:
            com.fasterxml.jackson.databind.deser.impl.BeanPropertyMap r4 = r6._beanProperties
            com.fasterxml.jackson.databind.deser.SettableBeanProperty r4 = r4.find(r3)
            if (r4 == 0) goto L_0x008c
            java.lang.Object r3 = r4.deserialize(r7, r8)
            r1.bufferProperty(r4, r3)
            goto L_0x00b5
        L_0x008c:
            java.util.HashSet r4 = r6._ignorableProps
            if (r4 == 0) goto L_0x00a0
            java.util.HashSet r4 = r6._ignorableProps
            boolean r4 = r4.contains(r3)
            if (r4 == 0) goto L_0x00a0
            java.lang.Class r4 = r6.handledType()
            r6.handleIgnoredProperty(r7, r8, r4, r3)
            goto L_0x00b5
        L_0x00a0:
            r2.writeFieldName(r3)
            r2.copyCurrentStructure(r7)
            com.fasterxml.jackson.databind.deser.SettableAnyProperty r4 = r6._anySetter
            if (r4 == 0) goto L_0x00b5
            com.fasterxml.jackson.databind.deser.SettableAnyProperty r4 = r6._anySetter
            com.fasterxml.jackson.databind.deser.SettableAnyProperty r5 = r6._anySetter
            java.lang.Object r5 = r5.deserialize(r7, r8)
            r1.bufferAnyProperty(r4, r3, r5)
        L_0x00b5:
            com.fasterxml.jackson.core.JsonToken r3 = r7.nextToken()
            goto L_0x0014
        L_0x00bb:
            java.lang.Object r0 = r0.build(r8, r1)     // Catch: Exception -> 0x00c6
            com.fasterxml.jackson.databind.deser.impl.UnwrappedPropertyHandler r1 = r6._unwrappedPropertyHandler
            java.lang.Object r7 = r1.processUnwrapped(r7, r8, r0, r2)
            return r7
        L_0x00c6:
            r7 = move-exception
            r6.wrapInstantiationProblem(r7, r8)
            r7 = 0
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: com.fasterxml.jackson.databind.deser.BeanDeserializer.deserializeUsingPropertyBasedWithUnwrapped(com.fasterxml.jackson.core.JsonParser, com.fasterxml.jackson.databind.DeserializationContext):java.lang.Object");
    }

    protected Object deserializeWithExternalTypeId(JsonParser jsonParser, DeserializationContext deserializationContext) throws IOException, JsonProcessingException {
        if (this._propertyBasedCreator != null) {
            return deserializeUsingPropertyBasedWithExternalTypeId(jsonParser, deserializationContext);
        }
        return deserializeWithExternalTypeId(jsonParser, deserializationContext, this._valueInstantiator.createUsingDefault(deserializationContext));
    }

    protected Object deserializeWithExternalTypeId(JsonParser jsonParser, DeserializationContext deserializationContext, Object obj) throws IOException, JsonProcessingException {
        Class<?> activeView = this._needViewProcesing ? deserializationContext.getActiveView() : null;
        ExternalTypeHandler start = this._externalTypeIdHandler.start();
        JsonToken currentToken = jsonParser.getCurrentToken();
        while (currentToken == JsonToken.FIELD_NAME) {
            String currentName = jsonParser.getCurrentName();
            jsonParser.nextToken();
            SettableBeanProperty find = this._beanProperties.find(currentName);
            if (find != null) {
                if (jsonParser.getCurrentToken().isScalarValue()) {
                    start.handleTypePropertyValue(jsonParser, deserializationContext, currentName, obj);
                }
                if (activeView == null || find.visibleInView(activeView)) {
                    try {
                        find.deserializeAndSet(jsonParser, deserializationContext, obj);
                    } catch (Exception e) {
                        wrapAndThrow(e, obj, currentName, deserializationContext);
                    }
                } else {
                    jsonParser.skipChildren();
                }
            } else if (this._ignorableProps != null && this._ignorableProps.contains(currentName)) {
                handleIgnoredProperty(jsonParser, deserializationContext, obj, currentName);
            } else if (!start.handlePropertyValue(jsonParser, deserializationContext, currentName, obj)) {
                if (this._anySetter != null) {
                    try {
                        this._anySetter.deserializeAndSet(jsonParser, deserializationContext, obj, currentName);
                    } catch (Exception e2) {
                        wrapAndThrow(e2, obj, currentName, deserializationContext);
                    }
                } else {
                    handleUnknownProperty(jsonParser, deserializationContext, obj, currentName);
                }
            }
            currentToken = jsonParser.nextToken();
        }
        return start.complete(jsonParser, deserializationContext, obj);
    }

    /* JADX WARNING: Code restructure failed: missing block: B:14:0x004c, code lost:
        if (r5 != com.fasterxml.jackson.core.JsonToken.FIELD_NAME) goto L_0x0059;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:15:0x004e, code lost:
        r8.nextToken();
        r3.copyCurrentStructure(r8);
        r5 = r8.nextToken();
     */
    /* JADX WARNING: Code restructure failed: missing block: B:17:0x0063, code lost:
        if (r1.getClass() != r7._beanType.getRawClass()) goto L_0x006a;
     */
    /* JADX WARNING: Code restructure failed: missing block: B:19:0x0069, code lost:
        return r0.complete(r8, r9, r1);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:21:0x0070, code lost:
        throw r9.mappingException("Can not create polymorphic instances with unwrapped values");
     */
    /* Code decompiled incorrectly, please refer to instructions dump. */
    protected java.lang.Object deserializeUsingPropertyBasedWithExternalTypeId(com.fasterxml.jackson.core.JsonParser r8, com.fasterxml.jackson.databind.DeserializationContext r9) throws java.io.IOException, com.fasterxml.jackson.core.JsonProcessingException {
        /*
            r7 = this;
            com.fasterxml.jackson.databind.deser.impl.ExternalTypeHandler r0 = r7._externalTypeIdHandler
            com.fasterxml.jackson.databind.deser.impl.ExternalTypeHandler r0 = r0.start()
            com.fasterxml.jackson.databind.deser.impl.PropertyBasedCreator r1 = r7._propertyBasedCreator
            com.fasterxml.jackson.databind.deser.impl.ObjectIdReader r2 = r7._objectIdReader
            com.fasterxml.jackson.databind.deser.impl.PropertyValueBuffer r2 = r1.startBuilding(r8, r9, r2)
            com.fasterxml.jackson.databind.util.TokenBuffer r3 = new com.fasterxml.jackson.databind.util.TokenBuffer
            r3.<init>(r8)
            r3.writeStartObject()
            com.fasterxml.jackson.core.JsonToken r4 = r8.getCurrentToken()
        L_0x001a:
            com.fasterxml.jackson.core.JsonToken r5 = com.fasterxml.jackson.core.JsonToken.FIELD_NAME
            r6 = 0
            if (r4 != r5) goto L_0x00c3
            java.lang.String r4 = r8.getCurrentName()
            r8.nextToken()
            com.fasterxml.jackson.databind.deser.SettableBeanProperty r5 = r1.findCreatorProperty(r4)
            if (r5 == 0) goto L_0x007c
            boolean r6 = r0.handlePropertyValue(r8, r9, r4, r2)
            if (r6 == 0) goto L_0x0034
            goto L_0x00bd
        L_0x0034:
            java.lang.Object r6 = r5.deserialize(r8, r9)
            int r5 = r5.getCreatorIndex()
            boolean r5 = r2.assignParameter(r5, r6)
            if (r5 == 0) goto L_0x00bd
            com.fasterxml.jackson.core.JsonToken r5 = r8.nextToken()
            java.lang.Object r1 = r1.build(r9, r2)     // Catch: Exception -> 0x0071
        L_0x004a:
            com.fasterxml.jackson.core.JsonToken r2 = com.fasterxml.jackson.core.JsonToken.FIELD_NAME
            if (r5 != r2) goto L_0x0059
            r8.nextToken()
            r3.copyCurrentStructure(r8)
            com.fasterxml.jackson.core.JsonToken r5 = r8.nextToken()
            goto L_0x004a
        L_0x0059:
            java.lang.Class r2 = r1.getClass()
            com.fasterxml.jackson.databind.JavaType r3 = r7._beanType
            java.lang.Class r3 = r3.getRawClass()
            if (r2 != r3) goto L_0x006a
            java.lang.Object r8 = r0.complete(r8, r9, r1)
            return r8
        L_0x006a:
            java.lang.String r8 = "Can not create polymorphic instances with unwrapped values"
            com.fasterxml.jackson.databind.JsonMappingException r8 = r9.mappingException(r8)
            throw r8
        L_0x0071:
            r5 = move-exception
            com.fasterxml.jackson.databind.JavaType r6 = r7._beanType
            java.lang.Class r6 = r6.getRawClass()
            r7.wrapAndThrow(r5, r6, r4, r9)
            goto L_0x00bd
        L_0x007c:
            boolean r5 = r2.readIdProperty(r4)
            if (r5 == 0) goto L_0x0083
            goto L_0x00bd
        L_0x0083:
            com.fasterxml.jackson.databind.deser.impl.BeanPropertyMap r5 = r7._beanProperties
            com.fasterxml.jackson.databind.deser.SettableBeanProperty r5 = r5.find(r4)
            if (r5 == 0) goto L_0x0093
            java.lang.Object r4 = r5.deserialize(r8, r9)
            r2.bufferProperty(r5, r4)
            goto L_0x00bd
        L_0x0093:
            boolean r5 = r0.handlePropertyValue(r8, r9, r4, r6)
            if (r5 == 0) goto L_0x009a
            goto L_0x00bd
        L_0x009a:
            java.util.HashSet r5 = r7._ignorableProps
            if (r5 == 0) goto L_0x00ae
            java.util.HashSet r5 = r7._ignorableProps
            boolean r5 = r5.contains(r4)
            if (r5 == 0) goto L_0x00ae
            java.lang.Class r5 = r7.handledType()
            r7.handleIgnoredProperty(r8, r9, r5, r4)
            goto L_0x00bd
        L_0x00ae:
            com.fasterxml.jackson.databind.deser.SettableAnyProperty r5 = r7._anySetter
            if (r5 == 0) goto L_0x00bd
            com.fasterxml.jackson.databind.deser.SettableAnyProperty r5 = r7._anySetter
            com.fasterxml.jackson.databind.deser.SettableAnyProperty r6 = r7._anySetter
            java.lang.Object r6 = r6.deserialize(r8, r9)
            r2.bufferAnyProperty(r5, r4, r6)
        L_0x00bd:
            com.fasterxml.jackson.core.JsonToken r4 = r8.nextToken()
            goto L_0x001a
        L_0x00c3:
            java.lang.Object r8 = r0.complete(r8, r9, r2, r1)     // Catch: Exception -> 0x00c8
            return r8
        L_0x00c8:
            r8 = move-exception
            r7.wrapInstantiationProblem(r8, r9)
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.fasterxml.jackson.databind.deser.BeanDeserializer.deserializeUsingPropertyBasedWithExternalTypeId(com.fasterxml.jackson.core.JsonParser, com.fasterxml.jackson.databind.DeserializationContext):java.lang.Object");
    }
}
