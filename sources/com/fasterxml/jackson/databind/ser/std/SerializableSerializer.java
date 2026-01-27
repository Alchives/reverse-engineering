package com.fasterxml.jackson.databind.ser.std;

import com.fasterxml.jackson.core.JsonGenerationException;
import com.fasterxml.jackson.core.JsonGenerator;
import com.fasterxml.jackson.databind.JavaType;
import com.fasterxml.jackson.databind.JsonMappingException;
import com.fasterxml.jackson.databind.JsonSerializable;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializerProvider;
import com.fasterxml.jackson.databind.annotation.JacksonStdImpl;
import com.fasterxml.jackson.databind.jsonFormatVisitors.JsonFormatVisitorWrapper;
import com.fasterxml.jackson.databind.jsontype.TypeSerializer;
import java.io.IOException;
import java.util.concurrent.atomic.AtomicReference;

@JacksonStdImpl
/* loaded from: classes.dex */
public class SerializableSerializer extends StdSerializer<JsonSerializable> {
    public static final SerializableSerializer instance = new SerializableSerializer();
    private static final AtomicReference<ObjectMapper> _mapperReference = new AtomicReference<>();

    protected SerializableSerializer() {
        super(JsonSerializable.class);
    }

    public void serialize(JsonSerializable jsonSerializable, JsonGenerator jsonGenerator, SerializerProvider serializerProvider) throws IOException, JsonGenerationException {
        jsonSerializable.serialize(jsonGenerator, serializerProvider);
    }

    public final void serializeWithType(JsonSerializable jsonSerializable, JsonGenerator jsonGenerator, SerializerProvider serializerProvider, TypeSerializer typeSerializer) throws IOException, JsonGenerationException {
        jsonSerializable.serializeWithType(jsonGenerator, serializerProvider, typeSerializer);
    }

    /* JADX WARNING: Removed duplicated region for block: B:25:0x004c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARNING: Removed duplicated region for block: B:27:0x0064 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // com.fasterxml.jackson.databind.ser.std.StdSerializer, com.fasterxml.jackson.databind.jsonschema.SchemaAware
    /* Code decompiled incorrectly, please refer to instructions dump. */
    public com.fasterxml.jackson.databind.JsonNode getSchema(com.fasterxml.jackson.databind.SerializerProvider r6, java.lang.reflect.Type r7) throws com.fasterxml.jackson.databind.JsonMappingException {
        /*
            r5 = this;
            com.fasterxml.jackson.databind.node.ObjectNode r6 = r5.createObjectNode()
            r0 = 0
            if (r7 == 0) goto L_0x0042
            java.lang.Class r7 = com.fasterxml.jackson.databind.type.TypeFactory.rawClass(r7)
            java.lang.Class<com.fasterxml.jackson.databind.jsonschema.JsonSerializableSchema> r1 = com.fasterxml.jackson.databind.jsonschema.JsonSerializableSchema.class
            boolean r1 = r7.isAnnotationPresent(r1)
            if (r1 == 0) goto L_0x0042
            java.lang.Class<com.fasterxml.jackson.databind.jsonschema.JsonSerializableSchema> r1 = com.fasterxml.jackson.databind.jsonschema.JsonSerializableSchema.class
            java.lang.annotation.Annotation r7 = r7.getAnnotation(r1)
            com.fasterxml.jackson.databind.jsonschema.JsonSerializableSchema r7 = (com.fasterxml.jackson.databind.jsonschema.JsonSerializableSchema) r7
            java.lang.String r1 = r7.schemaType()
            java.lang.String r2 = r7.schemaObjectPropertiesDefinition()
            java.lang.String r3 = "##irrelevant"
            boolean r2 = r3.equals(r2)
            if (r2 != 0) goto L_0x0030
            java.lang.String r2 = r7.schemaObjectPropertiesDefinition()
            goto L_0x0031
        L_0x0030:
            r2 = r0
        L_0x0031:
            java.lang.String r4 = r7.schemaItemDefinition()
            boolean r3 = r3.equals(r4)
            if (r3 != 0) goto L_0x003f
            java.lang.String r0 = r7.schemaItemDefinition()
        L_0x003f:
            r7 = r0
            r0 = r2
            goto L_0x0045
        L_0x0042:
            java.lang.String r1 = "any"
            r7 = r0
        L_0x0045:
            java.lang.String r2 = "type"
            r6.put(r2, r1)
            if (r0 == 0) goto L_0x0062
            java.lang.String r1 = "properties"
            com.fasterxml.jackson.databind.ObjectMapper r2 = _getObjectMapper()     // Catch: IOException -> 0x005a
            com.fasterxml.jackson.databind.JsonNode r0 = r2.readTree(r0)     // Catch: IOException -> 0x005a
            r6.put(r1, r0)     // Catch: IOException -> 0x005a
            goto L_0x0062
        L_0x005a:
            com.fasterxml.jackson.databind.JsonMappingException r6 = new com.fasterxml.jackson.databind.JsonMappingException
            java.lang.String r7 = "Failed to parse @JsonSerializableSchema.schemaObjectPropertiesDefinition value"
            r6.<init>(r7)
            throw r6
        L_0x0062:
            if (r7 == 0) goto L_0x007a
            java.lang.String r0 = "items"
            com.fasterxml.jackson.databind.ObjectMapper r1 = _getObjectMapper()     // Catch: IOException -> 0x0072
            com.fasterxml.jackson.databind.JsonNode r7 = r1.readTree(r7)     // Catch: IOException -> 0x0072
            r6.put(r0, r7)     // Catch: IOException -> 0x0072
            goto L_0x007a
        L_0x0072:
            com.fasterxml.jackson.databind.JsonMappingException r6 = new com.fasterxml.jackson.databind.JsonMappingException
            java.lang.String r7 = "Failed to parse @JsonSerializableSchema.schemaItemDefinition value"
            r6.<init>(r7)
            throw r6
        L_0x007a:
            return r6
        */
        throw new UnsupportedOperationException("Method not decompiled: com.fasterxml.jackson.databind.ser.std.SerializableSerializer.getSchema(com.fasterxml.jackson.databind.SerializerProvider, java.lang.reflect.Type):com.fasterxml.jackson.databind.JsonNode");
    }

    private static final synchronized ObjectMapper _getObjectMapper() {
        ObjectMapper objectMapper;
        synchronized (SerializableSerializer.class) {
            AtomicReference<ObjectMapper> atomicReference = _mapperReference;
            objectMapper = atomicReference.get();
            if (objectMapper == null) {
                objectMapper = new ObjectMapper();
                atomicReference.set(objectMapper);
            }
        }
        return objectMapper;
    }

    @Override // com.fasterxml.jackson.databind.ser.std.StdSerializer, com.fasterxml.jackson.databind.JsonSerializer, com.fasterxml.jackson.databind.jsonFormatVisitors.JsonFormatVisitable
    public void acceptJsonFormatVisitor(JsonFormatVisitorWrapper jsonFormatVisitorWrapper, JavaType javaType) throws JsonMappingException {
        jsonFormatVisitorWrapper.expectAnyFormat(javaType);
    }
}
