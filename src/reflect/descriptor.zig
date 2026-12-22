const std = @import("std");
const schema = @import("../schema.zig");
const parser = @import("../parser.zig");
const registry_mod = @import("../registry.zig");
const dynamic = @import("../dynamic.zig");
const wire = @import("../wire.zig");

const Reflection = @import("../reflect.zig").Reflection;
const Error = @import("../reflect.zig").Error;

const DefaultTag = std.meta.Tag(dynamic.DefaultValue);
const OptionTag = std.meta.Tag(schema.OptionValue);

const helpers = @import("helpers.zig");
const messageDirectlyContainsField = helpers.messageDirectlyContainsField;
const messageDirectlyContainsOneof = helpers.messageDirectlyContainsOneof;
const containingMessageForMessage = helpers.containingMessageForMessage;
const containingMessageForEnum = helpers.containingMessageForEnum;
const extensionScopeMessageInFile = helpers.extensionScopeMessageInFile;
const extensionScope = helpers.extensionScope;
const messageFullNameInFileAlloc = helpers.messageFullNameInFileAlloc;
const enumFullNameInFileAlloc = helpers.enumFullNameInFileAlloc;
const qualifyFileSymbolAlloc = helpers.qualifyFileSymbolAlloc;
const joinNameAlloc = helpers.joinNameAlloc;

pub fn message(self: Reflection, name: []const u8) Error!*const schema.MessageDescriptor {
    return self.registry.findMessage(name, null) orelse error.UnknownMessage;
}

pub fn messageName(_: Reflection, descriptor: *const schema.MessageDescriptor) []const u8 {
    return descriptor.name;
}

pub fn messageIsDeprecated(_: Reflection, descriptor: *const schema.MessageDescriptor) bool {
    return schema.optionBool(descriptor.options.items, "deprecated") orelse false;
}

pub fn messageIsPlaceholder(_: Reflection, _: *const schema.MessageDescriptor) bool {
    return false;
}

pub fn messageNoStandardDescriptorAccessor(_: Reflection, descriptor: *const schema.MessageDescriptor) bool {
    return descriptor.noStandardDescriptorAccessor();
}

pub fn messageDeprecatedLegacyJsonFieldConflicts(_: Reflection, descriptor: *const schema.MessageDescriptor) bool {
    return descriptor.deprecatedLegacyJsonFieldConflicts();
}

pub fn messageIsMapEntry(_: Reflection, descriptor: *const schema.MessageDescriptor) bool {
    return descriptor.isMapEntry();
}

pub fn messageIsMessageSetWireFormat(_: Reflection, descriptor: *const schema.MessageDescriptor) bool {
    return descriptor.messageSetWireFormat();
}

pub fn messageOptions(_: Reflection, descriptor: *const schema.MessageDescriptor) []const schema.FieldOption {
    return descriptor.options.items;
}

pub fn messageHasExplicitFeatures(_: Reflection, descriptor: *const schema.MessageDescriptor) bool {
    return descriptor.features != null;
}

pub fn messageExplicitFeatures(_: Reflection, descriptor: *const schema.MessageDescriptor) Error!schema.FeatureSet {
    return descriptor.features orelse error.MissingField;
}

pub fn messageFullName(self: Reflection, descriptor: *const schema.MessageDescriptor) Error![]u8 {
    const owner_file = try self.fileOfMessage(descriptor);
    return try messageFullNameInFileAlloc(self.allocator, owner_file, descriptor) orelse error.UnknownMessage;
}

pub fn messageWellKnownType(self: Reflection, descriptor: *const schema.MessageDescriptor) Error!schema.WellKnownType {
    const full_name = try self.messageFullName(descriptor);
    defer self.allocator.free(full_name);
    return schema.wellKnownTypeFromFullName(full_name);
}

pub fn messageIsWellKnownType(self: Reflection, descriptor: *const schema.MessageDescriptor) Error!bool {
    return (try self.messageWellKnownType(descriptor)) != .unspecified;
}

pub fn messageIndex(self: Reflection, descriptor: *const schema.MessageDescriptor) Error!usize {
    const owner_file = try self.fileOfMessage(descriptor);
    if (containingMessageForMessage(owner_file, descriptor)) |parent| {
        for (parent.messages.items, 0..) |*candidate, index| {
            if (candidate == descriptor) return index;
        }
    } else {
        for (owner_file.messages.items, 0..) |*candidate, index| {
            if (candidate == descriptor) return index;
        }
    }
    return error.UnknownMessage;
}

pub fn messageContainingType(self: Reflection, descriptor: *const schema.MessageDescriptor) Error!?*const schema.MessageDescriptor {
    const owner_file = try self.fileOfMessage(descriptor);
    return containingMessageForMessage(owner_file, descriptor);
}

pub fn fileOfMessage(self: Reflection, descriptor: *const schema.MessageDescriptor) Error!*const schema.FileDescriptor {
    return self.registry.fileContainingMessage(descriptor) orelse error.UnknownMessage;
}

pub fn messageContainingFile(self: Reflection, descriptor: *const schema.MessageDescriptor) Error!*const schema.FileDescriptor {
    return try self.fileOfMessage(descriptor);
}

pub fn messageFieldCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
    return descriptor.fieldCount();
}

pub fn messageFieldAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!*const schema.FieldDescriptor {
    return descriptor.fieldAt(index) orelse error.UnknownField;
}

pub fn fieldIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!usize {
    for (descriptor.fields.items, 0..) |*candidate, index| {
        if (candidate == field) return index;
    }
    return error.UnknownField;
}

pub fn messageFieldIndex(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!usize {
    return try self.fieldIndex(descriptor, field);
}

pub fn messageExtensionCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
    return descriptor.extensionCount();
}

pub fn messageExtensionAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!*const schema.FieldDescriptor {
    return descriptor.extensionAt(index) orelse error.UnknownField;
}

pub fn messageExtension(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.FieldDescriptor {
    return descriptor.findExtension(name) orelse error.UnknownField;
}

pub fn messageExtensionByLowercaseName(_: Reflection, descriptor: *const schema.MessageDescriptor, lowercase_name: []const u8) Error!*const schema.FieldDescriptor {
    return descriptor.findExtensionByLowercaseName(lowercase_name) orelse error.UnknownField;
}

pub fn messageExtensionByCamelcaseName(_: Reflection, descriptor: *const schema.MessageDescriptor, camelcase_name: []const u8) Error!*const schema.FieldDescriptor {
    return descriptor.findExtensionByCamelcaseName(camelcase_name) orelse error.UnknownField;
}

pub fn messageExtensionIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!usize {
    for (descriptor.extensions.items, 0..) |*candidate, index| {
        if (candidate == field) return index;
    }
    return error.UnknownField;
}

pub fn messageOneofCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
    return descriptor.oneofCount();
}

pub fn messageRealOneofCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
    return descriptor.realOneofCount();
}

pub fn messageOneofAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!*const schema.OneofDescriptor {
    return descriptor.oneofAt(index) orelse error.UnknownField;
}

pub fn messageRealOneofAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!*const schema.OneofDescriptor {
    return descriptor.realOneofAt(index) orelse error.UnknownField;
}

pub fn oneofIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!usize {
    for (descriptor.oneofs.items, 0..) |*candidate, index| {
        if (candidate == oneof) return index;
    }
    return error.UnknownField;
}

pub fn messageOneofIndex(self: Reflection, descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!usize {
    return try self.oneofIndex(descriptor, oneof);
}

pub fn realOneofIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!usize {
    var seen: usize = 0;
    for (descriptor.oneofs.items) |*candidate| {
        if (descriptor.oneofIsSynthetic(candidate)) continue;
        if (candidate == oneof) return seen;
        seen += 1;
    }
    return error.UnknownField;
}

pub fn messageRealOneofIndex(self: Reflection, descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!usize {
    return try self.realOneofIndex(descriptor, oneof);
}

pub fn messageNestedMessageCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
    return descriptor.nestedMessageCount();
}

pub fn messageNestedMessageAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!*const schema.MessageDescriptor {
    return descriptor.nestedMessageAt(index) orelse error.UnknownMessage;
}

pub fn messageNestedMessage(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.MessageDescriptor {
    return descriptor.findMessage(name) orelse error.UnknownMessage;
}

pub fn messageNestedMessageIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, nested: *const schema.MessageDescriptor) Error!usize {
    for (descriptor.messages.items, 0..) |*candidate, index| {
        if (candidate == nested) return index;
    }
    return error.UnknownMessage;
}

pub fn messageNestedMessageDeep(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.MessageDescriptor {
    return descriptor.findMessageDeep(name) orelse error.UnknownMessage;
}

pub fn messageNestedEnumCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
    return descriptor.nestedEnumCount();
}

pub fn messageNestedEnumAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!*const schema.EnumDescriptor {
    return descriptor.nestedEnumAt(index) orelse error.UnknownEnum;
}

pub fn messageNestedEnum(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.EnumDescriptor {
    return descriptor.findEnum(name) orelse error.UnknownEnum;
}

pub fn messageNestedEnumIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, nested: *const schema.EnumDescriptor) Error!usize {
    for (descriptor.enums.items, 0..) |*candidate, index| {
        if (candidate == nested) return index;
    }
    return error.UnknownEnum;
}

pub fn messageNestedEnumValue(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.EnumValueDescriptor {
    return descriptor.findEnumValue(name) orelse error.UnknownEnum;
}

pub fn messageNestedEnumDeep(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.EnumDescriptor {
    return descriptor.findEnumDeep(name) orelse error.UnknownEnum;
}

pub fn enumeration(self: Reflection, name: []const u8) Error!*const schema.EnumDescriptor {
    return self.registry.findEnum(name, null) orelse error.UnknownEnum;
}

pub fn enumName(_: Reflection, descriptor: *const schema.EnumDescriptor) []const u8 {
    return descriptor.name;
}

pub fn enumIsDeprecated(_: Reflection, descriptor: *const schema.EnumDescriptor) bool {
    return schema.optionBool(descriptor.options.items, "deprecated") orelse false;
}

pub fn enumIsPlaceholder(_: Reflection, _: *const schema.EnumDescriptor) bool {
    return false;
}

pub fn enumDeprecatedLegacyJsonFieldConflicts(_: Reflection, descriptor: *const schema.EnumDescriptor) bool {
    return descriptor.deprecatedLegacyJsonFieldConflicts();
}

pub fn enumOptions(_: Reflection, descriptor: *const schema.EnumDescriptor) []const schema.FieldOption {
    return descriptor.options.items;
}

pub fn enumHasExplicitFeatures(_: Reflection, descriptor: *const schema.EnumDescriptor) bool {
    return descriptor.features != null;
}

pub fn enumExplicitFeatures(_: Reflection, descriptor: *const schema.EnumDescriptor) Error!schema.FeatureSet {
    return descriptor.features orelse error.MissingField;
}

pub fn enumFullName(self: Reflection, descriptor: *const schema.EnumDescriptor) Error![]u8 {
    const owner_file = try self.fileOfEnum(descriptor);
    return try enumFullNameInFileAlloc(self.allocator, owner_file, descriptor) orelse error.UnknownEnum;
}

pub fn enumIndex(self: Reflection, descriptor: *const schema.EnumDescriptor) Error!usize {
    const owner_file = try self.fileOfEnum(descriptor);
    if (containingMessageForEnum(owner_file, descriptor)) |parent| {
        for (parent.enums.items, 0..) |*candidate, index| {
            if (candidate == descriptor) return index;
        }
    } else {
        for (owner_file.enums.items, 0..) |*candidate, index| {
            if (candidate == descriptor) return index;
        }
    }
    return error.UnknownEnum;
}

pub fn enumContainingType(self: Reflection, descriptor: *const schema.EnumDescriptor) Error!?*const schema.MessageDescriptor {
    const owner_file = try self.fileOfEnum(descriptor);
    return containingMessageForEnum(owner_file, descriptor);
}

pub fn fileOfEnum(self: Reflection, descriptor: *const schema.EnumDescriptor) Error!*const schema.FileDescriptor {
    return self.registry.fileContainingEnum(descriptor) orelse error.UnknownEnum;
}

pub fn enumContainingFile(self: Reflection, descriptor: *const schema.EnumDescriptor) Error!*const schema.FileDescriptor {
    return try self.fileOfEnum(descriptor);
}

pub fn enumValueName(_: Reflection, descriptor: *const schema.EnumValueDescriptor) []const u8 {
    return descriptor.name;
}

pub fn enumValueNumber(_: Reflection, descriptor: *const schema.EnumValueDescriptor) i32 {
    return descriptor.number;
}

pub fn enumValueIsDeprecated(_: Reflection, descriptor: *const schema.EnumValueDescriptor) bool {
    return schema.optionBool(descriptor.options.items, "deprecated") orelse false;
}

pub fn enumValueIsDebugRedacted(_: Reflection, descriptor: *const schema.EnumValueDescriptor) bool {
    return descriptor.isDebugRedacted();
}

pub fn enumValueOptions(_: Reflection, descriptor: *const schema.EnumValueDescriptor) []const schema.FieldOption {
    return descriptor.options.items;
}

pub fn enumValueHasFeatureSupport(_: Reflection, descriptor: *const schema.EnumValueDescriptor) bool {
    return descriptor.feature_support != null;
}

pub fn enumValueFeatureSupport(_: Reflection, descriptor: *const schema.EnumValueDescriptor) Error!schema.FeatureSupport {
    return descriptor.feature_support orelse error.MissingField;
}

pub fn featureSupportHasEditionIntroduced(_: Reflection, support: schema.FeatureSupport) bool {
    return support.edition_introduced != null;
}

pub fn featureSupportEditionIntroduced(_: Reflection, support: schema.FeatureSupport) Error!schema.Edition {
    return support.edition_introduced orelse error.MissingField;
}

pub fn featureSupportHasEditionDeprecated(_: Reflection, support: schema.FeatureSupport) bool {
    return support.edition_deprecated != null;
}

pub fn featureSupportEditionDeprecated(_: Reflection, support: schema.FeatureSupport) Error!schema.Edition {
    return support.edition_deprecated orelse error.MissingField;
}

pub fn featureSupportHasDeprecationWarning(_: Reflection, support: schema.FeatureSupport) bool {
    return support.deprecation_warning.len != 0;
}

pub fn featureSupportDeprecationWarning(_: Reflection, support: schema.FeatureSupport) []const u8 {
    return support.deprecation_warning;
}

pub fn featureSupportHasEditionRemoved(_: Reflection, support: schema.FeatureSupport) bool {
    return support.edition_removed != null;
}

pub fn featureSupportEditionRemoved(_: Reflection, support: schema.FeatureSupport) Error!schema.Edition {
    return support.edition_removed orelse error.MissingField;
}

pub fn featureSupportHasRemovalError(_: Reflection, support: schema.FeatureSupport) bool {
    return support.removal_error.len != 0;
}

pub fn featureSupportRemovalError(_: Reflection, support: schema.FeatureSupport) []const u8 {
    return support.removal_error;
}

pub fn enumValueHasExplicitFeatures(_: Reflection, descriptor: *const schema.EnumValueDescriptor) bool {
    return descriptor.features != null;
}

pub fn enumValueExplicitFeatures(_: Reflection, descriptor: *const schema.EnumValueDescriptor) Error!schema.FeatureSet {
    return descriptor.features orelse error.MissingField;
}

pub fn enumValueFullName(self: Reflection, enum_descriptor: *const schema.EnumDescriptor, value: *const schema.EnumValueDescriptor) Error![]u8 {
    const enum_full_name = try self.enumFullName(enum_descriptor);
    defer self.allocator.free(enum_full_name);
    // Protobuf enum values are scoped to the enum's parent, not to the enum
    // type itself.  This matches C++ EnumValueDescriptor::full_name() and
    // the DescriptorPool duplicate-symbol rules also enforced by Registry.
    const parent_scope = if (std.mem.lastIndexOfScalar(u8, enum_full_name, '.')) |idx| enum_full_name[0..idx] else "";
    return try joinNameAlloc(self.allocator, parent_scope, value.name);
}

pub fn enumValueContainingEnum(_: Reflection, enum_descriptor: *const schema.EnumDescriptor, value: *const schema.EnumValueDescriptor) Error!*const schema.EnumDescriptor {
    if (enum_descriptor.findValue(value.name) != value) return error.UnknownEnum;
    return enum_descriptor;
}

pub fn enumValueType(self: Reflection, value: *const schema.EnumValueDescriptor) Error!*const schema.EnumDescriptor {
    return self.registry.enumContainingValue(value) orelse error.UnknownEnum;
}

pub fn enumValueDirectContainingEnum(self: Reflection, value: *const schema.EnumValueDescriptor) Error!*const schema.EnumDescriptor {
    return try self.enumValueType(value);
}

pub fn enumValueContainingFile(self: Reflection, enum_descriptor: *const schema.EnumDescriptor, value: *const schema.EnumValueDescriptor) Error!*const schema.FileDescriptor {
    _ = try self.enumValueContainingEnum(enum_descriptor, value);
    return try self.fileOfEnum(enum_descriptor);
}

pub fn enumValueFile(self: Reflection, value: *const schema.EnumValueDescriptor) Error!*const schema.FileDescriptor {
    return self.registry.fileContainingEnumValue(value) orelse error.UnknownEnum;
}

pub fn enumValueDirectIndex(self: Reflection, value: *const schema.EnumValueDescriptor) Error!usize {
    return try self.enumValueIndex(try self.enumValueType(value), value);
}

pub fn enumValueDirectFullName(self: Reflection, value: *const schema.EnumValueDescriptor) Error![]u8 {
    return try self.enumValueFullName(try self.enumValueType(value), value);
}

pub fn enumValueCount(_: Reflection, descriptor: *const schema.EnumDescriptor) usize {
    return descriptor.valueCount();
}

pub fn enumValueAt(_: Reflection, descriptor: *const schema.EnumDescriptor, index: usize) Error!*const schema.EnumValueDescriptor {
    return descriptor.valueAt(index) orelse error.UnknownEnum;
}

pub fn enumValueIndex(_: Reflection, descriptor: *const schema.EnumDescriptor, value: *const schema.EnumValueDescriptor) Error!usize {
    for (descriptor.values.items, 0..) |*candidate, index| {
        if (candidate == value) return index;
    }
    return error.UnknownEnum;
}

pub fn service(self: Reflection, name: []const u8) Error!*const schema.ServiceDescriptor {
    return self.registry.findService(name, null) orelse error.UnknownService;
}

pub fn methodByFullName(self: Reflection, name: []const u8) Error!*const schema.MethodDescriptor {
    return self.registry.findMethod(name, null) orelse error.UnknownField;
}

pub fn serviceName(_: Reflection, descriptor: *const schema.ServiceDescriptor) []const u8 {
    return descriptor.name;
}

pub fn serviceIsDeprecated(_: Reflection, descriptor: *const schema.ServiceDescriptor) bool {
    return schema.optionBool(descriptor.options.items, "deprecated") orelse false;
}

pub fn serviceOptions(_: Reflection, descriptor: *const schema.ServiceDescriptor) []const schema.FieldOption {
    return descriptor.options.items;
}

pub fn serviceHasExplicitFeatures(_: Reflection, descriptor: *const schema.ServiceDescriptor) bool {
    return descriptor.features != null;
}

pub fn serviceExplicitFeatures(_: Reflection, descriptor: *const schema.ServiceDescriptor) Error!schema.FeatureSet {
    return descriptor.features orelse error.MissingField;
}

pub fn fileService(_: Reflection, file_descriptor: *const schema.FileDescriptor, name: []const u8) Error!*const schema.ServiceDescriptor {
    return file_descriptor.findService(name) orelse error.UnknownService;
}

pub fn serviceFullName(self: Reflection, descriptor: *const schema.ServiceDescriptor) Error![]u8 {
    const owner_file = try self.fileOfService(descriptor);
    return try qualifyFileSymbolAlloc(self.allocator, owner_file, descriptor.name);
}

pub fn fileOfService(self: Reflection, descriptor: *const schema.ServiceDescriptor) Error!*const schema.FileDescriptor {
    return self.registry.fileContainingService(descriptor) orelse error.UnknownService;
}

pub fn serviceContainingFile(self: Reflection, descriptor: *const schema.ServiceDescriptor) Error!*const schema.FileDescriptor {
    return try self.fileOfService(descriptor);
}

pub fn serviceIndex(self: Reflection, descriptor: *const schema.ServiceDescriptor) Error!usize {
    const owner_file = try self.fileOfService(descriptor);
    for (owner_file.services.items, 0..) |*candidate, index| {
        if (candidate == descriptor) return index;
    }
    return error.UnknownService;
}

pub fn methodName(_: Reflection, method: *const schema.MethodDescriptor) []const u8 {
    return method.name;
}

pub fn methodIsDeprecated(_: Reflection, method: *const schema.MethodDescriptor) bool {
    return schema.optionBool(method.options.items, "deprecated") orelse false;
}

pub fn methodOptions(_: Reflection, method: *const schema.MethodDescriptor) []const schema.FieldOption {
    return method.options.items;
}

pub fn methodIdempotencyLevel(_: Reflection, method: *const schema.MethodDescriptor) ?schema.MethodIdempotencyLevel {
    return method.idempotencyLevel();
}

pub fn methodHasExplicitFeatures(_: Reflection, method: *const schema.MethodDescriptor) bool {
    return method.features != null;
}

pub fn methodExplicitFeatures(_: Reflection, method: *const schema.MethodDescriptor) Error!schema.FeatureSet {
    return method.features orelse error.MissingField;
}

pub fn methodFullName(self: Reflection, service_descriptor: *const schema.ServiceDescriptor, method: *const schema.MethodDescriptor) Error![]u8 {
    const service_full_name = try self.serviceFullName(service_descriptor);
    defer self.allocator.free(service_full_name);
    return try joinNameAlloc(self.allocator, service_full_name, method.name);
}

pub fn methodDirectFullName(self: Reflection, method: *const schema.MethodDescriptor) Error![]u8 {
    return try self.methodFullName(try self.methodService(method), method);
}

pub fn methodContainingService(_: Reflection, service_descriptor: *const schema.ServiceDescriptor, method: *const schema.MethodDescriptor) Error!*const schema.ServiceDescriptor {
    if (service_descriptor.findMethod(method.name) != method) return error.UnknownField;
    return service_descriptor;
}

pub fn methodService(self: Reflection, method: *const schema.MethodDescriptor) Error!*const schema.ServiceDescriptor {
    return self.registry.serviceContainingMethod(method) orelse error.UnknownService;
}

pub fn methodContainingFile(self: Reflection, service_descriptor: *const schema.ServiceDescriptor, method: *const schema.MethodDescriptor) Error!*const schema.FileDescriptor {
    _ = try self.methodContainingService(service_descriptor, method);
    return try self.fileOfService(service_descriptor);
}

pub fn methodFile(self: Reflection, method: *const schema.MethodDescriptor) Error!*const schema.FileDescriptor {
    return self.registry.fileContainingMethod(method) orelse error.UnknownService;
}

pub fn serviceMethodCount(_: Reflection, descriptor: *const schema.ServiceDescriptor) usize {
    return descriptor.methodCount();
}

pub fn serviceMethodAt(_: Reflection, descriptor: *const schema.ServiceDescriptor, index: usize) Error!*const schema.MethodDescriptor {
    return descriptor.methodAt(index) orelse error.UnknownField;
}

pub fn methodIndex(_: Reflection, descriptor: *const schema.ServiceDescriptor, method: *const schema.MethodDescriptor) Error!usize {
    for (descriptor.methods.items, 0..) |*candidate, index| {
        if (candidate == method) return index;
    }
    return error.UnknownField;
}

pub fn serviceMethodIndex(self: Reflection, descriptor: *const schema.ServiceDescriptor, method: *const schema.MethodDescriptor) Error!usize {
    return try self.methodIndex(descriptor, method);
}

pub fn methodDirectIndex(self: Reflection, method: *const schema.MethodDescriptor) Error!usize {
    return try self.methodIndex(try self.methodService(method), method);
}

pub fn methodByName(_: Reflection, descriptor: *const schema.ServiceDescriptor, name: []const u8) Error!*const schema.MethodDescriptor {
    return descriptor.findMethod(name) orelse error.UnknownField;
}

pub fn methodInputTypeName(_: Reflection, method: *const schema.MethodDescriptor) []const u8 {
    return method.input_type;
}

pub fn methodOutputTypeName(_: Reflection, method: *const schema.MethodDescriptor) []const u8 {
    return method.output_type;
}

pub fn methodInputType(self: Reflection, service_descriptor: *const schema.ServiceDescriptor, method: *const schema.MethodDescriptor) Error!*const schema.MessageDescriptor {
    const owner_file = try self.fileOfService(service_descriptor);
    return self.registry.findMessageVisible(owner_file, method.input_type, owner_file.package) orelse error.UnknownMessage;
}

pub fn methodOutputType(self: Reflection, service_descriptor: *const schema.ServiceDescriptor, method: *const schema.MethodDescriptor) Error!*const schema.MessageDescriptor {
    const owner_file = try self.fileOfService(service_descriptor);
    return self.registry.findMessageVisible(owner_file, method.output_type, owner_file.package) orelse error.UnknownMessage;
}

pub fn methodDirectInputType(self: Reflection, method: *const schema.MethodDescriptor) Error!*const schema.MessageDescriptor {
    return try self.methodInputType(try self.methodService(method), method);
}

pub fn methodDirectOutputType(self: Reflection, method: *const schema.MethodDescriptor) Error!*const schema.MessageDescriptor {
    return try self.methodOutputType(try self.methodService(method), method);
}

pub fn methodClientStreaming(_: Reflection, method: *const schema.MethodDescriptor) bool {
    return method.client_streaming;
}

pub fn methodServerStreaming(_: Reflection, method: *const schema.MethodDescriptor) bool {
    return method.server_streaming;
}

pub fn newMessage(self: Reflection, name: []const u8) Error!dynamic.DynamicMessage {
    return dynamic.DynamicMessage.init(self.allocator, try self.message(name));
}

pub fn newMessageForField(self: Reflection, parent_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!dynamic.DynamicMessage {
    const type_name = switch (field.kind) {
        .message => |name| name,
        else => return error.TypeMismatch,
    };
    const descriptor = try helpers.messageForFieldType(self, parent_descriptor, field, type_name);
    return dynamic.DynamicMessage.init(self.allocator, descriptor);
}

pub fn newMessageForFieldName(self: Reflection, parent_descriptor: *const schema.MessageDescriptor, name: []const u8) Error!dynamic.DynamicMessage {
    return try self.newMessageForField(parent_descriptor, try self.fieldByName(parent_descriptor, name));
}

pub fn newGroupForField(self: Reflection, parent_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!dynamic.DynamicMessage {
    const type_name = switch (field.kind) {
        .group => |name| name,
        else => return error.TypeMismatch,
    };
    const descriptor = try helpers.messageForFieldType(self, parent_descriptor, field, type_name);
    return dynamic.DynamicMessage.init(self.allocator, descriptor);
}

pub fn newGroupForFieldName(self: Reflection, parent_descriptor: *const schema.MessageDescriptor, name: []const u8) Error!dynamic.DynamicMessage {
    return try self.newGroupForField(parent_descriptor, try self.fieldByName(parent_descriptor, name));
}

pub fn fieldByName(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.FieldDescriptor {
    return descriptor.findField(name) orelse error.UnknownField;
}

pub fn fieldByFullName(self: Reflection, name: []const u8) Error!*const schema.FieldDescriptor {
    return self.registry.findField(name, null) orelse error.UnknownField;
}

pub fn fieldByLowercaseName(_: Reflection, descriptor: *const schema.MessageDescriptor, lowercase_name: []const u8) Error!*const schema.FieldDescriptor {
    return descriptor.findFieldByLowercaseName(lowercase_name) orelse error.UnknownField;
}

pub fn fieldByCamelcaseName(_: Reflection, descriptor: *const schema.MessageDescriptor, camelcase_name: []const u8) Error!*const schema.FieldDescriptor {
    return descriptor.findFieldByCamelcaseName(camelcase_name) orelse error.UnknownField;
}

pub fn fieldName(_: Reflection, field: *const schema.FieldDescriptor) []const u8 {
    return field.name;
}

pub fn fieldLowercaseName(self: Reflection, field: *const schema.FieldDescriptor) Error![]u8 {
    return try field.lowercaseName(self.allocator);
}

pub fn fieldCamelcaseName(self: Reflection, field: *const schema.FieldDescriptor) Error![]u8 {
    return try field.camelcaseName(self.allocator);
}

pub fn fieldIsDeprecated(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return schema.optionBool(field.options.items, "deprecated") orelse false;
}

pub fn fieldIsDebugRedacted(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isDebugRedacted();
}

pub fn fieldCType(_: Reflection, field: *const schema.FieldDescriptor) ?schema.FieldCType {
    return field.cType();
}

pub fn fieldJSType(_: Reflection, field: *const schema.FieldDescriptor) ?schema.FieldJSType {
    return field.jsType();
}

pub fn fieldRetention(_: Reflection, field: *const schema.FieldDescriptor) ?schema.FieldRetention {
    return field.retention();
}

pub fn fieldTargetCount(_: Reflection, field: *const schema.FieldDescriptor) usize {
    return field.targetCount();
}

pub fn fieldTargetAt(_: Reflection, field: *const schema.FieldDescriptor, index: usize) Error!schema.FieldTargetType {
    return field.targetAt(index) orelse error.MissingField;
}

pub fn fieldTargetIndex(_: Reflection, field: *const schema.FieldDescriptor, target: schema.FieldTargetType) Error!usize {
    var seen: usize = 0;
    for (field.options.items) |option| {
        if (!std.mem.eql(u8, schema.optionLeaf(option.name), "targets")) continue;
        const candidate = schema.optionAsKnownEnum(schema.FieldTargetType, option.value) orelse {
            seen += 1;
            continue;
        };
        if (candidate == target) return seen;
        seen += 1;
    }
    return error.MissingField;
}

pub fn fieldIsWeak(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isWeak();
}

pub fn fieldIsLazy(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isLazy();
}

pub fn fieldIsUnverifiedLazy(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isUnverifiedLazy();
}

pub fn fieldOptions(_: Reflection, field: *const schema.FieldDescriptor) []const schema.FieldOption {
    return field.options.items;
}

pub fn fieldFullName(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error![]u8 {
    if (field.extendee != null) return try self.extensionFullName(field);
    const message_full_name = try self.messageFullName(descriptor);
    defer self.allocator.free(message_full_name);
    return try joinNameAlloc(self.allocator, message_full_name, field.name);
}

pub fn fieldDirectFullName(self: Reflection, field: *const schema.FieldDescriptor) Error![]u8 {
    if (field.extendee != null) return try self.extensionFullName(field);
    const owner = self.registry.messageContainingField(field) orelse return error.UnknownField;
    return try self.fieldFullName(owner, field);
}

pub fn extensionFullName(self: Reflection, field: *const schema.FieldDescriptor) Error![]u8 {
    const owner_file = try self.fileOfExtension(field);
    return try qualifyFileSymbolAlloc(self.allocator, owner_file, schema.extensionFullName(field));
}

pub fn fieldNumber(_: Reflection, field: *const schema.FieldDescriptor) wire.FieldNumber {
    return field.number;
}

pub fn fieldCardinality(_: Reflection, field: *const schema.FieldDescriptor) schema.Cardinality {
    return field.cardinality;
}

pub fn fieldKind(_: Reflection, field: *const schema.FieldDescriptor) schema.FieldKind {
    return field.kind;
}

pub fn fieldCppType(_: Reflection, field: *const schema.FieldDescriptor) schema.FieldCppType {
    return field.cppType();
}

pub fn fieldDeclaredTypeName(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error![]const u8 {
    return switch (field.kind) {
        .scalar => |scalar| schema.scalarTypeName(scalar),
        .enumeration => "enum",
        .group => "group",
        .map => "message",
        .message => if (try fieldMessageArmResolvesToEnum(self, descriptor, field)) "enum" else "message",
    };
}

pub fn fieldCppTypeName(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error![]const u8 {
    if (try fieldMessageArmResolvesToEnum(self, descriptor, field)) return "enum";
    return field.cppTypeName();
}

pub fn fieldWireType(_: Reflection, field: *const schema.FieldDescriptor) wire.WireType {
    return field.wireType();
}

pub fn fieldEncodedWireType(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!wire.WireType {
    return field.encodedWireType(try helpers.fileForFieldContext(self, descriptor, field));
}

pub fn fieldIsScalar(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.kind == .scalar;
}

pub fn fieldScalarType(_: Reflection, field: *const schema.FieldDescriptor) Error!schema.ScalarType {
    return switch (field.kind) {
        .scalar => |scalar| scalar,
        else => error.TypeMismatch,
    };
}

pub fn fieldScalarTypeName(_: Reflection, field: *const schema.FieldDescriptor) Error![]const u8 {
    return schema.scalarTypeName(switch (field.kind) {
        .scalar => |scalar| scalar,
        else => return error.TypeMismatch,
    });
}

pub fn fieldIsMessage(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.kind == .message;
}

pub fn fieldIsEnum(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.kind == .enumeration;
}

pub fn fieldIsGroup(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.kind == .group;
}

pub fn fieldTypeName(_: Reflection, field: *const schema.FieldDescriptor) Error![]const u8 {
    return switch (field.kind) {
        .message, .enumeration, .group => |name| name,
        else => error.TypeMismatch,
    };
}

pub fn fieldMessageType(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.MessageDescriptor {
    const type_name = switch (field.kind) {
        .message => |name| name,
        else => return error.TypeMismatch,
    };
    return try helpers.messageForFieldType(self, message_descriptor, field, type_name);
}

pub fn fieldGroupType(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.MessageDescriptor {
    const type_name = switch (field.kind) {
        .group => |name| name,
        else => return error.TypeMismatch,
    };
    return try helpers.messageForFieldType(self, message_descriptor, field, type_name);
}

pub fn fieldDirectMessageType(self: Reflection, field: *const schema.FieldDescriptor) Error!*const schema.MessageDescriptor {
    const owner = try self.fieldDirectContainingType(field);
    return switch (field.kind) {
        .message => |type_name| try helpers.messageForFieldType(self, owner, field, type_name),
        .group => |type_name| try helpers.messageForFieldType(self, owner, field, type_name),
        else => error.TypeMismatch,
    };
}

pub fn fieldDirectGroupType(self: Reflection, field: *const schema.FieldDescriptor) Error!*const schema.MessageDescriptor {
    const owner = try self.fieldDirectContainingType(field);
    const type_name = switch (field.kind) {
        .group => |name| name,
        else => return error.TypeMismatch,
    };
    return try helpers.messageForFieldType(self, owner, field, type_name);
}

pub fn fieldEnumType(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.EnumDescriptor {
    return try self.enumForField(message_descriptor, field);
}

pub fn fieldDirectEnumType(self: Reflection, field: *const schema.FieldDescriptor) Error!*const schema.EnumDescriptor {
    return try self.enumForField(try self.fieldDirectContainingType(field), field);
}

fn fieldMessageArmResolvesToEnum(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!bool {
    switch (field.kind) {
        .message => {},
        else => return false,
    }
    _ = helpers.enumForKind(self, message_descriptor, field, field.kind) catch |err| switch (err) {
        error.TypeMismatch, error.UnknownEnum => return false,
        else => return err,
    };
    return true;
}

pub fn fieldHasOneof(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.oneof_name != null;
}

pub fn fieldOneofName(_: Reflection, field: *const schema.FieldDescriptor) Error![]const u8 {
    return field.oneof_name orelse error.MissingField;
}

pub fn fieldContainingOneof(_: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.OneofDescriptor {
    const oneof_name = field.oneof_name orelse return error.MissingField;
    return descriptor.findOneof(oneof_name) orelse error.UnknownField;
}

pub fn fieldRealContainingOneof(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!?*const schema.OneofDescriptor {
    const oneof = try self.fieldContainingOneof(descriptor, field);
    return if (descriptor.oneofIsSynthetic(oneof)) null else oneof;
}

pub fn fieldIndexInOneof(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!usize {
    const oneof_name = try self.fieldOneofName(field);
    return descriptor.oneofFieldIndex(oneof_name, field) orelse error.UnknownField;
}

pub fn fieldIsExtension(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.extendee != null;
}

pub fn fieldExtendeeName(_: Reflection, field: *const schema.FieldDescriptor) Error![]const u8 {
    return field.extendee orelse error.TypeMismatch;
}

pub fn fieldExtendeeType(self: Reflection, field: *const schema.FieldDescriptor) Error!*const schema.MessageDescriptor {
    const extendee = field.extendee orelse return error.TypeMismatch;
    const owner_file = try self.fileOfExtension(field);
    const scope = extensionScope(owner_file, field);
    if (self.registry.findMessageVisible(owner_file, extendee, scope)) |message_desc| return message_desc;
    if (self.registry.findMessage(extendee, scope)) |message_desc| return message_desc;
    return error.UnknownMessage;
}

pub fn fieldContainingType(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.MessageDescriptor {
    if (field.extendee != null) return try self.fieldExtendeeType(field);
    if (!messageDirectlyContainsField(descriptor, field)) return error.UnknownField;
    return descriptor;
}

pub fn fieldDirectContainingType(self: Reflection, field: *const schema.FieldDescriptor) Error!*const schema.MessageDescriptor {
    if (field.extendee != null) return try self.fieldExtendeeType(field);
    return self.registry.messageContainingField(field) orelse error.UnknownField;
}

pub fn fieldContainingFile(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.FileDescriptor {
    if (field.extendee != null) return try self.fileOfExtension(field);
    if (!messageDirectlyContainsField(descriptor, field)) return error.UnknownField;
    return try self.fileOfMessage(descriptor);
}

pub fn fieldDirectContainingFile(self: Reflection, field: *const schema.FieldDescriptor) Error!*const schema.FileDescriptor {
    return self.registry.fileContainingField(field) orelse error.UnknownField;
}

pub fn fieldExtensionScope(self: Reflection, field: *const schema.FieldDescriptor) Error!?*const schema.MessageDescriptor {
    if (field.extendee == null) return error.TypeMismatch;
    const owner_file = try self.fileOfExtension(field);
    return extensionScopeMessageInFile(owner_file, field);
}

pub fn fieldHasExtensionScope(self: Reflection, field: *const schema.FieldDescriptor) Error!bool {
    return (try self.fieldExtensionScope(field)) != null;
}

pub fn fieldByJsonName(_: Reflection, descriptor: *const schema.MessageDescriptor, json_name: []const u8) Error!*const schema.FieldDescriptor {
    return descriptor.findFieldByJsonName(json_name) orelse error.UnknownField;
}

pub fn fieldJsonName(self: Reflection, field: *const schema.FieldDescriptor) Error![]u8 {
    return try field.jsonName(self.allocator);
}

pub fn fieldHasExplicitJsonName(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.hasExplicitJsonName();
}

pub fn fieldExplicitJsonName(_: Reflection, field: *const schema.FieldDescriptor) Error![]const u8 {
    return field.explicitJsonName() orelse error.MissingField;
}

pub fn fieldHasPresence(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!bool {
    return field.hasPresence(try helpers.fileForFieldContext(self, descriptor, field));
}

pub fn fieldPresence(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!schema.FeatureSet.FieldPresence {
    return field.fieldPresence(try helpers.fileForFieldContext(self, descriptor, field));
}

pub fn fieldIsRequired(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isRequired();
}

pub fn fieldIsOptional(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.cardinality != .repeated and !field.isRequired();
}

pub fn fieldHasOptionalKeyword(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.hasOptionalKeyword();
}

pub fn fieldIsRepeated(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isRepeatedLike();
}

pub fn fieldIsSingular(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return !field.isRepeatedLike();
}

pub fn fieldIsProto3Optional(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.proto3_optional;
}

pub fn fieldHasDefaultValue(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.hasDefaultValue();
}

pub fn fieldExplicitDefaultValue(_: Reflection, field: *const schema.FieldDescriptor) Error!schema.OptionValue {
    return field.explicitDefaultValue() orelse error.MissingField;
}

pub fn fieldEditionDefaultCount(_: Reflection, field: *const schema.FieldDescriptor) usize {
    return field.edition_defaults.items.len;
}

pub fn fieldEditionDefaultAt(_: Reflection, field: *const schema.FieldDescriptor, index: usize) Error!schema.FieldEditionDefault {
    if (index >= field.edition_defaults.items.len) return error.UnknownField;
    return field.edition_defaults.items[index];
}

pub fn fieldEditionDefaultIndex(_: Reflection, field: *const schema.FieldDescriptor, default: schema.FieldEditionDefault) Error!usize {
    for (field.edition_defaults.items, 0..) |candidate, index| {
        if (candidate.edition == default.edition and std.mem.eql(u8, candidate.value, default.value)) return index;
    }
    return error.UnknownField;
}

pub fn fieldEditionDefaultEdition(_: Reflection, default: schema.FieldEditionDefault) schema.Edition {
    return default.edition;
}

pub fn fieldEditionDefaultValue(_: Reflection, default: schema.FieldEditionDefault) []const u8 {
    return default.value;
}

pub fn fieldDefaultValue(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!dynamic.DefaultValue {
    const owner_file = try helpers.fileForFieldContext(self, descriptor, field);
    const default_scope = if (field.extendee != null) (try self.fieldExtensionScope(field)) orelse descriptor else descriptor;
    return dynamic.defaultValueForFieldWithRegistry(owner_file, self.registry, default_scope, field);
}

pub fn fieldDefaultInt32(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!i32 {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .int32, .sint32, .sfixed32 => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultInt64(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!i64 {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .int64, .sint64, .sfixed64 => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultUInt32(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!u32 {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .uint32, .fixed32 => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultUInt64(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!u64 {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .uint64, .fixed64 => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultFloat(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!f32 {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .float => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultDouble(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!f64 {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .double => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultBool(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!bool {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .boolean => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultString(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error![]const u8 {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .string, .bytes => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultBytes(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error![]const u8 {
    return switch (try self.fieldDefaultValue(descriptor, field)) {
        .bytes => |value| value,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueTag(_: Reflection, value: dynamic.DefaultValue) DefaultTag {
    return std.meta.activeTag(value);
}

pub fn defaultValueInt32(_: Reflection, value: dynamic.DefaultValue) Error!i32 {
    return switch (value) {
        .int32, .sint32, .sfixed32 => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueInt64(_: Reflection, value: dynamic.DefaultValue) Error!i64 {
    return switch (value) {
        .int64, .sint64, .sfixed64 => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueUInt32(_: Reflection, value: dynamic.DefaultValue) Error!u32 {
    return switch (value) {
        .uint32, .fixed32 => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueUInt64(_: Reflection, value: dynamic.DefaultValue) Error!u64 {
    return switch (value) {
        .uint64, .fixed64 => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueFloat(_: Reflection, value: dynamic.DefaultValue) Error!f32 {
    return switch (value) {
        .float => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueDouble(_: Reflection, value: dynamic.DefaultValue) Error!f64 {
    return switch (value) {
        .double => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueBool(_: Reflection, value: dynamic.DefaultValue) Error!bool {
    return switch (value) {
        .boolean => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueString(_: Reflection, value: dynamic.DefaultValue) Error![]const u8 {
    return switch (value) {
        .string, .bytes => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueBytes(_: Reflection, value: dynamic.DefaultValue) Error![]const u8 {
    return switch (value) {
        .bytes => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn defaultValueEnumNumber(_: Reflection, value: dynamic.DefaultValue) Error!i32 {
    return switch (value) {
        .enumeration => |v| v,
        else => error.TypeMismatch,
    };
}

pub fn fieldDefaultEnumValue(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.EnumValueDescriptor {
    const enum_desc = try self.fieldEnumType(descriptor, field);
    const value = switch (try self.fieldDefaultValue(descriptor, field)) {
        .enumeration => |number| number,
        else => return error.TypeMismatch,
    };
    return try self.enumValueByNumber(enum_desc, value);
}

pub fn fieldDefaultEnumName(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error![]const u8 {
    return (try self.fieldDefaultEnumValue(descriptor, field)).name;
}

pub fn fieldHasFeatureSupport(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.feature_support != null;
}

pub fn fieldFeatureSupport(_: Reflection, field: *const schema.FieldDescriptor) Error!schema.FeatureSupport {
    return field.feature_support orelse error.MissingField;
}

pub fn fieldHasExplicitFeatures(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.features != null;
}

pub fn fieldExplicitFeatures(_: Reflection, field: *const schema.FieldDescriptor) Error!schema.FeatureSet {
    return field.features orelse error.MissingField;
}

pub fn fieldIsMap(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isMap();
}

pub fn fieldMapKeyType(_: Reflection, field: *const schema.FieldDescriptor) Error!schema.ScalarType {
    return field.mapKeyType() orelse error.TypeMismatch;
}

pub fn fieldMapValueKind(_: Reflection, field: *const schema.FieldDescriptor) Error!schema.FieldKind {
    return field.mapValueKind() orelse error.TypeMismatch;
}

pub fn fieldIsRepeatedLike(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isRepeatedLike();
}

pub fn fieldIsPackable(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.isPackable();
}

pub fn fieldHasPackedOverride(_: Reflection, field: *const schema.FieldDescriptor) bool {
    return field.hasPackedOverride();
}

pub fn fieldPackedOverride(_: Reflection, field: *const schema.FieldDescriptor) Error!bool {
    return field.packedOverride() orelse error.MissingField;
}

pub fn fieldIsPacked(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!bool {
    return field.resolvedPacked(try helpers.fileForFieldContext(self, descriptor, field));
}

pub fn fieldUtf8Validation(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!schema.FeatureSet.Utf8Validation {
    return field.utf8Validation(try helpers.fileForFieldContext(self, descriptor, field));
}

pub fn fieldMessageEncoding(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!schema.FeatureSet.MessageEncoding {
    return field.messageEncoding(try helpers.fileForFieldContext(self, descriptor, field));
}

pub fn optionCount(_: Reflection, options: []const schema.FieldOption) usize {
    return options.len;
}

pub fn optionAt(_: Reflection, options: []const schema.FieldOption, index: usize) Error!schema.FieldOption {
    if (index >= options.len) return error.UnknownField;
    return options[index];
}

pub fn optionIndex(_: Reflection, options: []const schema.FieldOption, name: []const u8) Error!usize {
    for (options, 0..) |option, index| {
        if (std.mem.eql(u8, option.name, name) or std.mem.eql(u8, schema.optionLeaf(option.name), name)) return index;
    }
    return error.UnknownField;
}

pub fn optionName(_: Reflection, option: schema.FieldOption) []const u8 {
    return option.name;
}

pub fn optionLeafName(_: Reflection, option: schema.FieldOption) []const u8 {
    return schema.optionLeaf(option.name);
}

pub fn optionRawValue(_: Reflection, option: schema.FieldOption) schema.OptionValue {
    return option.value;
}

pub fn optionValueTag(_: Reflection, value: schema.OptionValue) OptionTag {
    return std.meta.activeTag(value);
}

pub fn optionValueBool(_: Reflection, value: schema.OptionValue) ?bool {
    return schema.optionAsBool(value);
}

pub fn optionValueIdentifier(_: Reflection, value: schema.OptionValue) ?[]const u8 {
    return schema.optionAsIdentifier(value);
}

pub fn optionValueString(_: Reflection, value: schema.OptionValue) ?[]const u8 {
    return schema.optionAsString(value);
}

pub fn optionValueInteger(_: Reflection, value: schema.OptionValue) ?i64 {
    return schema.optionAsInteger(value);
}

pub fn optionValueUnsignedInteger(_: Reflection, value: schema.OptionValue) ?u64 {
    return schema.optionAsUnsignedInteger(value);
}

pub fn optionValueFloat(_: Reflection, value: schema.OptionValue) ?f64 {
    return schema.optionAsFloat(value);
}

pub fn optionValueAggregate(_: Reflection, value: schema.OptionValue) ?[]const u8 {
    return schema.optionAsAggregate(value);
}

pub fn optionValue(_: Reflection, options: []const schema.FieldOption, name: []const u8) ?schema.OptionValue {
    return schema.optionValue(options, name);
}

pub fn optionBool(_: Reflection, options: []const schema.FieldOption, name: []const u8) ?bool {
    return schema.optionBool(options, name);
}

pub fn optionIdentifier(_: Reflection, options: []const schema.FieldOption, name: []const u8) ?[]const u8 {
    return schema.optionIdentifier(options, name);
}

pub fn optionString(_: Reflection, options: []const schema.FieldOption, name: []const u8) ?[]const u8 {
    return schema.optionString(options, name);
}

pub fn optionInteger(_: Reflection, options: []const schema.FieldOption, name: []const u8) ?i64 {
    return schema.optionInteger(options, name);
}

pub fn optionUnsignedInteger(_: Reflection, options: []const schema.FieldOption, name: []const u8) ?u64 {
    return schema.optionUnsignedInteger(options, name);
}

pub fn optionFloat(_: Reflection, options: []const schema.FieldOption, name: []const u8) ?f64 {
    return schema.optionFloat(options, name);
}

pub fn optionAggregate(_: Reflection, options: []const schema.FieldOption, name: []const u8) ?[]const u8 {
    return schema.optionAggregate(options, name);
}

pub fn fieldByNumber(_: Reflection, descriptor: *const schema.MessageDescriptor, number: wire.FieldNumber) Error!*const schema.FieldDescriptor {
    return descriptor.findFieldByNumber(number) orelse error.UnknownField;
}

pub fn extension(self: Reflection, extendee: []const u8, number: wire.FieldNumber) Error!*const schema.FieldDescriptor {
    return self.registry.findExtension(extendee, number) orelse error.UnknownField;
}

pub fn extensionForMessage(self: Reflection, descriptor: *const schema.MessageDescriptor, number: wire.FieldNumber) Error!*const schema.FieldDescriptor {
    return self.registry.findExtensionForMessage(descriptor, number) orelse error.UnknownField;
}

pub fn fileContainingExtension(self: Reflection, descriptor: *const schema.MessageDescriptor, number: wire.FieldNumber) Error!*const schema.FileDescriptor {
    return self.registry.findFileContainingExtensionForMessage(descriptor, number) orelse error.UnknownFile;
}

pub fn fileContainingExtensionByName(self: Reflection, extendee: []const u8, number: wire.FieldNumber) Error!*const schema.FileDescriptor {
    return self.registry.findFileContainingExtension(extendee, number) orelse error.UnknownFile;
}

pub fn extensionsForMessage(self: Reflection, descriptor: *const schema.MessageDescriptor) Error![]*const schema.FieldDescriptor {
    return try self.registry.extensionsForMessageAlloc(self.allocator, descriptor);
}

pub fn extensionCountForMessage(self: Reflection, descriptor: *const schema.MessageDescriptor) usize {
    return self.registry.extensionCountForMessage(descriptor);
}

pub fn extensionAtForMessage(self: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!*const schema.FieldDescriptor {
    const extensions = try self.extensionsForMessage(descriptor);
    defer self.allocator.free(extensions);
    if (index >= extensions.len) return error.UnknownField;
    return extensions[index];
}

pub fn extensionIndexForMessage(self: Reflection, descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!usize {
    const extensions = try self.extensionsForMessage(descriptor);
    defer self.allocator.free(extensions);
    for (extensions, 0..) |candidate, index| {
        if (candidate == field) return index;
    }
    return error.UnknownField;
}

pub fn extensionByName(self: Reflection, extendee: []const u8, name: []const u8) Error!*const schema.FieldDescriptor {
    return self.registry.findExtensionByName(extendee, name) orelse error.UnknownField;
}

pub fn extensionByNameForMessage(self: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.FieldDescriptor {
    return self.registry.findExtensionByNameForMessage(descriptor, name) orelse error.UnknownField;
}

pub fn extensionByPrintableNameForMessage(self: Reflection, descriptor: *const schema.MessageDescriptor, printable_name: []const u8) Error!*const schema.FieldDescriptor {
    return self.registry.findExtensionByPrintableNameForMessage(descriptor, printable_name) orelse error.UnknownField;
}

pub fn fileOfExtension(self: Reflection, descriptor: *const schema.FieldDescriptor) Error!*const schema.FileDescriptor {
    return self.registry.fileContainingExtension(descriptor) orelse error.UnknownField;
}

pub fn extensionContainingFile(self: Reflection, descriptor: *const schema.FieldDescriptor) Error!*const schema.FileDescriptor {
    return try self.fileOfExtension(descriptor);
}

pub fn oneofByName(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!*const schema.OneofDescriptor {
    return descriptor.findOneof(name) orelse error.UnknownField;
}

pub fn oneofByFullName(self: Reflection, name: []const u8) Error!*const schema.OneofDescriptor {
    return self.registry.findOneof(name, null) orelse error.UnknownField;
}

pub fn oneofName(_: Reflection, descriptor: *const schema.OneofDescriptor) []const u8 {
    return descriptor.name;
}

pub fn oneofOptions(_: Reflection, descriptor: *const schema.OneofDescriptor) []const schema.FieldOption {
    return descriptor.options.items;
}

pub fn oneofHasExplicitFeatures(_: Reflection, descriptor: *const schema.OneofDescriptor) bool {
    return descriptor.features != null;
}

pub fn oneofExplicitFeatures(_: Reflection, descriptor: *const schema.OneofDescriptor) Error!schema.FeatureSet {
    return descriptor.features orelse error.MissingField;
}

pub fn oneofIsSynthetic(_: Reflection, message_descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!bool {
    if (!messageDirectlyContainsOneof(message_descriptor, oneof)) return error.UnknownField;
    return message_descriptor.oneofIsSynthetic(oneof);
}

pub fn oneofIsReal(self: Reflection, message_descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!bool {
    return !(try self.oneofIsSynthetic(message_descriptor, oneof));
}

pub fn oneofFullName(self: Reflection, message_descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error![]u8 {
    const message_full_name = try self.messageFullName(message_descriptor);
    defer self.allocator.free(message_full_name);
    return try joinNameAlloc(self.allocator, message_full_name, oneof.name);
}

pub fn oneofDirectFullName(self: Reflection, oneof: *const schema.OneofDescriptor) Error![]u8 {
    return try self.oneofFullName(try self.oneofDirectContainingType(oneof), oneof);
}

pub fn oneofContainingType(_: Reflection, message_descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!*const schema.MessageDescriptor {
    if (message_descriptor.findOneof(oneof.name) != oneof) return error.UnknownField;
    return message_descriptor;
}

pub fn oneofDirectContainingType(self: Reflection, oneof: *const schema.OneofDescriptor) Error!*const schema.MessageDescriptor {
    return self.registry.messageContainingOneof(oneof) orelse error.UnknownField;
}

pub fn oneofContainingFile(self: Reflection, message_descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!*const schema.FileDescriptor {
    _ = try self.oneofContainingType(message_descriptor, oneof);
    return try self.fileOfMessage(message_descriptor);
}

pub fn oneofDirectContainingFile(self: Reflection, oneof: *const schema.OneofDescriptor) Error!*const schema.FileDescriptor {
    return self.registry.fileContainingOneof(oneof) orelse error.UnknownField;
}

pub fn oneofDirectIndex(self: Reflection, oneof: *const schema.OneofDescriptor) Error!usize {
    return try self.oneofIndex(try self.oneofDirectContainingType(oneof), oneof);
}

pub fn oneofFields(self: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error![]*const schema.FieldDescriptor {
    _ = try self.oneofByName(descriptor, name);
    return try descriptor.oneofFieldsAlloc(self.allocator, name);
}

pub fn oneofDescriptorFields(self: Reflection, descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error![]*const schema.FieldDescriptor {
    _ = try self.oneofContainingType(descriptor, oneof);
    return try descriptor.oneofFieldsAlloc(self.allocator, oneof.name);
}

pub fn oneofFieldCount(self: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!usize {
    _ = try self.oneofByName(descriptor, name);
    return descriptor.oneofFieldCount(name);
}

pub fn oneofDescriptorFieldCount(self: Reflection, descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor) Error!usize {
    _ = try self.oneofContainingType(descriptor, oneof);
    return descriptor.oneofFieldCount(oneof.name);
}

pub fn oneofFieldAt(self: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8, index: usize) Error!*const schema.FieldDescriptor {
    _ = try self.oneofByName(descriptor, name);
    return descriptor.oneofFieldAt(name, index) orelse error.UnknownField;
}

pub fn oneofDescriptorFieldAt(self: Reflection, descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor, index: usize) Error!*const schema.FieldDescriptor {
    _ = try self.oneofContainingType(descriptor, oneof);
    return descriptor.oneofFieldAt(oneof.name, index) orelse error.UnknownField;
}

pub fn oneofFieldIndex(self: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8, field: *const schema.FieldDescriptor) Error!usize {
    _ = try self.oneofByName(descriptor, name);
    return descriptor.oneofFieldIndex(name, field) orelse error.UnknownField;
}

pub fn oneofDescriptorFieldIndex(self: Reflection, descriptor: *const schema.MessageDescriptor, oneof: *const schema.OneofDescriptor, field: *const schema.FieldDescriptor) Error!usize {
    _ = try self.oneofContainingType(descriptor, oneof);
    return descriptor.oneofFieldIndex(oneof.name, field) orelse error.UnknownField;
}

pub fn enumValueByName(_: Reflection, descriptor: *const schema.EnumDescriptor, name: []const u8) Error!*const schema.EnumValueDescriptor {
    return descriptor.findValue(name) orelse error.UnknownEnum;
}

pub fn enumValueByFullName(self: Reflection, name: []const u8) Error!*const schema.EnumValueDescriptor {
    return self.registry.findEnumValue(name, null) orelse error.UnknownEnum;
}

pub fn enumValueByNumber(_: Reflection, descriptor: *const schema.EnumDescriptor, number: i32) Error!*const schema.EnumValueDescriptor {
    return descriptor.findValueByNumber(number) orelse error.UnknownEnum;
}

pub fn enumValuesByNumber(self: Reflection, descriptor: *const schema.EnumDescriptor, number: i32) Error![]*const schema.EnumValueDescriptor {
    return try descriptor.valuesByNumberAlloc(self.allocator, number);
}

pub fn enumValueCountByNumber(_: Reflection, descriptor: *const schema.EnumDescriptor, number: i32) usize {
    var count: usize = 0;
    for (descriptor.values.items) |*value| {
        if (value.number == number) count += 1;
    }
    return count;
}

pub fn enumValueAtByNumber(_: Reflection, descriptor: *const schema.EnumDescriptor, number: i32, index: usize) Error!*const schema.EnumValueDescriptor {
    var number_index: usize = 0;
    for (descriptor.values.items) |*value| {
        if (value.number != number) continue;
        if (number_index == index) return value;
        number_index += 1;
    }
    return error.UnknownEnum;
}

pub fn enumValueIndexByNumber(_: Reflection, descriptor: *const schema.EnumDescriptor, number: i32, value: *const schema.EnumValueDescriptor) Error!usize {
    var number_index: usize = 0;
    for (descriptor.values.items) |*candidate| {
        if (candidate.number != number) continue;
        if (candidate == value) return number_index;
        number_index += 1;
    }
    return error.UnknownEnum;
}

pub fn enumAllowAlias(_: Reflection, descriptor: *const schema.EnumDescriptor) bool {
    return descriptor.allowAlias();
}

pub fn enumType(self: Reflection, descriptor: *const schema.EnumDescriptor) Error!schema.FeatureSet.EnumType {
    return descriptor.enumType(try self.fileOfEnum(descriptor));
}

pub fn enumReservedName(_: Reflection, descriptor: *const schema.EnumDescriptor, name: []const u8) bool {
    return descriptor.isReservedName(name);
}

pub fn enumReservedNameCount(_: Reflection, descriptor: *const schema.EnumDescriptor) usize {
    return descriptor.reserved_names.items.len;
}

pub fn enumReservedNameAt(_: Reflection, descriptor: *const schema.EnumDescriptor, index: usize) Error![]const u8 {
    if (index >= descriptor.reserved_names.items.len) return error.UnknownEnum;
    return descriptor.reserved_names.items[index];
}

pub fn enumReservedNameIndex(_: Reflection, descriptor: *const schema.EnumDescriptor, name: []const u8) Error!usize {
    for (descriptor.reserved_names.items, 0..) |reserved_name, index| {
        if (std.mem.eql(u8, reserved_name, name)) return index;
    }
    return error.UnknownEnum;
}

pub fn enumReservedNumber(_: Reflection, descriptor: *const schema.EnumDescriptor, number: i64) bool {
    return descriptor.isReservedNumber(number);
}

pub fn enumReservedRange(_: Reflection, descriptor: *const schema.EnumDescriptor, number: i64) ?*const schema.ReservedRange {
    return descriptor.reservedRangeForNumber(number);
}

pub fn enumReservedRangeCount(_: Reflection, descriptor: *const schema.EnumDescriptor) usize {
    return descriptor.reserved_ranges.items.len;
}

pub fn enumReservedRangeAt(_: Reflection, descriptor: *const schema.EnumDescriptor, index: usize) Error!schema.ReservedRange {
    if (index >= descriptor.reserved_ranges.items.len) return error.UnknownEnum;
    return descriptor.reserved_ranges.items[index];
}

pub fn enumReservedRangeIndex(_: Reflection, descriptor: *const schema.EnumDescriptor, range: schema.ReservedRange) Error!usize {
    for (descriptor.reserved_ranges.items, 0..) |candidate, index| {
        if (candidate.start == range.start and candidate.end == range.end) return index;
    }
    return error.UnknownEnum;
}

pub fn reservedRangeStart(_: Reflection, range: schema.ReservedRange) i64 {
    return range.start;
}

pub fn reservedRangeHasExplicitEnd(_: Reflection, range: schema.ReservedRange) bool {
    return range.end != null;
}

pub fn reservedRangeExplicitEnd(_: Reflection, range: schema.ReservedRange) Error!i64 {
    return range.end orelse error.MissingField;
}

pub fn reservedRangeEnd(_: Reflection, range: schema.ReservedRange, max_end: i64) i64 {
    return range.effectiveEnd(max_end);
}

pub fn messageReservedRangeEnd(_: Reflection, descriptor: *const schema.MessageDescriptor, range: schema.ReservedRange) i64 {
    return range.effectiveEnd(descriptor.extensionRangeMaxExclusive());
}

pub fn reservedRangeContains(_: Reflection, range: schema.ReservedRange, number: i64, max_end: i64) bool {
    return range.containsWithMax(number, max_end);
}

pub fn messageReservedRangeContains(_: Reflection, descriptor: *const schema.MessageDescriptor, range: schema.ReservedRange, number: i64) bool {
    return range.containsWithMax(number, descriptor.extensionRangeMaxExclusive());
}
