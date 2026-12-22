const std = @import("std");
const schema = @import("../schema.zig");
const parser = @import("../parser.zig");
const registry_mod = @import("../registry.zig");
const dynamic = @import("../dynamic.zig");
const wire = @import("../wire.zig");

const Reflection = @import("../reflect.zig").Reflection;
const Error = @import("../reflect.zig").Error;

const helpers = @import("helpers.zig");
const importKindCount = helpers.importKindCount;
const importOfKindAt = helpers.importOfKindAt;

pub fn file(self: Reflection, path: []const u8) Error!*const schema.FileDescriptor {
    return self.registry.findFile(path) orelse error.UnknownFile;
}

pub fn fileName(_: Reflection, file_descriptor: *const schema.FileDescriptor) []const u8 {
    return file_descriptor.name;
}

pub fn filePackage(_: Reflection, file_descriptor: *const schema.FileDescriptor) []const u8 {
    return file_descriptor.package;
}

pub fn fileSyntax(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.Syntax {
    return file_descriptor.syntax;
}

pub fn fileEdition(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.Edition {
    return file_descriptor.edition;
}

pub fn fileFeatures(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet {
    return file_descriptor.features;
}

pub fn featureSetFieldPresence(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.FieldPresence {
    return features.field_presence;
}

pub fn featureSetEnumType(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.EnumType {
    return features.enum_type;
}

pub fn featureSetRepeatedFieldEncoding(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.RepeatedFieldEncoding {
    return features.repeated_field_encoding;
}

pub fn featureSetUtf8Validation(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.Utf8Validation {
    return features.utf8_validation;
}

pub fn featureSetMessageEncoding(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.MessageEncoding {
    return features.message_encoding;
}

pub fn featureSetJsonFormat(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.JsonFormat {
    return features.json_format;
}

pub fn featureSetEnforceNamingStyle(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.EnforceNamingStyle {
    return features.enforce_naming_style;
}

pub fn featureSetDefaultSymbolVisibility(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.DefaultSymbolVisibility {
    return features.default_symbol_visibility;
}

pub fn featureSetEnforceProtoLimits(_: Reflection, features: schema.FeatureSet) schema.FeatureSet.EnforceProtoLimits {
    return features.enforce_proto_limits;
}

pub fn featureSetEqual(_: Reflection, lhs: schema.FeatureSet, rhs: schema.FeatureSet) bool {
    return lhs.eql(rhs);
}

pub fn featureSetDefaultsCount(_: Reflection, defaults: *const schema.FeatureSetDefaults) usize {
    return defaults.defaults.items.len;
}

pub fn featureSetDefaultsAt(_: Reflection, defaults: *const schema.FeatureSetDefaults, index: usize) Error!*const schema.FeatureSetEditionDefault {
    if (index >= defaults.defaults.items.len) return error.UnknownField;
    return &defaults.defaults.items[index];
}

pub fn featureSetDefaultsIndex(_: Reflection, defaults: *const schema.FeatureSetDefaults, entry: *const schema.FeatureSetEditionDefault) Error!usize {
    for (defaults.defaults.items, 0..) |*candidate, index| {
        if (candidate == entry) return index;
    }
    return error.UnknownField;
}

pub fn featureSetDefaultsForEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults, edition: schema.Edition) Error!*const schema.FeatureSetEditionDefault {
    return defaults.defaultsForEdition(edition) orelse error.UnknownField;
}

pub fn featureSetDefaultsHasOverridableFeaturesForEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults, edition: schema.Edition) bool {
    return defaults.overridableFeaturesForEdition(edition) != null;
}

pub fn featureSetDefaultsOverridableFeaturesForEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults, edition: schema.Edition) Error!schema.FeatureSet {
    return defaults.overridableFeaturesForEdition(edition) orelse error.MissingField;
}

pub fn featureSetDefaultsHasFixedFeaturesForEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults, edition: schema.Edition) bool {
    return defaults.fixedFeaturesForEdition(edition) != null;
}

pub fn featureSetDefaultsFixedFeaturesForEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults, edition: schema.Edition) Error!schema.FeatureSet {
    return defaults.fixedFeaturesForEdition(edition) orelse error.MissingField;
}

pub fn featureSetDefaultsHasMinimumEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults) bool {
    return defaults.minimum_edition != null;
}

pub fn featureSetDefaultsMinimumEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults) Error!schema.Edition {
    return defaults.minimum_edition orelse error.MissingField;
}

pub fn featureSetDefaultsHasMaximumEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults) bool {
    return defaults.maximum_edition != null;
}

pub fn featureSetDefaultsMaximumEdition(_: Reflection, defaults: *const schema.FeatureSetDefaults) Error!schema.Edition {
    return defaults.maximum_edition orelse error.MissingField;
}

pub fn featureSetEditionDefaultEdition(_: Reflection, entry: *const schema.FeatureSetEditionDefault) schema.Edition {
    return entry.edition;
}

pub fn featureSetEditionDefaultHasOverridableFeatures(_: Reflection, entry: *const schema.FeatureSetEditionDefault) bool {
    return entry.overridable_features != null;
}

pub fn featureSetEditionDefaultOverridableFeatures(_: Reflection, entry: *const schema.FeatureSetEditionDefault) Error!schema.FeatureSet {
    return entry.overridable_features orelse error.MissingField;
}

pub fn featureSetEditionDefaultHasFixedFeatures(_: Reflection, entry: *const schema.FeatureSetEditionDefault) bool {
    return entry.fixed_features != null;
}

pub fn featureSetEditionDefaultFixedFeatures(_: Reflection, entry: *const schema.FeatureSetEditionDefault) Error!schema.FeatureSet {
    return entry.fixed_features orelse error.MissingField;
}

pub fn fileFieldPresence(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.FieldPresence {
    return file_descriptor.features.field_presence;
}

pub fn fileEnumType(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.EnumType {
    return file_descriptor.features.enum_type;
}

pub fn fileRepeatedFieldEncoding(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.RepeatedFieldEncoding {
    return file_descriptor.features.repeated_field_encoding;
}

pub fn fileUtf8Validation(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.Utf8Validation {
    return file_descriptor.features.utf8_validation;
}

pub fn fileMessageEncoding(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.MessageEncoding {
    return file_descriptor.features.message_encoding;
}

pub fn fileJsonFormat(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.JsonFormat {
    return file_descriptor.features.json_format;
}

pub fn fileOptimizeFor(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?schema.FileOptimizeMode {
    return file_descriptor.optimizeFor();
}

pub fn fileJavaPackage(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "java_package");
}

pub fn fileJavaOuterClassname(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "java_outer_classname");
}

pub fn fileGoPackage(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "go_package");
}

pub fn fileJavaMultipleFiles(_: Reflection, file_descriptor: *const schema.FileDescriptor) bool {
    return schema.optionBool(file_descriptor.options.items, "java_multiple_files") orelse false;
}

pub fn fileJavaStringCheckUtf8(_: Reflection, file_descriptor: *const schema.FileDescriptor) bool {
    return schema.optionBool(file_descriptor.options.items, "java_string_check_utf8") orelse false;
}

pub fn fileJavaGenerateEqualsAndHash(_: Reflection, file_descriptor: *const schema.FileDescriptor) bool {
    return schema.optionBool(file_descriptor.options.items, "java_generate_equals_and_hash") orelse false;
}

pub fn fileCcEnableArenas(_: Reflection, file_descriptor: *const schema.FileDescriptor) bool {
    return schema.optionBool(file_descriptor.options.items, "cc_enable_arenas") orelse false;
}

pub fn fileObjcClassPrefix(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "objc_class_prefix");
}

pub fn fileCsharpNamespace(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "csharp_namespace");
}

pub fn fileSwiftPrefix(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "swift_prefix");
}

pub fn filePhpClassPrefix(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "php_class_prefix");
}

pub fn filePhpNamespace(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "php_namespace");
}

pub fn filePhpMetadataNamespace(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "php_metadata_namespace");
}

pub fn fileRubyPackage(_: Reflection, file_descriptor: *const schema.FileDescriptor) ?[]const u8 {
    return schema.optionString(file_descriptor.options.items, "ruby_package");
}

pub fn fileCcGenericServices(_: Reflection, file_descriptor: *const schema.FileDescriptor) bool {
    return schema.optionBool(file_descriptor.options.items, "cc_generic_services") orelse false;
}

pub fn fileJavaGenericServices(_: Reflection, file_descriptor: *const schema.FileDescriptor) bool {
    return schema.optionBool(file_descriptor.options.items, "java_generic_services") orelse false;
}

pub fn filePyGenericServices(_: Reflection, file_descriptor: *const schema.FileDescriptor) bool {
    return schema.optionBool(file_descriptor.options.items, "py_generic_services") orelse false;
}

pub fn fileEnforceNamingStyle(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.EnforceNamingStyle {
    return file_descriptor.features.enforce_naming_style;
}

pub fn fileDefaultSymbolVisibility(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.DefaultSymbolVisibility {
    return file_descriptor.features.default_symbol_visibility;
}

pub fn fileEnforceProtoLimits(_: Reflection, file_descriptor: *const schema.FileDescriptor) schema.FeatureSet.EnforceProtoLimits {
    return file_descriptor.features.enforce_proto_limits;
}

pub fn fileOptions(_: Reflection, file_descriptor: *const schema.FileDescriptor) []const schema.FieldOption {
    return file_descriptor.options.items;
}

pub fn fileIsPlaceholder(_: Reflection, _: *const schema.FileDescriptor) bool {
    return false;
}

pub fn sourceLocation(_: Reflection, file_descriptor: *const schema.FileDescriptor, path: []const i32) Error!*const schema.SourceCodeInfo.Location {
    return file_descriptor.source_code_info.location(path) orelse error.UnknownField;
}

pub fn sourceLocationExists(_: Reflection, file_descriptor: *const schema.FileDescriptor, path: []const i32) bool {
    return file_descriptor.source_code_info.location(path) != null;
}

pub fn sourceLocationCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return file_descriptor.source_code_info.locations.items.len;
}

pub fn sourceLocationAt(_: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.SourceCodeInfo.Location {
    if (index >= file_descriptor.source_code_info.locations.items.len) return error.UnknownField;
    return &file_descriptor.source_code_info.locations.items[index];
}

pub fn sourceLocationIndex(_: Reflection, file_descriptor: *const schema.FileDescriptor, location: *const schema.SourceCodeInfo.Location) Error!usize {
    for (file_descriptor.source_code_info.locations.items, 0..) |*candidate, index| {
        if (candidate == location) return index;
    }
    return error.UnknownField;
}

pub fn sourceLocationPath(_: Reflection, location: *const schema.SourceCodeInfo.Location) []const i32 {
    return location.path.items;
}

pub fn sourceLocationPathCount(_: Reflection, location: *const schema.SourceCodeInfo.Location) usize {
    return location.path.items.len;
}

pub fn sourceLocationPathAt(_: Reflection, location: *const schema.SourceCodeInfo.Location, index: usize) Error!i32 {
    if (index >= location.path.items.len) return error.UnknownField;
    return location.path.items[index];
}

pub fn sourceLocationPathIndex(_: Reflection, location: *const schema.SourceCodeInfo.Location, value: i32) Error!usize {
    for (location.path.items, 0..) |candidate, index| {
        if (candidate == value) return index;
    }
    return error.UnknownField;
}

pub fn sourceLocationSpan(_: Reflection, location: *const schema.SourceCodeInfo.Location) []const i32 {
    return location.span.items;
}

pub fn sourceLocationSpanCount(_: Reflection, location: *const schema.SourceCodeInfo.Location) usize {
    return location.span.items.len;
}

pub fn sourceLocationSpanAt(_: Reflection, location: *const schema.SourceCodeInfo.Location, index: usize) Error!i32 {
    if (index >= location.span.items.len) return error.UnknownField;
    return location.span.items[index];
}

pub fn sourceLocationSpanIndex(_: Reflection, location: *const schema.SourceCodeInfo.Location, value: i32) Error!usize {
    for (location.span.items, 0..) |candidate, index| {
        if (candidate == value) return index;
    }
    return error.UnknownField;
}

pub fn sourceLocationStartLine(_: Reflection, location: *const schema.SourceCodeInfo.Location) Error!i32 {
    if (location.span.items.len < 3) return error.UnknownField;
    return location.span.items[0];
}

pub fn sourceLocationStartColumn(_: Reflection, location: *const schema.SourceCodeInfo.Location) Error!i32 {
    if (location.span.items.len < 3) return error.UnknownField;
    return location.span.items[1];
}

pub fn sourceLocationEndLine(_: Reflection, location: *const schema.SourceCodeInfo.Location) Error!i32 {
    if (location.span.items.len < 3) return error.UnknownField;
    return if (location.span.items.len == 3) location.span.items[0] else location.span.items[2];
}

pub fn sourceLocationEndColumn(_: Reflection, location: *const schema.SourceCodeInfo.Location) Error!i32 {
    if (location.span.items.len < 3) return error.UnknownField;
    return if (location.span.items.len == 3) location.span.items[2] else location.span.items[3];
}

pub fn sourceLocationHasLeadingComments(_: Reflection, location: *const schema.SourceCodeInfo.Location) bool {
    return location.leading_comments != null;
}

pub fn sourceLocationLeadingComments(_: Reflection, location: *const schema.SourceCodeInfo.Location) ?[]const u8 {
    return location.leading_comments;
}

pub fn sourceLocationHasTrailingComments(_: Reflection, location: *const schema.SourceCodeInfo.Location) bool {
    return location.trailing_comments != null;
}

pub fn sourceLocationTrailingComments(_: Reflection, location: *const schema.SourceCodeInfo.Location) ?[]const u8 {
    return location.trailing_comments;
}

pub fn sourceLocationLeadingDetachedCommentCount(_: Reflection, location: *const schema.SourceCodeInfo.Location) usize {
    return location.leading_detached_comments.items.len;
}

pub fn sourceLocationLeadingDetachedCommentAt(_: Reflection, location: *const schema.SourceCodeInfo.Location, index: usize) Error![]const u8 {
    if (index >= location.leading_detached_comments.items.len) return error.UnknownField;
    return location.leading_detached_comments.items[index];
}

pub fn sourceLocationLeadingDetachedCommentIndex(_: Reflection, location: *const schema.SourceCodeInfo.Location, comment: []const u8) Error!usize {
    for (location.leading_detached_comments.items, 0..) |candidate, index| {
        if (std.mem.eql(u8, candidate, comment)) return index;
    }
    return error.UnknownField;
}

pub fn generatedAnnotation(_: Reflection, generated_code_info: *const schema.GeneratedCodeInfo, path: []const i32) Error!*const schema.GeneratedCodeInfo.Annotation {
    return generated_code_info.annotation(path) orelse error.UnknownField;
}

pub fn generatedAnnotationExists(_: Reflection, generated_code_info: *const schema.GeneratedCodeInfo, path: []const i32) bool {
    return generated_code_info.annotation(path) != null;
}

pub fn generatedAnnotationCount(_: Reflection, generated_code_info: *const schema.GeneratedCodeInfo) usize {
    return generated_code_info.annotations.items.len;
}

pub fn generatedAnnotationAt(_: Reflection, generated_code_info: *const schema.GeneratedCodeInfo, index: usize) Error!*const schema.GeneratedCodeInfo.Annotation {
    if (index >= generated_code_info.annotations.items.len) return error.UnknownField;
    return &generated_code_info.annotations.items[index];
}

pub fn generatedAnnotationIndex(_: Reflection, generated_code_info: *const schema.GeneratedCodeInfo, annotation: *const schema.GeneratedCodeInfo.Annotation) Error!usize {
    for (generated_code_info.annotations.items, 0..) |*candidate, index| {
        if (candidate == annotation) return index;
    }
    return error.UnknownField;
}

pub fn generatedAnnotationPath(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) []const i32 {
    return annotation.path.items;
}

pub fn generatedAnnotationPathCount(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) usize {
    return annotation.path.items.len;
}

pub fn generatedAnnotationPathAt(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation, index: usize) Error!i32 {
    if (index >= annotation.path.items.len) return error.UnknownField;
    return annotation.path.items[index];
}

pub fn generatedAnnotationPathIndex(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation, value: i32) Error!usize {
    for (annotation.path.items, 0..) |candidate, index| {
        if (candidate == value) return index;
    }
    return error.UnknownField;
}

pub fn generatedAnnotationHasSourceFile(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) bool {
    return annotation.source_file != null;
}

pub fn generatedAnnotationSourceFile(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) Error![]const u8 {
    return annotation.source_file orelse error.MissingField;
}

pub fn generatedAnnotationHasBegin(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) bool {
    return annotation.begin != null;
}

pub fn generatedAnnotationBegin(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) Error!i32 {
    return annotation.begin orelse error.MissingField;
}

pub fn generatedAnnotationHasEnd(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) bool {
    return annotation.end != null;
}

pub fn generatedAnnotationEnd(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) Error!i32 {
    return annotation.end orelse error.MissingField;
}

pub fn generatedAnnotationHasSemantic(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) bool {
    return annotation.semantic != null;
}

pub fn generatedAnnotationSemantic(_: Reflection, annotation: *const schema.GeneratedCodeInfo.Annotation) Error!schema.GeneratedCodeInfo.Semantic {
    return annotation.semantic orelse error.MissingField;
}

pub fn fileImport(_: Reflection, file_descriptor: *const schema.FileDescriptor, path: []const u8) Error!schema.Import {
    return file_descriptor.findImport(path) orelse error.UnknownFile;
}

pub fn importPath(_: Reflection, import: schema.Import) []const u8 {
    return import.path;
}

pub fn importKind(_: Reflection, import: schema.Import) schema.Import.Kind {
    return import.kind;
}

pub fn importIsPublic(_: Reflection, import: schema.Import) bool {
    return import.kind == .public;
}

pub fn importIsWeak(_: Reflection, import: schema.Import) bool {
    return import.kind == .weak;
}

pub fn importIsOption(_: Reflection, import: schema.Import) bool {
    return import.kind == .option;
}

pub fn fileHasMissingWeakImport(_: Reflection, file_descriptor: *const schema.FileDescriptor, path: []const u8) bool {
    return file_descriptor.hasMissingWeakImport(path);
}

pub fn fileMissingWeakImportCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return file_descriptor.missing_weak_imports.items.len;
}

pub fn fileMissingWeakImportAt(_: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error![]const u8 {
    if (index >= file_descriptor.missing_weak_imports.items.len) return error.UnknownFile;
    return file_descriptor.missing_weak_imports.items[index];
}

pub fn fileMissingWeakImportIndex(_: Reflection, file_descriptor: *const schema.FileDescriptor, path: []const u8) Error!usize {
    for (file_descriptor.missing_weak_imports.items, 0..) |missing, index| {
        if (std.mem.eql(u8, missing, path)) return index;
    }
    return error.UnknownFile;
}

pub fn fileImportCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return file_descriptor.importCount();
}

pub fn fileImportAt(_: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!schema.Import {
    return file_descriptor.importAt(index) orelse error.UnknownFile;
}

pub fn fileImportIndex(_: Reflection, file_descriptor: *const schema.FileDescriptor, path: []const u8) Error!usize {
    for (file_descriptor.imports.items, 0..) |import, index| {
        if (std.mem.eql(u8, import.path, path)) return index;
    }
    return error.UnknownFile;
}

pub fn fileDependencyCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return file_descriptor.imports.items.len;
}

pub fn fileDependency(self: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.FileDescriptor {
    if (index >= file_descriptor.imports.items.len) return error.UnknownFile;
    return try self.file(file_descriptor.imports.items[index].path);
}

pub fn fileDependencyIndex(self: Reflection, file_descriptor: *const schema.FileDescriptor, dependency: *const schema.FileDescriptor) Error!usize {
    for (file_descriptor.imports.items, 0..) |import, index| {
        const imported = self.registry.findFile(import.path) orelse continue;
        if (registry_mod.sameFile(imported, dependency)) return index;
    }
    return error.UnknownFile;
}

pub fn filePublicDependencyCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return importKindCount(file_descriptor, .public);
}

pub fn filePublicDependency(self: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.FileDescriptor {
    const import = importOfKindAt(file_descriptor, .public, index) orelse return error.UnknownFile;
    return try self.file(import.path);
}

pub fn filePublicDependencyIndex(self: Reflection, file_descriptor: *const schema.FileDescriptor, dependency: *const schema.FileDescriptor) Error!usize {
    return fileDependencyIndexOfKind(self, file_descriptor, .public, dependency) orelse error.UnknownFile;
}

pub fn fileWeakDependencyCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return importKindCount(file_descriptor, .weak);
}

pub fn fileWeakDependency(self: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.FileDescriptor {
    const import = importOfKindAt(file_descriptor, .weak, index) orelse return error.UnknownFile;
    return try self.file(import.path);
}

pub fn fileWeakDependencyIndex(self: Reflection, file_descriptor: *const schema.FileDescriptor, dependency: *const schema.FileDescriptor) Error!usize {
    return fileDependencyIndexOfKind(self, file_descriptor, .weak, dependency) orelse error.UnknownFile;
}

pub fn fileOptionDependencyCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return importKindCount(file_descriptor, .option);
}

pub fn fileOptionDependency(self: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.FileDescriptor {
    const import = importOfKindAt(file_descriptor, .option, index) orelse return error.UnknownFile;
    return try self.file(import.path);
}

pub fn fileOptionDependencyIndex(self: Reflection, file_descriptor: *const schema.FileDescriptor, dependency: *const schema.FileDescriptor) Error!usize {
    return fileDependencyIndexOfKind(self, file_descriptor, .option, dependency) orelse error.UnknownFile;
}

fn fileDependencyIndexOfKind(self: Reflection, file_descriptor: *const schema.FileDescriptor, kind: schema.Import.Kind, dependency: *const schema.FileDescriptor) ?usize {
    var seen: usize = 0;
    for (file_descriptor.imports.items) |import| {
        if (import.kind != kind) continue;
        const imported = self.registry.findFile(import.path) orelse {
            seen += 1;
            continue;
        };
        if (registry_mod.sameFile(imported, dependency)) return seen;
        seen += 1;
    }
    return null;
}

pub fn fileMessageCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return file_descriptor.messageCount();
}

pub fn fileMessageAt(_: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.MessageDescriptor {
    return file_descriptor.messageAt(index) orelse error.UnknownMessage;
}

pub fn fileMessage(_: Reflection, file_descriptor: *const schema.FileDescriptor, name: []const u8) Error!*const schema.MessageDescriptor {
    return file_descriptor.findMessage(name) orelse error.UnknownMessage;
}

pub fn fileMessageIndex(_: Reflection, file_descriptor: *const schema.FileDescriptor, descriptor: *const schema.MessageDescriptor) Error!usize {
    for (file_descriptor.messages.items, 0..) |*candidate, index| {
        if (candidate == descriptor) return index;
    }
    return error.UnknownMessage;
}

pub fn fileMessageDeep(_: Reflection, file_descriptor: *const schema.FileDescriptor, name: []const u8) Error!*const schema.MessageDescriptor {
    return file_descriptor.findMessageDeep(name) orelse error.UnknownMessage;
}

pub fn fileEnumCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return file_descriptor.enumCount();
}

pub fn fileEnumAt(_: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.EnumDescriptor {
    return file_descriptor.enumAt(index) orelse error.UnknownEnum;
}

pub fn fileEnum(_: Reflection, file_descriptor: *const schema.FileDescriptor, name: []const u8) Error!*const schema.EnumDescriptor {
    return file_descriptor.findEnum(name) orelse error.UnknownEnum;
}

pub fn fileEnumIndex(_: Reflection, file_descriptor: *const schema.FileDescriptor, descriptor: *const schema.EnumDescriptor) Error!usize {
    for (file_descriptor.enums.items, 0..) |*candidate, index| {
        if (candidate == descriptor) return index;
    }
    return error.UnknownEnum;
}

pub fn fileEnumValue(_: Reflection, file_descriptor: *const schema.FileDescriptor, name: []const u8) Error!*const schema.EnumValueDescriptor {
    return file_descriptor.findEnumValue(name) orelse error.UnknownEnum;
}

pub fn fileEnumDeep(_: Reflection, file_descriptor: *const schema.FileDescriptor, name: []const u8) Error!*const schema.EnumDescriptor {
    return file_descriptor.findEnumDeep(name) orelse error.UnknownEnum;
}

pub fn fileServiceCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return file_descriptor.serviceCount();
}

pub fn fileServiceAt(_: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.ServiceDescriptor {
    return file_descriptor.serviceAt(index) orelse error.UnknownService;
}

pub fn fileServiceIndex(_: Reflection, file_descriptor: *const schema.FileDescriptor, descriptor: *const schema.ServiceDescriptor) Error!usize {
    for (file_descriptor.services.items, 0..) |*candidate, index| {
        if (candidate == descriptor) return index;
    }
    return error.UnknownService;
}

pub fn fileExtensionCount(_: Reflection, file_descriptor: *const schema.FileDescriptor) usize {
    return file_descriptor.extensionCount();
}

pub fn fileExtensionAt(_: Reflection, file_descriptor: *const schema.FileDescriptor, index: usize) Error!*const schema.FieldDescriptor {
    return file_descriptor.extensionAt(index) orelse error.UnknownField;
}

pub fn fileExtension(_: Reflection, file_descriptor: *const schema.FileDescriptor, name: []const u8) Error!*const schema.FieldDescriptor {
    return file_descriptor.findExtension(name) orelse error.UnknownField;
}

pub fn fileExtensionByLowercaseName(_: Reflection, file_descriptor: *const schema.FileDescriptor, lowercase_name: []const u8) Error!*const schema.FieldDescriptor {
    return file_descriptor.findExtensionByLowercaseName(lowercase_name) orelse error.UnknownField;
}

pub fn fileExtensionByCamelcaseName(_: Reflection, file_descriptor: *const schema.FileDescriptor, camelcase_name: []const u8) Error!*const schema.FieldDescriptor {
    return file_descriptor.findExtensionByCamelcaseName(camelcase_name) orelse error.UnknownField;
}

pub fn fileExtensionIndex(_: Reflection, file_descriptor: *const schema.FileDescriptor, field: *const schema.FieldDescriptor) Error!usize {
    for (file_descriptor.extensions.items, 0..) |*candidate, index| {
        if (candidate == field) return index;
    }
    return error.UnknownField;
}

pub fn fileCanSee(self: Reflection, from: *const schema.FileDescriptor, to: *const schema.FileDescriptor) bool {
    return self.registry.fileCanSee(from, to);
}

pub fn fileContainingSymbol(self: Reflection, symbol_name: []const u8) Error!*const schema.FileDescriptor {
    return self.registry.findFileContainingSymbol(symbol_name) orelse error.UnknownFile;
}

pub fn importChain(self: Reflection, from: *const schema.FileDescriptor, to: *const schema.FileDescriptor) ?registry_mod.ImportChain {
    return self.registry.importChain(from, to);
}

pub fn importChainByPath(self: Reflection, from_path: []const u8, to_path: []const u8) Error!?registry_mod.ImportChain {
    return self.importChain(try self.file(from_path), try self.file(to_path));
}

pub fn importChainLength(_: Reflection, chain: registry_mod.ImportChain) usize {
    return chain.len;
}

pub fn importChainPathAt(_: Reflection, chain: registry_mod.ImportChain, index: usize) Error![]const u8 {
    if (index >= chain.len) return error.UnknownFile;
    return chain.paths[index];
}

pub fn importChainPathIndex(_: Reflection, chain: registry_mod.ImportChain, path: []const u8) Error!usize {
    for (chain.slice(), 0..) |candidate, index| {
        if (std.mem.eql(u8, candidate, path)) return index;
    }
    return error.UnknownFile;
}

pub fn importChainPaths(_: Reflection, chain: registry_mod.ImportChain) []const []const u8 {
    return chain.slice();
}
