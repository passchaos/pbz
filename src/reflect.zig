const std = @import("std");
const schema = @import("schema.zig");
const registry_mod = @import("registry.zig");
const dynamic = @import("dynamic.zig");
const wire = @import("wire.zig");

pub const Error = dynamic.DecodeError || dynamic.ValidationError || error{ UnknownFile, UnknownMessage, UnknownEnum, UnknownService, UnknownField, MissingField, InvalidEnumValue };

const ValueTag = std.meta.Tag(dynamic.Value);
const DefaultTag = std.meta.Tag(dynamic.DefaultValue);
const OptionTag = std.meta.Tag(schema.OptionValue);

const file_metadata = @import("reflect/file.zig");
const descriptor_metadata = @import("reflect/descriptor.zig");

pub const Reflection = struct {
    allocator: std.mem.Allocator,
    registry: *const registry_mod.Registry,

    pub fn init(allocator: std.mem.Allocator, registry: *const registry_mod.Registry) Reflection {
        return .{ .allocator = allocator, .registry = registry };
    }

    pub const file = file_metadata.file;
    pub const fileName = file_metadata.fileName;
    pub const filePackage = file_metadata.filePackage;
    pub const fileSyntax = file_metadata.fileSyntax;
    pub const fileEdition = file_metadata.fileEdition;
    pub const fileFeatures = file_metadata.fileFeatures;
    pub const featureSetFieldPresence = file_metadata.featureSetFieldPresence;
    pub const featureSetEnumType = file_metadata.featureSetEnumType;
    pub const featureSetRepeatedFieldEncoding = file_metadata.featureSetRepeatedFieldEncoding;
    pub const featureSetUtf8Validation = file_metadata.featureSetUtf8Validation;
    pub const featureSetMessageEncoding = file_metadata.featureSetMessageEncoding;
    pub const featureSetJsonFormat = file_metadata.featureSetJsonFormat;
    pub const featureSetEnforceNamingStyle = file_metadata.featureSetEnforceNamingStyle;
    pub const featureSetDefaultSymbolVisibility = file_metadata.featureSetDefaultSymbolVisibility;
    pub const featureSetEnforceProtoLimits = file_metadata.featureSetEnforceProtoLimits;
    pub const featureSetEqual = file_metadata.featureSetEqual;
    pub const featureSetDefaultsCount = file_metadata.featureSetDefaultsCount;
    pub const featureSetDefaultsAt = file_metadata.featureSetDefaultsAt;
    pub const featureSetDefaultsIndex = file_metadata.featureSetDefaultsIndex;
    pub const featureSetDefaultsForEdition = file_metadata.featureSetDefaultsForEdition;
    pub const featureSetDefaultsHasOverridableFeaturesForEdition = file_metadata.featureSetDefaultsHasOverridableFeaturesForEdition;
    pub const featureSetDefaultsOverridableFeaturesForEdition = file_metadata.featureSetDefaultsOverridableFeaturesForEdition;
    pub const featureSetDefaultsHasFixedFeaturesForEdition = file_metadata.featureSetDefaultsHasFixedFeaturesForEdition;
    pub const featureSetDefaultsFixedFeaturesForEdition = file_metadata.featureSetDefaultsFixedFeaturesForEdition;
    pub const featureSetDefaultsHasMinimumEdition = file_metadata.featureSetDefaultsHasMinimumEdition;
    pub const featureSetDefaultsMinimumEdition = file_metadata.featureSetDefaultsMinimumEdition;
    pub const featureSetDefaultsHasMaximumEdition = file_metadata.featureSetDefaultsHasMaximumEdition;
    pub const featureSetDefaultsMaximumEdition = file_metadata.featureSetDefaultsMaximumEdition;
    pub const featureSetEditionDefaultEdition = file_metadata.featureSetEditionDefaultEdition;
    pub const featureSetEditionDefaultHasOverridableFeatures = file_metadata.featureSetEditionDefaultHasOverridableFeatures;
    pub const featureSetEditionDefaultOverridableFeatures = file_metadata.featureSetEditionDefaultOverridableFeatures;
    pub const featureSetEditionDefaultHasFixedFeatures = file_metadata.featureSetEditionDefaultHasFixedFeatures;
    pub const featureSetEditionDefaultFixedFeatures = file_metadata.featureSetEditionDefaultFixedFeatures;
    pub const fileFieldPresence = file_metadata.fileFieldPresence;
    pub const fileEnumType = file_metadata.fileEnumType;
    pub const fileRepeatedFieldEncoding = file_metadata.fileRepeatedFieldEncoding;
    pub const fileUtf8Validation = file_metadata.fileUtf8Validation;
    pub const fileMessageEncoding = file_metadata.fileMessageEncoding;
    pub const fileJsonFormat = file_metadata.fileJsonFormat;
    pub const fileOptimizeFor = file_metadata.fileOptimizeFor;
    pub const fileJavaPackage = file_metadata.fileJavaPackage;
    pub const fileJavaOuterClassname = file_metadata.fileJavaOuterClassname;
    pub const fileGoPackage = file_metadata.fileGoPackage;
    pub const fileJavaMultipleFiles = file_metadata.fileJavaMultipleFiles;
    pub const fileJavaStringCheckUtf8 = file_metadata.fileJavaStringCheckUtf8;
    pub const fileJavaGenerateEqualsAndHash = file_metadata.fileJavaGenerateEqualsAndHash;
    pub const fileCcEnableArenas = file_metadata.fileCcEnableArenas;
    pub const fileObjcClassPrefix = file_metadata.fileObjcClassPrefix;
    pub const fileCsharpNamespace = file_metadata.fileCsharpNamespace;
    pub const fileSwiftPrefix = file_metadata.fileSwiftPrefix;
    pub const filePhpClassPrefix = file_metadata.filePhpClassPrefix;
    pub const filePhpNamespace = file_metadata.filePhpNamespace;
    pub const filePhpMetadataNamespace = file_metadata.filePhpMetadataNamespace;
    pub const fileRubyPackage = file_metadata.fileRubyPackage;
    pub const fileCcGenericServices = file_metadata.fileCcGenericServices;
    pub const fileJavaGenericServices = file_metadata.fileJavaGenericServices;
    pub const filePyGenericServices = file_metadata.filePyGenericServices;
    pub const fileEnforceNamingStyle = file_metadata.fileEnforceNamingStyle;
    pub const fileDefaultSymbolVisibility = file_metadata.fileDefaultSymbolVisibility;
    pub const fileEnforceProtoLimits = file_metadata.fileEnforceProtoLimits;
    pub const fileOptions = file_metadata.fileOptions;
    pub const fileIsPlaceholder = file_metadata.fileIsPlaceholder;
    pub const sourceLocation = file_metadata.sourceLocation;
    pub const sourceLocationExists = file_metadata.sourceLocationExists;
    pub const sourceLocationCount = file_metadata.sourceLocationCount;
    pub const sourceLocationAt = file_metadata.sourceLocationAt;
    pub const sourceLocationIndex = file_metadata.sourceLocationIndex;
    pub const sourceLocationPath = file_metadata.sourceLocationPath;
    pub const sourceLocationPathCount = file_metadata.sourceLocationPathCount;
    pub const sourceLocationPathAt = file_metadata.sourceLocationPathAt;
    pub const sourceLocationPathIndex = file_metadata.sourceLocationPathIndex;
    pub const sourceLocationSpan = file_metadata.sourceLocationSpan;
    pub const sourceLocationSpanCount = file_metadata.sourceLocationSpanCount;
    pub const sourceLocationSpanAt = file_metadata.sourceLocationSpanAt;
    pub const sourceLocationSpanIndex = file_metadata.sourceLocationSpanIndex;
    pub const sourceLocationStartLine = file_metadata.sourceLocationStartLine;
    pub const sourceLocationStartColumn = file_metadata.sourceLocationStartColumn;
    pub const sourceLocationEndLine = file_metadata.sourceLocationEndLine;
    pub const sourceLocationEndColumn = file_metadata.sourceLocationEndColumn;
    pub const sourceLocationHasLeadingComments = file_metadata.sourceLocationHasLeadingComments;
    pub const sourceLocationLeadingComments = file_metadata.sourceLocationLeadingComments;
    pub const sourceLocationHasTrailingComments = file_metadata.sourceLocationHasTrailingComments;
    pub const sourceLocationTrailingComments = file_metadata.sourceLocationTrailingComments;
    pub const sourceLocationLeadingDetachedCommentCount = file_metadata.sourceLocationLeadingDetachedCommentCount;
    pub const sourceLocationLeadingDetachedCommentAt = file_metadata.sourceLocationLeadingDetachedCommentAt;
    pub const sourceLocationLeadingDetachedCommentIndex = file_metadata.sourceLocationLeadingDetachedCommentIndex;
    pub const generatedAnnotation = file_metadata.generatedAnnotation;
    pub const generatedAnnotationExists = file_metadata.generatedAnnotationExists;
    pub const generatedAnnotationCount = file_metadata.generatedAnnotationCount;
    pub const generatedAnnotationAt = file_metadata.generatedAnnotationAt;
    pub const generatedAnnotationIndex = file_metadata.generatedAnnotationIndex;
    pub const generatedAnnotationPath = file_metadata.generatedAnnotationPath;
    pub const generatedAnnotationPathCount = file_metadata.generatedAnnotationPathCount;
    pub const generatedAnnotationPathAt = file_metadata.generatedAnnotationPathAt;
    pub const generatedAnnotationPathIndex = file_metadata.generatedAnnotationPathIndex;
    pub const generatedAnnotationHasSourceFile = file_metadata.generatedAnnotationHasSourceFile;
    pub const generatedAnnotationSourceFile = file_metadata.generatedAnnotationSourceFile;
    pub const generatedAnnotationHasBegin = file_metadata.generatedAnnotationHasBegin;
    pub const generatedAnnotationBegin = file_metadata.generatedAnnotationBegin;
    pub const generatedAnnotationHasEnd = file_metadata.generatedAnnotationHasEnd;
    pub const generatedAnnotationEnd = file_metadata.generatedAnnotationEnd;
    pub const generatedAnnotationHasSemantic = file_metadata.generatedAnnotationHasSemantic;
    pub const generatedAnnotationSemantic = file_metadata.generatedAnnotationSemantic;
    pub const fileImport = file_metadata.fileImport;
    pub const importPath = file_metadata.importPath;
    pub const importKind = file_metadata.importKind;
    pub const importIsPublic = file_metadata.importIsPublic;
    pub const importIsWeak = file_metadata.importIsWeak;
    pub const importIsOption = file_metadata.importIsOption;
    pub const fileHasMissingWeakImport = file_metadata.fileHasMissingWeakImport;
    pub const fileMissingWeakImportCount = file_metadata.fileMissingWeakImportCount;
    pub const fileMissingWeakImportAt = file_metadata.fileMissingWeakImportAt;
    pub const fileMissingWeakImportIndex = file_metadata.fileMissingWeakImportIndex;
    pub const fileImportCount = file_metadata.fileImportCount;
    pub const fileImportAt = file_metadata.fileImportAt;
    pub const fileImportIndex = file_metadata.fileImportIndex;
    pub const fileDependencyCount = file_metadata.fileDependencyCount;
    pub const fileDependency = file_metadata.fileDependency;
    pub const fileDependencyIndex = file_metadata.fileDependencyIndex;
    pub const filePublicDependencyCount = file_metadata.filePublicDependencyCount;
    pub const filePublicDependency = file_metadata.filePublicDependency;
    pub const filePublicDependencyIndex = file_metadata.filePublicDependencyIndex;
    pub const fileWeakDependencyCount = file_metadata.fileWeakDependencyCount;
    pub const fileWeakDependency = file_metadata.fileWeakDependency;
    pub const fileWeakDependencyIndex = file_metadata.fileWeakDependencyIndex;
    pub const fileOptionDependencyCount = file_metadata.fileOptionDependencyCount;
    pub const fileOptionDependency = file_metadata.fileOptionDependency;
    pub const fileOptionDependencyIndex = file_metadata.fileOptionDependencyIndex;
    pub const fileMessageCount = file_metadata.fileMessageCount;
    pub const fileMessageAt = file_metadata.fileMessageAt;
    pub const fileMessage = file_metadata.fileMessage;
    pub const fileMessageIndex = file_metadata.fileMessageIndex;
    pub const fileMessageDeep = file_metadata.fileMessageDeep;
    pub const fileEnumCount = file_metadata.fileEnumCount;
    pub const fileEnumAt = file_metadata.fileEnumAt;
    pub const fileEnum = file_metadata.fileEnum;
    pub const fileEnumIndex = file_metadata.fileEnumIndex;
    pub const fileEnumValue = file_metadata.fileEnumValue;
    pub const fileEnumDeep = file_metadata.fileEnumDeep;
    pub const fileServiceCount = file_metadata.fileServiceCount;
    pub const fileServiceAt = file_metadata.fileServiceAt;
    pub const fileServiceIndex = file_metadata.fileServiceIndex;
    pub const fileExtensionCount = file_metadata.fileExtensionCount;
    pub const fileExtensionAt = file_metadata.fileExtensionAt;
    pub const fileExtension = file_metadata.fileExtension;
    pub const fileExtensionByLowercaseName = file_metadata.fileExtensionByLowercaseName;
    pub const fileExtensionByCamelcaseName = file_metadata.fileExtensionByCamelcaseName;
    pub const fileExtensionIndex = file_metadata.fileExtensionIndex;
    pub const fileCanSee = file_metadata.fileCanSee;
    pub const fileContainingSymbol = file_metadata.fileContainingSymbol;
    pub const importChain = file_metadata.importChain;
    pub const importChainByPath = file_metadata.importChainByPath;
    pub const importChainLength = file_metadata.importChainLength;
    pub const importChainPathAt = file_metadata.importChainPathAt;
    pub const importChainPathIndex = file_metadata.importChainPathIndex;
    pub const importChainPaths = file_metadata.importChainPaths;
    pub const message = descriptor_metadata.message;
    pub const messageName = descriptor_metadata.messageName;
    pub const messageIsDeprecated = descriptor_metadata.messageIsDeprecated;
    pub const messageIsPlaceholder = descriptor_metadata.messageIsPlaceholder;
    pub const messageNoStandardDescriptorAccessor = descriptor_metadata.messageNoStandardDescriptorAccessor;
    pub const messageDeprecatedLegacyJsonFieldConflicts = descriptor_metadata.messageDeprecatedLegacyJsonFieldConflicts;
    pub const messageIsMapEntry = descriptor_metadata.messageIsMapEntry;
    pub const messageIsMessageSetWireFormat = descriptor_metadata.messageIsMessageSetWireFormat;
    pub const messageOptions = descriptor_metadata.messageOptions;
    pub const messageHasExplicitFeatures = descriptor_metadata.messageHasExplicitFeatures;
    pub const messageExplicitFeatures = descriptor_metadata.messageExplicitFeatures;
    pub const messageFullName = descriptor_metadata.messageFullName;
    pub const messageWellKnownType = descriptor_metadata.messageWellKnownType;
    pub const messageIsWellKnownType = descriptor_metadata.messageIsWellKnownType;
    pub const messageIndex = descriptor_metadata.messageIndex;
    pub const messageContainingType = descriptor_metadata.messageContainingType;
    pub const fileOfMessage = descriptor_metadata.fileOfMessage;
    pub const messageContainingFile = descriptor_metadata.messageContainingFile;
    pub const messageFieldCount = descriptor_metadata.messageFieldCount;
    pub const messageFieldAt = descriptor_metadata.messageFieldAt;
    pub const fieldIndex = descriptor_metadata.fieldIndex;
    pub const messageFieldIndex = descriptor_metadata.messageFieldIndex;
    pub const messageExtensionCount = descriptor_metadata.messageExtensionCount;
    pub const messageExtensionAt = descriptor_metadata.messageExtensionAt;
    pub const messageExtension = descriptor_metadata.messageExtension;
    pub const messageExtensionByLowercaseName = descriptor_metadata.messageExtensionByLowercaseName;
    pub const messageExtensionByCamelcaseName = descriptor_metadata.messageExtensionByCamelcaseName;
    pub const messageExtensionIndex = descriptor_metadata.messageExtensionIndex;
    pub const messageOneofCount = descriptor_metadata.messageOneofCount;
    pub const messageRealOneofCount = descriptor_metadata.messageRealOneofCount;
    pub const messageOneofAt = descriptor_metadata.messageOneofAt;
    pub const messageRealOneofAt = descriptor_metadata.messageRealOneofAt;
    pub const oneofIndex = descriptor_metadata.oneofIndex;
    pub const messageOneofIndex = descriptor_metadata.messageOneofIndex;
    pub const realOneofIndex = descriptor_metadata.realOneofIndex;
    pub const messageRealOneofIndex = descriptor_metadata.messageRealOneofIndex;
    pub const messageNestedMessageCount = descriptor_metadata.messageNestedMessageCount;
    pub const messageNestedMessageAt = descriptor_metadata.messageNestedMessageAt;
    pub const messageNestedMessage = descriptor_metadata.messageNestedMessage;
    pub const messageNestedMessageIndex = descriptor_metadata.messageNestedMessageIndex;
    pub const messageNestedMessageDeep = descriptor_metadata.messageNestedMessageDeep;
    pub const messageNestedEnumCount = descriptor_metadata.messageNestedEnumCount;
    pub const messageNestedEnumAt = descriptor_metadata.messageNestedEnumAt;
    pub const messageNestedEnum = descriptor_metadata.messageNestedEnum;
    pub const messageNestedEnumIndex = descriptor_metadata.messageNestedEnumIndex;
    pub const messageNestedEnumValue = descriptor_metadata.messageNestedEnumValue;
    pub const messageNestedEnumDeep = descriptor_metadata.messageNestedEnumDeep;
    pub const enumeration = descriptor_metadata.enumeration;
    pub const enumName = descriptor_metadata.enumName;
    pub const enumIsDeprecated = descriptor_metadata.enumIsDeprecated;
    pub const enumIsPlaceholder = descriptor_metadata.enumIsPlaceholder;
    pub const enumDeprecatedLegacyJsonFieldConflicts = descriptor_metadata.enumDeprecatedLegacyJsonFieldConflicts;
    pub const enumOptions = descriptor_metadata.enumOptions;
    pub const enumHasExplicitFeatures = descriptor_metadata.enumHasExplicitFeatures;
    pub const enumExplicitFeatures = descriptor_metadata.enumExplicitFeatures;
    pub const enumFullName = descriptor_metadata.enumFullName;
    pub const enumIndex = descriptor_metadata.enumIndex;
    pub const enumContainingType = descriptor_metadata.enumContainingType;
    pub const fileOfEnum = descriptor_metadata.fileOfEnum;
    pub const enumContainingFile = descriptor_metadata.enumContainingFile;
    pub const enumValueName = descriptor_metadata.enumValueName;
    pub const enumValueNumber = descriptor_metadata.enumValueNumber;
    pub const enumValueIsDeprecated = descriptor_metadata.enumValueIsDeprecated;
    pub const enumValueIsDebugRedacted = descriptor_metadata.enumValueIsDebugRedacted;
    pub const enumValueOptions = descriptor_metadata.enumValueOptions;
    pub const enumValueHasFeatureSupport = descriptor_metadata.enumValueHasFeatureSupport;
    pub const enumValueFeatureSupport = descriptor_metadata.enumValueFeatureSupport;
    pub const featureSupportHasEditionIntroduced = descriptor_metadata.featureSupportHasEditionIntroduced;
    pub const featureSupportEditionIntroduced = descriptor_metadata.featureSupportEditionIntroduced;
    pub const featureSupportHasEditionDeprecated = descriptor_metadata.featureSupportHasEditionDeprecated;
    pub const featureSupportEditionDeprecated = descriptor_metadata.featureSupportEditionDeprecated;
    pub const featureSupportHasDeprecationWarning = descriptor_metadata.featureSupportHasDeprecationWarning;
    pub const featureSupportDeprecationWarning = descriptor_metadata.featureSupportDeprecationWarning;
    pub const featureSupportHasEditionRemoved = descriptor_metadata.featureSupportHasEditionRemoved;
    pub const featureSupportEditionRemoved = descriptor_metadata.featureSupportEditionRemoved;
    pub const featureSupportHasRemovalError = descriptor_metadata.featureSupportHasRemovalError;
    pub const featureSupportRemovalError = descriptor_metadata.featureSupportRemovalError;
    pub const enumValueHasExplicitFeatures = descriptor_metadata.enumValueHasExplicitFeatures;
    pub const enumValueExplicitFeatures = descriptor_metadata.enumValueExplicitFeatures;
    pub const enumValueFullName = descriptor_metadata.enumValueFullName;
    pub const enumValueContainingEnum = descriptor_metadata.enumValueContainingEnum;
    pub const enumValueType = descriptor_metadata.enumValueType;
    pub const enumValueDirectContainingEnum = descriptor_metadata.enumValueDirectContainingEnum;
    pub const enumValueContainingFile = descriptor_metadata.enumValueContainingFile;
    pub const enumValueFile = descriptor_metadata.enumValueFile;
    pub const enumValueDirectIndex = descriptor_metadata.enumValueDirectIndex;
    pub const enumValueDirectFullName = descriptor_metadata.enumValueDirectFullName;
    pub const enumValueCount = descriptor_metadata.enumValueCount;
    pub const enumValueAt = descriptor_metadata.enumValueAt;
    pub const enumValueIndex = descriptor_metadata.enumValueIndex;
    pub const service = descriptor_metadata.service;
    pub const methodByFullName = descriptor_metadata.methodByFullName;
    pub const serviceName = descriptor_metadata.serviceName;
    pub const serviceIsDeprecated = descriptor_metadata.serviceIsDeprecated;
    pub const serviceOptions = descriptor_metadata.serviceOptions;
    pub const serviceHasExplicitFeatures = descriptor_metadata.serviceHasExplicitFeatures;
    pub const serviceExplicitFeatures = descriptor_metadata.serviceExplicitFeatures;
    pub const fileService = descriptor_metadata.fileService;
    pub const serviceFullName = descriptor_metadata.serviceFullName;
    pub const fileOfService = descriptor_metadata.fileOfService;
    pub const serviceContainingFile = descriptor_metadata.serviceContainingFile;
    pub const serviceIndex = descriptor_metadata.serviceIndex;
    pub const methodName = descriptor_metadata.methodName;
    pub const methodIsDeprecated = descriptor_metadata.methodIsDeprecated;
    pub const methodOptions = descriptor_metadata.methodOptions;
    pub const methodIdempotencyLevel = descriptor_metadata.methodIdempotencyLevel;
    pub const methodHasExplicitFeatures = descriptor_metadata.methodHasExplicitFeatures;
    pub const methodExplicitFeatures = descriptor_metadata.methodExplicitFeatures;
    pub const methodFullName = descriptor_metadata.methodFullName;
    pub const methodDirectFullName = descriptor_metadata.methodDirectFullName;
    pub const methodContainingService = descriptor_metadata.methodContainingService;
    pub const methodService = descriptor_metadata.methodService;
    pub const methodContainingFile = descriptor_metadata.methodContainingFile;
    pub const methodFile = descriptor_metadata.methodFile;
    pub const serviceMethodCount = descriptor_metadata.serviceMethodCount;
    pub const serviceMethodAt = descriptor_metadata.serviceMethodAt;
    pub const methodIndex = descriptor_metadata.methodIndex;
    pub const serviceMethodIndex = descriptor_metadata.serviceMethodIndex;
    pub const methodDirectIndex = descriptor_metadata.methodDirectIndex;
    pub const methodByName = descriptor_metadata.methodByName;
    pub const methodInputTypeName = descriptor_metadata.methodInputTypeName;
    pub const methodOutputTypeName = descriptor_metadata.methodOutputTypeName;
    pub const methodInputType = descriptor_metadata.methodInputType;
    pub const methodOutputType = descriptor_metadata.methodOutputType;
    pub const methodDirectInputType = descriptor_metadata.methodDirectInputType;
    pub const methodDirectOutputType = descriptor_metadata.methodDirectOutputType;
    pub const methodClientStreaming = descriptor_metadata.methodClientStreaming;
    pub const methodServerStreaming = descriptor_metadata.methodServerStreaming;
    pub const newMessage = descriptor_metadata.newMessage;
    pub const newMessageForField = descriptor_metadata.newMessageForField;
    pub const newMessageForFieldName = descriptor_metadata.newMessageForFieldName;
    pub const newGroupForField = descriptor_metadata.newGroupForField;
    pub const newGroupForFieldName = descriptor_metadata.newGroupForFieldName;
    pub const fieldByName = descriptor_metadata.fieldByName;
    pub const fieldByFullName = descriptor_metadata.fieldByFullName;
    pub const fieldByLowercaseName = descriptor_metadata.fieldByLowercaseName;
    pub const fieldByCamelcaseName = descriptor_metadata.fieldByCamelcaseName;
    pub const fieldName = descriptor_metadata.fieldName;
    pub const fieldLowercaseName = descriptor_metadata.fieldLowercaseName;
    pub const fieldCamelcaseName = descriptor_metadata.fieldCamelcaseName;
    pub const fieldIsDeprecated = descriptor_metadata.fieldIsDeprecated;
    pub const fieldIsDebugRedacted = descriptor_metadata.fieldIsDebugRedacted;
    pub const fieldCType = descriptor_metadata.fieldCType;
    pub const fieldJSType = descriptor_metadata.fieldJSType;
    pub const fieldRetention = descriptor_metadata.fieldRetention;
    pub const fieldTargetCount = descriptor_metadata.fieldTargetCount;
    pub const fieldTargetAt = descriptor_metadata.fieldTargetAt;
    pub const fieldTargetIndex = descriptor_metadata.fieldTargetIndex;
    pub const fieldIsWeak = descriptor_metadata.fieldIsWeak;
    pub const fieldIsLazy = descriptor_metadata.fieldIsLazy;
    pub const fieldIsUnverifiedLazy = descriptor_metadata.fieldIsUnverifiedLazy;
    pub const fieldOptions = descriptor_metadata.fieldOptions;
    pub const fieldFullName = descriptor_metadata.fieldFullName;
    pub const fieldDirectFullName = descriptor_metadata.fieldDirectFullName;
    pub const extensionFullName = descriptor_metadata.extensionFullName;
    pub const fieldNumber = descriptor_metadata.fieldNumber;
    pub const fieldCardinality = descriptor_metadata.fieldCardinality;
    pub const fieldKind = descriptor_metadata.fieldKind;
    pub const fieldCppType = descriptor_metadata.fieldCppType;
    pub const fieldDeclaredTypeName = descriptor_metadata.fieldDeclaredTypeName;
    pub const fieldCppTypeName = descriptor_metadata.fieldCppTypeName;
    pub const fieldWireType = descriptor_metadata.fieldWireType;
    pub const fieldEncodedWireType = descriptor_metadata.fieldEncodedWireType;
    pub const fieldIsScalar = descriptor_metadata.fieldIsScalar;
    pub const fieldScalarType = descriptor_metadata.fieldScalarType;
    pub const fieldScalarTypeName = descriptor_metadata.fieldScalarTypeName;
    pub const fieldIsMessage = descriptor_metadata.fieldIsMessage;
    pub const fieldIsEnum = descriptor_metadata.fieldIsEnum;
    pub const fieldIsGroup = descriptor_metadata.fieldIsGroup;
    pub const fieldTypeName = descriptor_metadata.fieldTypeName;
    pub const fieldMessageType = descriptor_metadata.fieldMessageType;
    pub const fieldGroupType = descriptor_metadata.fieldGroupType;
    pub const fieldDirectMessageType = descriptor_metadata.fieldDirectMessageType;
    pub const fieldDirectGroupType = descriptor_metadata.fieldDirectGroupType;
    pub const fieldEnumType = descriptor_metadata.fieldEnumType;
    pub const fieldDirectEnumType = descriptor_metadata.fieldDirectEnumType;
    pub const fieldHasOneof = descriptor_metadata.fieldHasOneof;
    pub const fieldOneofName = descriptor_metadata.fieldOneofName;
    pub const fieldContainingOneof = descriptor_metadata.fieldContainingOneof;
    pub const fieldRealContainingOneof = descriptor_metadata.fieldRealContainingOneof;
    pub const fieldIndexInOneof = descriptor_metadata.fieldIndexInOneof;
    pub const fieldIsExtension = descriptor_metadata.fieldIsExtension;
    pub const fieldExtendeeName = descriptor_metadata.fieldExtendeeName;
    pub const fieldExtendeeType = descriptor_metadata.fieldExtendeeType;
    pub const fieldContainingType = descriptor_metadata.fieldContainingType;
    pub const fieldDirectContainingType = descriptor_metadata.fieldDirectContainingType;
    pub const fieldContainingFile = descriptor_metadata.fieldContainingFile;
    pub const fieldDirectContainingFile = descriptor_metadata.fieldDirectContainingFile;
    pub const fieldExtensionScope = descriptor_metadata.fieldExtensionScope;
    pub const fieldHasExtensionScope = descriptor_metadata.fieldHasExtensionScope;
    pub const fieldByJsonName = descriptor_metadata.fieldByJsonName;
    pub const fieldJsonName = descriptor_metadata.fieldJsonName;
    pub const fieldHasExplicitJsonName = descriptor_metadata.fieldHasExplicitJsonName;
    pub const fieldExplicitJsonName = descriptor_metadata.fieldExplicitJsonName;
    pub const fieldHasPresence = descriptor_metadata.fieldHasPresence;
    pub const fieldPresence = descriptor_metadata.fieldPresence;
    pub const fieldIsRequired = descriptor_metadata.fieldIsRequired;
    pub const fieldIsOptional = descriptor_metadata.fieldIsOptional;
    pub const fieldHasOptionalKeyword = descriptor_metadata.fieldHasOptionalKeyword;
    pub const fieldIsRepeated = descriptor_metadata.fieldIsRepeated;
    pub const fieldIsSingular = descriptor_metadata.fieldIsSingular;
    pub const fieldIsProto3Optional = descriptor_metadata.fieldIsProto3Optional;
    pub const fieldHasDefaultValue = descriptor_metadata.fieldHasDefaultValue;
    pub const fieldExplicitDefaultValue = descriptor_metadata.fieldExplicitDefaultValue;
    pub const fieldEditionDefaultCount = descriptor_metadata.fieldEditionDefaultCount;
    pub const fieldEditionDefaultAt = descriptor_metadata.fieldEditionDefaultAt;
    pub const fieldEditionDefaultIndex = descriptor_metadata.fieldEditionDefaultIndex;
    pub const fieldEditionDefaultEdition = descriptor_metadata.fieldEditionDefaultEdition;
    pub const fieldEditionDefaultValue = descriptor_metadata.fieldEditionDefaultValue;
    pub const fieldDefaultValue = descriptor_metadata.fieldDefaultValue;
    pub const fieldDefaultInt32 = descriptor_metadata.fieldDefaultInt32;
    pub const fieldDefaultInt64 = descriptor_metadata.fieldDefaultInt64;
    pub const fieldDefaultUInt32 = descriptor_metadata.fieldDefaultUInt32;
    pub const fieldDefaultUInt64 = descriptor_metadata.fieldDefaultUInt64;
    pub const fieldDefaultFloat = descriptor_metadata.fieldDefaultFloat;
    pub const fieldDefaultDouble = descriptor_metadata.fieldDefaultDouble;
    pub const fieldDefaultBool = descriptor_metadata.fieldDefaultBool;
    pub const fieldDefaultString = descriptor_metadata.fieldDefaultString;
    pub const fieldDefaultBytes = descriptor_metadata.fieldDefaultBytes;
    pub const defaultValueTag = descriptor_metadata.defaultValueTag;
    pub const defaultValueInt32 = descriptor_metadata.defaultValueInt32;
    pub const defaultValueInt64 = descriptor_metadata.defaultValueInt64;
    pub const defaultValueUInt32 = descriptor_metadata.defaultValueUInt32;
    pub const defaultValueUInt64 = descriptor_metadata.defaultValueUInt64;
    pub const defaultValueFloat = descriptor_metadata.defaultValueFloat;
    pub const defaultValueDouble = descriptor_metadata.defaultValueDouble;
    pub const defaultValueBool = descriptor_metadata.defaultValueBool;
    pub const defaultValueString = descriptor_metadata.defaultValueString;
    pub const defaultValueBytes = descriptor_metadata.defaultValueBytes;
    pub const defaultValueEnumNumber = descriptor_metadata.defaultValueEnumNumber;
    pub const fieldDefaultEnumValue = descriptor_metadata.fieldDefaultEnumValue;
    pub const fieldDefaultEnumName = descriptor_metadata.fieldDefaultEnumName;
    pub const fieldHasFeatureSupport = descriptor_metadata.fieldHasFeatureSupport;
    pub const fieldFeatureSupport = descriptor_metadata.fieldFeatureSupport;
    pub const fieldHasExplicitFeatures = descriptor_metadata.fieldHasExplicitFeatures;
    pub const fieldExplicitFeatures = descriptor_metadata.fieldExplicitFeatures;
    pub const fieldIsMap = descriptor_metadata.fieldIsMap;
    pub const fieldMapKeyType = descriptor_metadata.fieldMapKeyType;
    pub const fieldMapValueKind = descriptor_metadata.fieldMapValueKind;
    pub const fieldIsRepeatedLike = descriptor_metadata.fieldIsRepeatedLike;
    pub const fieldIsPackable = descriptor_metadata.fieldIsPackable;
    pub const fieldHasPackedOverride = descriptor_metadata.fieldHasPackedOverride;
    pub const fieldPackedOverride = descriptor_metadata.fieldPackedOverride;
    pub const fieldIsPacked = descriptor_metadata.fieldIsPacked;
    pub const fieldUtf8Validation = descriptor_metadata.fieldUtf8Validation;
    pub const fieldMessageEncoding = descriptor_metadata.fieldMessageEncoding;
    pub const optionCount = descriptor_metadata.optionCount;
    pub const optionAt = descriptor_metadata.optionAt;
    pub const optionIndex = descriptor_metadata.optionIndex;
    pub const optionName = descriptor_metadata.optionName;
    pub const optionLeafName = descriptor_metadata.optionLeafName;
    pub const optionRawValue = descriptor_metadata.optionRawValue;
    pub const optionValueTag = descriptor_metadata.optionValueTag;
    pub const optionValueBool = descriptor_metadata.optionValueBool;
    pub const optionValueIdentifier = descriptor_metadata.optionValueIdentifier;
    pub const optionValueString = descriptor_metadata.optionValueString;
    pub const optionValueInteger = descriptor_metadata.optionValueInteger;
    pub const optionValueUnsignedInteger = descriptor_metadata.optionValueUnsignedInteger;
    pub const optionValueFloat = descriptor_metadata.optionValueFloat;
    pub const optionValueAggregate = descriptor_metadata.optionValueAggregate;
    pub const optionValue = descriptor_metadata.optionValue;
    pub const optionBool = descriptor_metadata.optionBool;
    pub const optionIdentifier = descriptor_metadata.optionIdentifier;
    pub const optionString = descriptor_metadata.optionString;
    pub const optionInteger = descriptor_metadata.optionInteger;
    pub const optionUnsignedInteger = descriptor_metadata.optionUnsignedInteger;
    pub const optionFloat = descriptor_metadata.optionFloat;
    pub const optionAggregate = descriptor_metadata.optionAggregate;
    pub const fieldByNumber = descriptor_metadata.fieldByNumber;
    pub const extension = descriptor_metadata.extension;
    pub const extensionForMessage = descriptor_metadata.extensionForMessage;
    pub const fileContainingExtension = descriptor_metadata.fileContainingExtension;
    pub const fileContainingExtensionByName = descriptor_metadata.fileContainingExtensionByName;
    pub const extensionsForMessage = descriptor_metadata.extensionsForMessage;
    pub const extensionCountForMessage = descriptor_metadata.extensionCountForMessage;
    pub const extensionAtForMessage = descriptor_metadata.extensionAtForMessage;
    pub const extensionIndexForMessage = descriptor_metadata.extensionIndexForMessage;
    pub const extensionByName = descriptor_metadata.extensionByName;
    pub const extensionByNameForMessage = descriptor_metadata.extensionByNameForMessage;
    pub const extensionByPrintableNameForMessage = descriptor_metadata.extensionByPrintableNameForMessage;
    pub const fileOfExtension = descriptor_metadata.fileOfExtension;
    pub const extensionContainingFile = descriptor_metadata.extensionContainingFile;
    pub const oneofByName = descriptor_metadata.oneofByName;
    pub const oneofByFullName = descriptor_metadata.oneofByFullName;
    pub const oneofName = descriptor_metadata.oneofName;
    pub const oneofOptions = descriptor_metadata.oneofOptions;
    pub const oneofHasExplicitFeatures = descriptor_metadata.oneofHasExplicitFeatures;
    pub const oneofExplicitFeatures = descriptor_metadata.oneofExplicitFeatures;
    pub const oneofIsSynthetic = descriptor_metadata.oneofIsSynthetic;
    pub const oneofIsReal = descriptor_metadata.oneofIsReal;
    pub const oneofFullName = descriptor_metadata.oneofFullName;
    pub const oneofDirectFullName = descriptor_metadata.oneofDirectFullName;
    pub const oneofContainingType = descriptor_metadata.oneofContainingType;
    pub const oneofDirectContainingType = descriptor_metadata.oneofDirectContainingType;
    pub const oneofContainingFile = descriptor_metadata.oneofContainingFile;
    pub const oneofDirectContainingFile = descriptor_metadata.oneofDirectContainingFile;
    pub const oneofDirectIndex = descriptor_metadata.oneofDirectIndex;
    pub const oneofFields = descriptor_metadata.oneofFields;
    pub const oneofDescriptorFields = descriptor_metadata.oneofDescriptorFields;
    pub const oneofFieldCount = descriptor_metadata.oneofFieldCount;
    pub const oneofDescriptorFieldCount = descriptor_metadata.oneofDescriptorFieldCount;
    pub const oneofFieldAt = descriptor_metadata.oneofFieldAt;
    pub const oneofDescriptorFieldAt = descriptor_metadata.oneofDescriptorFieldAt;
    pub const oneofFieldIndex = descriptor_metadata.oneofFieldIndex;
    pub const oneofDescriptorFieldIndex = descriptor_metadata.oneofDescriptorFieldIndex;
    pub const enumValueByName = descriptor_metadata.enumValueByName;
    pub const enumValueByFullName = descriptor_metadata.enumValueByFullName;
    pub const enumValueByNumber = descriptor_metadata.enumValueByNumber;
    pub const enumValuesByNumber = descriptor_metadata.enumValuesByNumber;
    pub const enumValueCountByNumber = descriptor_metadata.enumValueCountByNumber;
    pub const enumValueAtByNumber = descriptor_metadata.enumValueAtByNumber;
    pub const enumValueIndexByNumber = descriptor_metadata.enumValueIndexByNumber;
    pub const enumAllowAlias = descriptor_metadata.enumAllowAlias;
    pub const enumType = descriptor_metadata.enumType;
    pub const enumReservedName = descriptor_metadata.enumReservedName;
    pub const enumReservedNameCount = descriptor_metadata.enumReservedNameCount;
    pub const enumReservedNameAt = descriptor_metadata.enumReservedNameAt;
    pub const enumReservedNameIndex = descriptor_metadata.enumReservedNameIndex;
    pub const enumReservedNumber = descriptor_metadata.enumReservedNumber;
    pub const enumReservedRange = descriptor_metadata.enumReservedRange;
    pub const enumReservedRangeCount = descriptor_metadata.enumReservedRangeCount;
    pub const enumReservedRangeAt = descriptor_metadata.enumReservedRangeAt;
    pub const enumReservedRangeIndex = descriptor_metadata.enumReservedRangeIndex;
    pub const reservedRangeStart = descriptor_metadata.reservedRangeStart;
    pub const reservedRangeHasExplicitEnd = descriptor_metadata.reservedRangeHasExplicitEnd;
    pub const reservedRangeExplicitEnd = descriptor_metadata.reservedRangeExplicitEnd;
    pub const reservedRangeEnd = descriptor_metadata.reservedRangeEnd;
    pub const messageReservedRangeEnd = descriptor_metadata.messageReservedRangeEnd;
    pub const reservedRangeContains = descriptor_metadata.reservedRangeContains;
    pub const messageReservedRangeContains = descriptor_metadata.messageReservedRangeContains;

    pub fn enumForField(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.EnumDescriptor {
        return try self.enumForKind(message_descriptor, field, field.kind);
    }

    fn enumForKind(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor, kind: schema.FieldKind) Error!*const schema.EnumDescriptor {
        return helpers.enumForKind(self, message_descriptor, field, kind);
    }

    pub fn has(_: Reflection, message_value: *const dynamic.DynamicMessage, field: *const schema.FieldDescriptor) bool {
        return message_value.has(field);
    }

    pub fn messageReservedName(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) bool {
        return descriptor.isReservedName(name);
    }

    pub fn messageReservedNameCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
        return descriptor.reserved_names.items.len;
    }

    pub fn messageReservedNameAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error![]const u8 {
        if (index >= descriptor.reserved_names.items.len) return error.UnknownField;
        return descriptor.reserved_names.items[index];
    }

    pub fn messageReservedNameIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, name: []const u8) Error!usize {
        for (descriptor.reserved_names.items, 0..) |reserved_name, index| {
            if (std.mem.eql(u8, reserved_name, name)) return index;
        }
        return error.UnknownField;
    }

    pub fn messageReservedNumber(_: Reflection, descriptor: *const schema.MessageDescriptor, number: i64) bool {
        return descriptor.isReservedNumber(number);
    }

    pub fn messageReservedRange(_: Reflection, descriptor: *const schema.MessageDescriptor, number: i64) ?*const schema.ReservedRange {
        return descriptor.reservedRangeForNumber(number);
    }

    pub fn messageReservedRangeCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
        return descriptor.reserved_ranges.items.len;
    }

    pub fn messageReservedRangeAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!schema.ReservedRange {
        if (index >= descriptor.reserved_ranges.items.len) return error.UnknownField;
        return descriptor.reserved_ranges.items[index];
    }

    pub fn messageReservedRangeIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, range: schema.ReservedRange) Error!usize {
        for (descriptor.reserved_ranges.items, 0..) |candidate, index| {
            if (candidate.start == range.start and candidate.end == range.end) return index;
        }
        return error.UnknownField;
    }

    pub fn messageExtensionRange(_: Reflection, descriptor: *const schema.MessageDescriptor, number: i64) ?*const schema.ExtensionRange {
        return descriptor.extensionRangeForNumber(number);
    }

    pub fn messageExtensionRangeCount(_: Reflection, descriptor: *const schema.MessageDescriptor) usize {
        return descriptor.extension_ranges.items.len;
    }

    pub fn messageExtensionRangeAt(_: Reflection, descriptor: *const schema.MessageDescriptor, index: usize) Error!*const schema.ExtensionRange {
        if (index >= descriptor.extension_ranges.items.len) return error.UnknownField;
        return &descriptor.extension_ranges.items[index];
    }

    pub fn messageExtensionRangeIndex(_: Reflection, descriptor: *const schema.MessageDescriptor, range: *const schema.ExtensionRange) Error!usize {
        for (descriptor.extension_ranges.items, 0..) |*candidate, index| {
            if (candidate == range) return index;
        }
        return error.UnknownField;
    }

    pub fn extensionRangeContainingType(_: Reflection, descriptor: *const schema.MessageDescriptor, range: *const schema.ExtensionRange) Error!*const schema.MessageDescriptor {
        if (!messageDirectlyContainsExtensionRange(descriptor, range)) return error.UnknownField;
        return descriptor;
    }

    pub fn messageExtensionRangeMaxExclusive(_: Reflection, descriptor: *const schema.MessageDescriptor) i64 {
        return descriptor.extensionRangeMaxExclusive();
    }

    pub fn extensionRangeStart(_: Reflection, range: *const schema.ExtensionRange) i64 {
        return range.start;
    }

    pub fn extensionRangeHasExplicitEnd(_: Reflection, range: *const schema.ExtensionRange) bool {
        return range.end != null;
    }

    pub fn extensionRangeExplicitEnd(_: Reflection, range: *const schema.ExtensionRange) Error!i64 {
        return range.end orelse error.MissingField;
    }

    pub fn extensionRangeEnd(_: Reflection, descriptor: *const schema.MessageDescriptor, range: *const schema.ExtensionRange) Error!i64 {
        if (!messageDirectlyContainsExtensionRange(descriptor, range)) return error.UnknownField;
        return range.effectiveEnd(descriptor);
    }

    pub fn extensionRangeContains(self: Reflection, descriptor: *const schema.MessageDescriptor, range: *const schema.ExtensionRange, number: i64) Error!bool {
        const end = try self.extensionRangeEnd(descriptor, range);
        return number >= range.start and number < end;
    }

    pub fn extensionRangeHasVerification(_: Reflection, range: *const schema.ExtensionRange) bool {
        return range.verification != null;
    }

    pub fn extensionRangeOptions(_: Reflection, range: *const schema.ExtensionRange) []const schema.FieldOption {
        return range.options.items;
    }

    pub fn extensionRangeVerification(_: Reflection, range: *const schema.ExtensionRange) Error!schema.ExtensionRangeVerification {
        return range.verification orelse error.MissingField;
    }

    pub fn extensionRangeHasExplicitFeatures(_: Reflection, range: *const schema.ExtensionRange) bool {
        return range.features != null;
    }

    pub fn extensionRangeExplicitFeatures(_: Reflection, range: *const schema.ExtensionRange) Error!schema.FeatureSet {
        return range.features orelse error.MissingField;
    }

    pub fn extensionDeclaration(_: Reflection, range: *const schema.ExtensionRange, number: i32) ?schema.ExtensionDeclaration {
        return range.declarationForNumber(number);
    }

    pub fn extensionDeclarationCount(_: Reflection, range: *const schema.ExtensionRange) usize {
        return range.declarations.items.len;
    }

    pub fn extensionDeclarationAt(_: Reflection, range: *const schema.ExtensionRange, index: usize) Error!schema.ExtensionDeclaration {
        if (index >= range.declarations.items.len) return error.UnknownField;
        return range.declarations.items[index];
    }

    pub fn extensionDeclarationIndex(_: Reflection, range: *const schema.ExtensionRange, declaration: schema.ExtensionDeclaration) Error!usize {
        for (range.declarations.items, 0..) |candidate, index| {
            if (candidate.number == declaration.number) return index;
        }
        return error.UnknownField;
    }

    pub fn extensionDeclarationNumber(_: Reflection, declaration: schema.ExtensionDeclaration) i32 {
        return declaration.number;
    }

    pub fn extensionDeclarationFullName(_: Reflection, declaration: schema.ExtensionDeclaration) []const u8 {
        return declaration.full_name;
    }

    pub fn extensionDeclarationTypeName(_: Reflection, declaration: schema.ExtensionDeclaration) []const u8 {
        return declaration.type_name;
    }

    pub fn extensionDeclarationIsReserved(_: Reflection, declaration: schema.ExtensionDeclaration) bool {
        return declaration.reserved;
    }

    pub fn extensionDeclarationIsRepeated(_: Reflection, declaration: schema.ExtensionDeclaration) bool {
        return declaration.repeated;
    }

    pub fn messageIsExtensionNumber(_: Reflection, descriptor: *const schema.MessageDescriptor, number: i64) bool {
        return descriptor.isExtensionNumber(number);
    }

    pub fn hasField(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!bool {
        return self.has(message_value, try self.fieldByName(message_value.descriptor, name));
    }

    pub fn get(_: Reflection, message_value: *const dynamic.DynamicMessage, field: *const schema.FieldDescriptor) ?*const dynamic.FieldValue {
        return message_value.getByNumber(field.number);
    }

    pub fn fieldValueDescriptor(_: Reflection, field_value: *const dynamic.FieldValue) *const schema.FieldDescriptor {
        return field_value.descriptor;
    }

    pub fn fieldValueCount(_: Reflection, field_value: *const dynamic.FieldValue) usize {
        return field_value.values.items.len;
    }

    pub fn fieldValueAt(_: Reflection, field_value: *const dynamic.FieldValue, index: usize) Error!dynamic.Value {
        if (index >= field_value.values.items.len) return error.MissingField;
        return field_value.values.items[index];
    }

    pub fn fieldValueIndex(_: Reflection, field_value: *const dynamic.FieldValue, value: dynamic.Value) Error!usize {
        for (field_value.values.items, 0..) |candidate, index| {
            if (dynamic.valueEqual(candidate, value)) return index;
        }
        return error.MissingField;
    }

    pub fn valueTag(_: Reflection, value: dynamic.Value) ValueTag {
        return std.meta.activeTag(value);
    }

    pub fn valueDouble(_: Reflection, value: dynamic.Value) Error!f64 {
        return switch (value) {
            .double => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueFloat(_: Reflection, value: dynamic.Value) Error!f32 {
        return switch (value) {
            .float => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueInt32(_: Reflection, value: dynamic.Value) Error!i32 {
        return switch (value) {
            .int32 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueInt64(_: Reflection, value: dynamic.Value) Error!i64 {
        return switch (value) {
            .int64 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueUInt32(_: Reflection, value: dynamic.Value) Error!u32 {
        return switch (value) {
            .uint32 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueUInt64(_: Reflection, value: dynamic.Value) Error!u64 {
        return switch (value) {
            .uint64 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueSInt32(_: Reflection, value: dynamic.Value) Error!i32 {
        return switch (value) {
            .sint32 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueSInt64(_: Reflection, value: dynamic.Value) Error!i64 {
        return switch (value) {
            .sint64 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueFixed32(_: Reflection, value: dynamic.Value) Error!u32 {
        return switch (value) {
            .fixed32 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueFixed64(_: Reflection, value: dynamic.Value) Error!u64 {
        return switch (value) {
            .fixed64 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueSFixed32(_: Reflection, value: dynamic.Value) Error!i32 {
        return switch (value) {
            .sfixed32 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueSFixed64(_: Reflection, value: dynamic.Value) Error!i64 {
        return switch (value) {
            .sfixed64 => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueBool(_: Reflection, value: dynamic.Value) Error!bool {
        return switch (value) {
            .boolean => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueString(_: Reflection, value: dynamic.Value) Error![]const u8 {
        return switch (value) {
            .string => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueBytes(_: Reflection, value: dynamic.Value) Error![]const u8 {
        return switch (value) {
            .bytes => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueEnumNumber(_: Reflection, value: dynamic.Value) Error!i32 {
        return switch (value) {
            .enumeration => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueMessage(_: Reflection, value: dynamic.Value) Error!*dynamic.DynamicMessage {
        return switch (value) {
            .message => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueGroup(_: Reflection, value: dynamic.Value) Error!*dynamic.DynamicMessage {
        return switch (value) {
            .group => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn valueMapEntry(_: Reflection, value: dynamic.Value) Error!*dynamic.MapEntry {
        return switch (value) {
            .map_entry => |v| v,
            else => error.TypeMismatch,
        };
    }

    pub fn getField(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!?*const dynamic.FieldValue {
        return self.get(message_value, try self.fieldByName(message_value.descriptor, name));
    }

    pub fn listFields(self: Reflection, message_value: *const dynamic.DynamicMessage) Error![]*const schema.FieldDescriptor {
        return try message_value.listFieldsAlloc(self.allocator);
    }

    pub fn listFieldCount(_: Reflection, message_value: *const dynamic.DynamicMessage) usize {
        return message_value.listFieldCount();
    }

    pub fn listFieldAt(_: Reflection, message_value: *const dynamic.DynamicMessage, index: usize) Error!*const schema.FieldDescriptor {
        return message_value.listFieldAt(index) orelse error.UnknownField;
    }

    pub fn listFieldIndex(_: Reflection, message_value: *const dynamic.DynamicMessage, field: *const schema.FieldDescriptor) Error!usize {
        return message_value.listFieldIndex(field) orelse error.UnknownField;
    }

    pub fn unknownCount(_: Reflection, message_value: *const dynamic.DynamicMessage) usize {
        return message_value.unknownCount();
    }

    pub fn unknownFields(_: Reflection, message_value: *const dynamic.DynamicMessage) []const dynamic.UnknownField {
        return message_value.unknownFields();
    }

    pub fn unknownAt(_: Reflection, message_value: *const dynamic.DynamicMessage, index: usize) Error!dynamic.UnknownField {
        const fields = message_value.unknownFields();
        if (index >= fields.len) return error.UnknownField;
        return fields[index];
    }

    pub fn unknownIndex(_: Reflection, message_value: *const dynamic.DynamicMessage, unknown: dynamic.UnknownField) Error!usize {
        for (message_value.unknownFields(), 0..) |candidate, index| {
            if (candidate.number == unknown.number and
                candidate.wire_type == unknown.wire_type and
                std.mem.eql(u8, candidate.data, unknown.data))
            {
                return index;
            }
        }
        return error.UnknownField;
    }

    pub fn unknownFieldNumber(_: Reflection, unknown: dynamic.UnknownField) wire.FieldNumber {
        return unknown.number;
    }

    pub fn unknownFieldWireType(_: Reflection, unknown: dynamic.UnknownField) wire.WireType {
        return unknown.wire_type;
    }

    pub fn unknownFieldData(_: Reflection, unknown: dynamic.UnknownField) []const u8 {
        return unknown.data;
    }

    pub fn unknownFieldVarint(self: Reflection, unknown: dynamic.UnknownField) Error!u64 {
        var reader = try self.unknownPayloadReader(unknown, .varint);
        const value = try reader.readUInt64();
        if (!reader.eof()) return error.InvalidWireType;
        return value;
    }

    pub fn unknownFieldFixed32(self: Reflection, unknown: dynamic.UnknownField) Error!u32 {
        var reader = try self.unknownPayloadReader(unknown, .fixed32);
        const value = try reader.readFixed32();
        if (!reader.eof()) return error.InvalidWireType;
        return value;
    }

    pub fn unknownFieldFixed64(self: Reflection, unknown: dynamic.UnknownField) Error!u64 {
        var reader = try self.unknownPayloadReader(unknown, .fixed64);
        const value = try reader.readFixed64();
        if (!reader.eof()) return error.InvalidWireType;
        return value;
    }

    pub fn unknownFieldLengthDelimited(self: Reflection, unknown: dynamic.UnknownField) Error![]const u8 {
        var reader = try self.unknownPayloadReader(unknown, .length_delimited);
        const payload = try reader.readBytes();
        if (!reader.eof()) return error.InvalidWireType;
        return payload;
    }

    pub fn unknownFieldGroupPayload(self: Reflection, unknown: dynamic.UnknownField) Error![]const u8 {
        var reader = try self.unknownPayloadReader(unknown, .start_group);
        const payload = try reader.readGroupBytes(unknown.number);
        if (!reader.eof()) return error.InvalidWireType;
        return payload;
    }

    fn unknownPayloadReader(_: Reflection, unknown: dynamic.UnknownField, expected_wire_type: wire.WireType) Error!wire.Reader {
        if (unknown.wire_type != expected_wire_type) return error.InvalidWireType;
        var reader = wire.Reader.init(unknown.data);
        const tag = (try reader.nextTag()) orelse return error.InvalidWireType;
        if (tag.number != unknown.number or tag.wire_type != unknown.wire_type) return error.InvalidWireType;
        return reader;
    }

    pub fn unknownFieldCountByNumber(_: Reflection, message_value: *const dynamic.DynamicMessage, number: wire.FieldNumber) usize {
        return message_value.unknownFieldCountByNumber(number);
    }

    pub fn hasUnknownFieldNumber(_: Reflection, message_value: *const dynamic.DynamicMessage, number: wire.FieldNumber) bool {
        return message_value.hasUnknownFieldNumber(number);
    }

    pub fn unknownFieldNumbers(self: Reflection, message_value: *const dynamic.DynamicMessage) Error![]wire.FieldNumber {
        return try message_value.unknownFieldNumbersAlloc(self.allocator);
    }

    pub fn unknownFieldNumberAt(_: Reflection, message_value: *const dynamic.DynamicMessage, index: usize) Error!wire.FieldNumber {
        const fields = message_value.unknownFields();
        if (index >= fields.len) return error.UnknownField;
        return fields[index].number;
    }

    pub fn unknownFieldNumberIndex(_: Reflection, message_value: *const dynamic.DynamicMessage, number: wire.FieldNumber) Error!usize {
        for (message_value.unknownFields(), 0..) |field, index| {
            if (field.number == number) return index;
        }
        return error.UnknownField;
    }

    pub fn unknownFieldNumberRuns(self: Reflection, message_value: *const dynamic.DynamicMessage) Error![]wire.RawFieldNumberRun {
        return try message_value.unknownFieldNumberRunsAlloc(self.allocator);
    }

    pub fn unknownFieldNumberRunAt(self: Reflection, message_value: *const dynamic.DynamicMessage, index: usize) Error!wire.RawFieldNumberRun {
        const runs = try self.unknownFieldNumberRuns(message_value);
        defer self.allocator.free(runs);
        if (index >= runs.len) return error.UnknownField;
        return runs[index];
    }

    pub fn unknownFieldNumberRunIndex(self: Reflection, message_value: *const dynamic.DynamicMessage, number: wire.FieldNumber) Error!usize {
        const runs = try self.unknownFieldNumberRuns(message_value);
        defer self.allocator.free(runs);
        for (runs, 0..) |run, index| {
            if (run.number == number) return index;
        }
        return error.UnknownField;
    }

    pub fn unknownFieldNumberRunNumber(_: Reflection, run: wire.RawFieldNumberRun) wire.FieldNumber {
        return run.number;
    }

    pub fn unknownFieldNumberRunCount(_: Reflection, run: wire.RawFieldNumberRun) usize {
        return run.count;
    }

    pub fn unknownByNumber(_: Reflection, message_value: *const dynamic.DynamicMessage, number: wire.FieldNumber) []const dynamic.UnknownField {
        return message_value.unknownByNumber(number);
    }

    pub fn unknownByNumberAt(_: Reflection, message_value: *const dynamic.DynamicMessage, number: wire.FieldNumber, index: usize) Error!dynamic.UnknownField {
        const fields = message_value.unknownByNumber(number);
        if (index >= fields.len) return error.UnknownField;
        return fields[index];
    }

    pub fn unknownByNumberIndex(_: Reflection, message_value: *const dynamic.DynamicMessage, number: wire.FieldNumber, unknown: dynamic.UnknownField) Error!usize {
        for (message_value.unknownByNumber(number), 0..) |candidate, index| {
            if (candidate.number == unknown.number and
                candidate.wire_type == unknown.wire_type and
                std.mem.eql(u8, candidate.data, unknown.data))
            {
                return index;
            }
        }
        return error.UnknownField;
    }

    pub fn unknownByNumberAlloc(self: Reflection, message_value: *const dynamic.DynamicMessage, number: wire.FieldNumber) Error![]dynamic.UnknownField {
        return try message_value.unknownByNumberAlloc(self.allocator, number);
    }

    pub fn isInitialized(_: Reflection, message_value: *const dynamic.DynamicMessage) bool {
        message_value.validateRequired() catch return false;
        return true;
    }

    pub fn validateInitialized(_: Reflection, message_value: *const dynamic.DynamicMessage) Error!void {
        return try message_value.validateRequired();
    }

    pub fn missingRequiredFieldPath(self: Reflection, message_value: *const dynamic.DynamicMessage) Error!?[]u8 {
        return try message_value.missingRequiredFieldPath(self.allocator);
    }

    pub fn getOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, field: *const schema.FieldDescriptor) Error!dynamic.DefaultValue {
        const owner_file = try self.fileOfMessage(message_value.descriptor);
        return message_value.getOrDefaultWithRegistry(owner_file, self.registry, field);
    }

    pub fn getFieldOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!dynamic.DefaultValue {
        return try self.getOrDefault(message_value, try self.fieldByName(message_value.descriptor, name));
    }

    pub fn repeatedLen(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!usize {
        const field = try self.fieldByName(message_value.descriptor, name);
        return if (message_value.getByNumber(field.number)) |value| value.values.items.len else 0;
    }

    pub fn repeatedValue(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!dynamic.Value {
        const field = try self.fieldByName(message_value.descriptor, name);
        const value = message_value.getByNumber(field.number) orelse return error.MissingField;
        if (index >= value.values.items.len) return error.MissingField;
        return value.values.items[index];
    }

    pub fn repeatedValueIndex(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, value_to_find: dynamic.Value) Error!usize {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.cardinality != .repeated or field.kind == .map) return error.TypeMismatch;
        try self.validateValueForField(message_value.descriptor, field, value_to_find);
        const value = message_value.getByNumber(field.number) orelse return error.MissingField;
        for (value.values.items, 0..) |candidate, index| {
            if (dynamic.valueEqual(candidate, value_to_find)) return index;
        }
        return error.MissingField;
    }

    pub fn repeatedMessage(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!*dynamic.DynamicMessage {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.cardinality != .repeated or field.kind != .message) return error.TypeMismatch;
        return switch (try self.repeatedValue(message_value, name, index)) {
            .message => |value| value,
            else => error.TypeMismatch,
        };
    }

    pub fn mutableRepeatedMessage(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize) Error!*dynamic.DynamicMessage {
        return try self.repeatedMessage(message_value, name, index);
    }

    pub fn repeatedGroup(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!*dynamic.DynamicMessage {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.cardinality != .repeated or field.kind != .group) return error.TypeMismatch;
        return switch (try self.repeatedValue(message_value, name, index)) {
            .group => |value| value,
            else => error.TypeMismatch,
        };
    }

    pub fn mutableRepeatedGroup(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize) Error!*dynamic.DynamicMessage {
        return try self.repeatedGroup(message_value, name, index);
    }

    pub fn repeatedInt32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!i32 {
        return try self.getRepeatedScalar(i32, message_value, name, index, .int32);
    }

    pub fn repeatedInt64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!i64 {
        return try self.getRepeatedScalar(i64, message_value, name, index, .int64);
    }

    pub fn repeatedUInt32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!u32 {
        return try self.getRepeatedScalar(u32, message_value, name, index, .uint32);
    }

    pub fn repeatedUInt64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!u64 {
        return try self.getRepeatedScalar(u64, message_value, name, index, .uint64);
    }

    pub fn repeatedSInt32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!i32 {
        return try self.getRepeatedScalar(i32, message_value, name, index, .sint32);
    }

    pub fn repeatedSInt64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!i64 {
        return try self.getRepeatedScalar(i64, message_value, name, index, .sint64);
    }

    pub fn repeatedFixed32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!u32 {
        return try self.getRepeatedScalar(u32, message_value, name, index, .fixed32);
    }

    pub fn repeatedFixed64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!u64 {
        return try self.getRepeatedScalar(u64, message_value, name, index, .fixed64);
    }

    pub fn repeatedSFixed32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!i32 {
        return try self.getRepeatedScalar(i32, message_value, name, index, .sfixed32);
    }

    pub fn repeatedSFixed64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!i64 {
        return try self.getRepeatedScalar(i64, message_value, name, index, .sfixed64);
    }

    pub fn repeatedFloat(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!f32 {
        return try self.getRepeatedScalar(f32, message_value, name, index, .float);
    }

    pub fn repeatedDouble(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!f64 {
        return try self.getRepeatedScalar(f64, message_value, name, index, .double);
    }

    pub fn repeatedBool(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!bool {
        return try self.getRepeatedScalar(bool, message_value, name, index, .boolean);
    }

    pub fn repeatedString(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error![]const u8 {
        return try self.getRepeatedScalar([]const u8, message_value, name, index, .string);
    }

    pub fn repeatedBytes(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error![]const u8 {
        return try self.getRepeatedScalar([]const u8, message_value, name, index, .bytes);
    }

    pub fn repeatedEnum(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!i32 {
        return try self.getRepeatedScalar(i32, message_value, name, index, .enumeration);
    }

    pub fn setRepeatedInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: i32) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .int32, value);
    }

    pub fn setRepeatedInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: i64) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .int64, value);
    }

    pub fn setRepeatedUInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: u32) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .uint32, value);
    }

    pub fn setRepeatedUInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: u64) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .uint64, value);
    }

    pub fn setRepeatedSInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: i32) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .sint32, value);
    }

    pub fn setRepeatedSInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: i64) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .sint64, value);
    }

    pub fn setRepeatedFixed32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: u32) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .fixed32, value);
    }

    pub fn setRepeatedFixed64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: u64) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .fixed64, value);
    }

    pub fn setRepeatedSFixed32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: i32) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .sfixed32, value);
    }

    pub fn setRepeatedSFixed64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: i64) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .sfixed64, value);
    }

    pub fn setRepeatedFloat(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: f32) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .float, value);
    }

    pub fn setRepeatedDouble(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: f64) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .double, value);
    }

    pub fn setRepeatedBool(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: bool) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .boolean, value);
    }

    pub fn setRepeatedString(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: []const u8) Error!bool {
        const owned = try self.allocator.dupe(u8, value);
        return try self.setRepeatedValue(message_value, name, index, .{ .string = owned });
    }

    pub fn setRepeatedBytes(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: []const u8) Error!bool {
        const owned = try self.allocator.dupe(u8, value);
        return try self.setRepeatedValue(message_value, name, index, .{ .bytes = owned });
    }

    pub fn setRepeatedEnum(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: i32) Error!bool {
        return try self.setRepeatedScalar(message_value, name, index, .enumeration, value);
    }

    pub fn setRepeatedEnumByName(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value_name: []const u8) Error!bool {
        const field = try self.fieldByName(message_value.descriptor, name);
        const enum_desc = try self.enumForField(message_value.descriptor, field);
        const value = try self.enumValueByName(enum_desc, value_name);
        return try self.setRepeatedValue(message_value, name, index, .{ .enumeration = value.number });
    }

    pub fn removeRepeatedValue(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize) Error!bool {
        return message_value.removeRepeatedValue(try self.fieldByName(message_value.descriptor, name), index);
    }

    pub fn setRepeatedValue(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, value: dynamic.Value) Error!bool {
        var owned = value;
        var owns_owned = true;
        defer if (owns_owned) dynamic.deinitValue(&owned, self.allocator);
        const field = try self.fieldByName(message_value.descriptor, name);
        try self.validateValueForField(message_value.descriptor, field, owned);
        if (!message_value.setRepeatedValue(field, index, owned)) return false;
        owns_owned = false;
        return true;
    }

    pub fn swapRepeatedValues(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, lhs: usize, rhs: usize) Error!bool {
        return message_value.swapRepeatedValues(try self.fieldByName(message_value.descriptor, name), lhs, rhs);
    }

    pub fn mapLen(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!usize {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.kind != .map) return error.TypeMismatch;
        return if (message_value.getByNumber(field.number)) |entry| entry.values.items.len else 0;
    }

    pub fn mapEntryAt(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!*const dynamic.MapEntry {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.kind != .map) return error.TypeMismatch;
        const value = message_value.getByNumber(field.number) orelse return error.MissingField;
        if (index >= value.values.items.len) return error.MissingField;
        return switch (value.values.items[index]) {
            .map_entry => |entry| entry,
            else => error.TypeMismatch,
        };
    }

    pub fn mapEntryIndex(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, entry: *const dynamic.MapEntry) Error!usize {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.kind != .map) return error.TypeMismatch;
        const value = message_value.getByNumber(field.number) orelse return error.MissingField;
        for (value.values.items, 0..) |item, index| {
            switch (item) {
                .map_entry => |candidate| if (candidate == entry) return index,
                else => return error.TypeMismatch,
            }
        }
        return error.MissingField;
    }

    pub fn mapEntryKey(_: Reflection, entry: *const dynamic.MapEntry) dynamic.Value {
        return entry.key;
    }

    pub fn mapEntryValue(_: Reflection, entry: *const dynamic.MapEntry) dynamic.Value {
        return entry.value;
    }

    pub fn mapEntries(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error![]*const dynamic.MapEntry {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.kind != .map) return error.TypeMismatch;
        const value = message_value.getByNumber(field.number) orelse return try self.allocator.alloc(*const dynamic.MapEntry, 0);
        var entries = try self.allocator.alloc(*const dynamic.MapEntry, value.values.items.len);
        errdefer self.allocator.free(entries);
        for (value.values.items, 0..) |item, index| {
            entries[index] = switch (item) {
                .map_entry => |entry| entry,
                else => return error.TypeMismatch,
            };
        }
        return entries;
    }

    pub fn mapKeys(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error![]dynamic.Value {
        const entries = try self.mapEntries(message_value, name);
        defer self.allocator.free(entries);
        var keys = try self.allocator.alloc(dynamic.Value, entries.len);
        errdefer self.allocator.free(keys);
        for (entries, 0..) |entry, index| keys[index] = entry.key;
        return keys;
    }

    pub fn mapKeyAt(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!dynamic.Value {
        return (try self.mapEntryAt(message_value, name, index)).key;
    }

    pub fn mapKeyIndex(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: dynamic.Value) Error!usize {
        const field = try self.fieldByName(message_value.descriptor, name);
        try self.validateMapKey(field, key);
        const value = message_value.getByNumber(field.number) orelse return error.MissingField;
        for (value.values.items, 0..) |item, index| {
            const entry = switch (item) {
                .map_entry => |entry| entry,
                else => return error.TypeMismatch,
            };
            if (dynamic.valueEqual(entry.key, key)) return index;
        }
        return error.MissingField;
    }

    pub fn mapValues(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error![]dynamic.Value {
        const entries = try self.mapEntries(message_value, name);
        defer self.allocator.free(entries);
        var values = try self.allocator.alloc(dynamic.Value, entries.len);
        errdefer self.allocator.free(values);
        for (entries, 0..) |entry, index| values[index] = entry.value;
        return values;
    }

    pub fn mapValueAt(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!dynamic.Value {
        return (try self.mapEntryAt(message_value, name, index)).value;
    }

    pub fn mapValueIndex(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, value_to_find: dynamic.Value) Error!usize {
        const field = try self.fieldByName(message_value.descriptor, name);
        const map_type = switch (field.kind) {
            .map => |map_type| map_type,
            else => return error.TypeMismatch,
        };
        try self.validateValueForKind(message_value.descriptor, field, map_type.value.*, value_to_find);
        const value = message_value.getByNumber(field.number) orelse return error.MissingField;
        for (value.values.items, 0..) |item, index| {
            const entry = switch (item) {
                .map_entry => |entry| entry,
                else => return error.TypeMismatch,
            };
            if (dynamic.valueEqual(entry.value, value_to_find)) return index;
        }
        return error.MissingField;
    }

    pub fn mapContains(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: dynamic.Value) Error!bool {
        return (try self.mapEntry(message_value, name, key)) != null;
    }

    pub fn mapEntry(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: dynamic.Value) Error!?*const dynamic.MapEntry {
        const field = try self.fieldByName(message_value.descriptor, name);
        try self.validateMapKey(field, key);
        return message_value.getMapEntry(field, key);
    }

    pub fn mapValue(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: dynamic.Value) Error!?dynamic.Value {
        const entry = (try self.mapEntry(message_value, name, key)) orelse return null;
        return entry.value;
    }

    pub fn mapEnumValueName(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: dynamic.Value) Error!?[]const u8 {
        const field = try self.fieldByName(message_value.descriptor, name);
        try self.validateMapKey(field, key);
        const owner_file = try self.fileOfMessage(message_value.descriptor);
        return try message_value.getEnumMapValueNameWithRegistry(owner_file, self.registry, field, key);
    }

    pub fn stringMapEntry(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: []const u8) Error!?*const dynamic.MapEntry {
        const owned_key = try self.allocator.dupe(u8, key);
        defer self.allocator.free(owned_key);
        return try self.mapEntry(message_value, name, .{ .string = owned_key });
    }

    pub fn stringMapValue(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: []const u8) Error!?dynamic.Value {
        const entry = (try self.stringMapEntry(message_value, name, key)) orelse return null;
        return entry.value;
    }

    pub fn stringMapContains(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: []const u8) Error!bool {
        return (try self.stringMapEntry(message_value, name, key)) != null;
    }

    pub fn stringMapEnumValueName(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, key: []const u8) Error!?[]const u8 {
        const owned_key = try self.allocator.dupe(u8, key);
        defer self.allocator.free(owned_key);
        return try self.mapEnumValueName(message_value, name, .{ .string = owned_key });
    }

    /// Replace a singular field or append/replace map entries using an owned
    /// dynamic value. String, bytes, message, group, and map-entry payloads are
    /// consumed on success and freed on failure.
    pub fn set(self: Reflection, message_value: *dynamic.DynamicMessage, field: *const schema.FieldDescriptor, value: dynamic.Value) Error!void {
        var owned = value;
        errdefer dynamic.deinitValue(&owned, self.allocator);
        try self.validateValueForField(message_value.descriptor, field, owned);
        // DynamicMessage.add already replaces singular values and map entries.
        // Avoid clearing those fields first: if allocation fails while adding
        // the replacement, callers should not lose the previous value.
        if (field.cardinality == .repeated and field.kind != .map) self.clear(message_value, field);
        try message_value.add(field, owned);
    }

    /// Add an owned dynamic value. String, bytes, message, group, and map-entry
    /// payloads are consumed on success and freed on failure.
    pub fn add(self: Reflection, message_value: *dynamic.DynamicMessage, field: *const schema.FieldDescriptor, value: dynamic.Value) Error!void {
        var owned = value;
        errdefer dynamic.deinitValue(&owned, message_value.allocator);
        try self.validateValueForField(message_value.descriptor, field, owned);
        try message_value.add(field, owned);
    }

    pub fn mergeFrom(self: Reflection, message_value: *dynamic.DynamicMessage, other: *const dynamic.DynamicMessage) Error!void {
        if (message_value.descriptor != other.descriptor) return error.TypeMismatch;
        if (message_value == other) {
            // DynamicMessage.mergeFrom appends/replaces through the destination
            // field array while reading the source.  Snapshot self-merges first
            // so aliases behave like C++ Message::MergeFrom(message) rather
            // than depending on ArrayList reallocation details.
            var snapshot = try other.cloneOwned(self.allocator);
            defer snapshot.deinit();
            return try message_value.mergeFrom(&snapshot);
        }
        return try message_value.mergeFrom(other);
    }

    pub fn copyFrom(self: Reflection, message_value: *dynamic.DynamicMessage, other: *const dynamic.DynamicMessage) Error!void {
        if (message_value.descriptor != other.descriptor) return error.TypeMismatch;
        if (message_value == other) return;
        message_value.clear();
        return try self.mergeFrom(message_value, other);
    }

    pub fn cloneMessage(self: Reflection, message_value: *const dynamic.DynamicMessage) Error!dynamic.DynamicMessage {
        return try message_value.cloneOwned(self.allocator);
    }

    pub fn clear(self: Reflection, message_value: *dynamic.DynamicMessage, field: *const schema.FieldDescriptor) void {
        _ = self;
        _ = message_value.clearField(field);
    }

    pub fn clearField(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8) Error!void {
        self.clear(message_value, try self.fieldByName(message_value.descriptor, name));
    }

    pub fn appendUnknownRaw(_: Reflection, message_value: *dynamic.DynamicMessage, raw: []const u8) Error!void {
        return try message_value.appendUnknownRaw(raw);
    }

    pub fn clearUnknownFieldsByNumber(_: Reflection, message_value: *dynamic.DynamicMessage, number: wire.FieldNumber) void {
        message_value.clearUnknownFieldsByNumber(number);
    }

    pub fn clearUnknownFields(_: Reflection, message_value: *dynamic.DynamicMessage) void {
        message_value.clearUnknownFields();
    }

    pub fn clearOneof(self: Reflection, message_value: *dynamic.DynamicMessage, oneof_name: []const u8) Error!bool {
        _ = try self.oneofByName(message_value.descriptor, oneof_name);
        return message_value.clearOneof(oneof_name);
    }

    pub fn hasOneof(self: Reflection, message_value: *const dynamic.DynamicMessage, oneof_name: []const u8) Error!bool {
        _ = try self.oneofByName(message_value.descriptor, oneof_name);
        return message_value.hasOneof(oneof_name);
    }

    pub fn whichOneof(_: Reflection, message_value: *const dynamic.DynamicMessage, oneof_name: []const u8) ?*const schema.FieldDescriptor {
        return message_value.whichOneof(oneof_name);
    }

    fn setScalar(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, comptime tag: ValueTag, value: anytype) Error!void {
        try self.set(message_value, try self.fieldByName(message_value.descriptor, name), @unionInit(dynamic.Value, @tagName(tag), value));
    }

    fn addScalar(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, comptime tag: ValueTag, value: anytype) Error!void {
        try self.add(message_value, try self.fieldByName(message_value.descriptor, name), @unionInit(dynamic.Value, @tagName(tag), value));
    }

    fn setRepeatedScalar(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, index: usize, comptime tag: ValueTag, value: anytype) Error!bool {
        return try self.setRepeatedValue(message_value, name, index, @unionInit(dynamic.Value, @tagName(tag), value));
    }

    fn getScalar(self: Reflection, comptime T: type, message_value: *const dynamic.DynamicMessage, name: []const u8, comptime tag: ValueTag) Error!T {
        const field = try self.fieldByName(message_value.descriptor, name);
        const value = lastValue(message_value, field) orelse return error.MissingField;
        if (std.meta.activeTag(value) != tag) return error.TypeMismatch;
        return @field(value, @tagName(tag));
    }

    fn getRepeatedScalar(self: Reflection, comptime T: type, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize, comptime tag: ValueTag) Error!T {
        const value = try self.repeatedValue(message_value, name, index);
        if (std.meta.activeTag(value) != tag) return error.TypeMismatch;
        return @field(value, @tagName(tag));
    }

    fn getScalarOrDefault(self: Reflection, comptime T: type, message_value: *const dynamic.DynamicMessage, name: []const u8, comptime tag: DefaultTag) Error!T {
        const value = try self.getFieldOrDefault(message_value, name);
        if (std.meta.activeTag(value) != tag) return error.TypeMismatch;
        return @field(value, @tagName(tag));
    }

    pub fn setInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i32) Error!void {
        try self.setScalar(message_value, name, .int32, value);
    }

    pub fn addInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i32) Error!void {
        try self.addScalar(message_value, name, .int32, value);
    }

    pub fn getInt32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i32 {
        return try self.getScalar(i32, message_value, name, .int32);
    }

    pub fn getInt32OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i32 {
        return try self.getScalarOrDefault(i32, message_value, name, .int32);
    }

    pub fn setInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i64) Error!void {
        try self.setScalar(message_value, name, .int64, value);
    }

    pub fn addInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i64) Error!void {
        try self.addScalar(message_value, name, .int64, value);
    }

    pub fn getInt64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i64 {
        return try self.getScalar(i64, message_value, name, .int64);
    }

    pub fn getInt64OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i64 {
        return try self.getScalarOrDefault(i64, message_value, name, .int64);
    }

    pub fn setUInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: u32) Error!void {
        try self.setScalar(message_value, name, .uint32, value);
    }

    pub fn addUInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: u32) Error!void {
        try self.addScalar(message_value, name, .uint32, value);
    }

    pub fn getUInt32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!u32 {
        return try self.getScalar(u32, message_value, name, .uint32);
    }

    pub fn getUInt32OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!u32 {
        return try self.getScalarOrDefault(u32, message_value, name, .uint32);
    }

    pub fn setUInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: u64) Error!void {
        try self.setScalar(message_value, name, .uint64, value);
    }

    pub fn addUInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: u64) Error!void {
        try self.addScalar(message_value, name, .uint64, value);
    }

    pub fn getUInt64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!u64 {
        return try self.getScalar(u64, message_value, name, .uint64);
    }

    pub fn getUInt64OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!u64 {
        return try self.getScalarOrDefault(u64, message_value, name, .uint64);
    }

    pub fn setSInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i32) Error!void {
        try self.setScalar(message_value, name, .sint32, value);
    }

    pub fn addSInt32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i32) Error!void {
        try self.addScalar(message_value, name, .sint32, value);
    }

    pub fn getSInt32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i32 {
        return try self.getScalar(i32, message_value, name, .sint32);
    }

    pub fn getSInt32OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i32 {
        return try self.getScalarOrDefault(i32, message_value, name, .sint32);
    }

    pub fn setSInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i64) Error!void {
        try self.setScalar(message_value, name, .sint64, value);
    }

    pub fn addSInt64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i64) Error!void {
        try self.addScalar(message_value, name, .sint64, value);
    }

    pub fn getSInt64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i64 {
        return try self.getScalar(i64, message_value, name, .sint64);
    }

    pub fn getSInt64OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i64 {
        return try self.getScalarOrDefault(i64, message_value, name, .sint64);
    }

    pub fn setFixed32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: u32) Error!void {
        try self.setScalar(message_value, name, .fixed32, value);
    }

    pub fn addFixed32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: u32) Error!void {
        try self.addScalar(message_value, name, .fixed32, value);
    }

    pub fn getFixed32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!u32 {
        return try self.getScalar(u32, message_value, name, .fixed32);
    }

    pub fn getFixed32OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!u32 {
        return try self.getScalarOrDefault(u32, message_value, name, .fixed32);
    }

    pub fn setFixed64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: u64) Error!void {
        try self.setScalar(message_value, name, .fixed64, value);
    }

    pub fn addFixed64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: u64) Error!void {
        try self.addScalar(message_value, name, .fixed64, value);
    }

    pub fn getFixed64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!u64 {
        return try self.getScalar(u64, message_value, name, .fixed64);
    }

    pub fn getFixed64OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!u64 {
        return try self.getScalarOrDefault(u64, message_value, name, .fixed64);
    }

    pub fn setSFixed32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i32) Error!void {
        try self.setScalar(message_value, name, .sfixed32, value);
    }

    pub fn addSFixed32(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i32) Error!void {
        try self.addScalar(message_value, name, .sfixed32, value);
    }

    pub fn getSFixed32(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i32 {
        return try self.getScalar(i32, message_value, name, .sfixed32);
    }

    pub fn getSFixed32OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i32 {
        return try self.getScalarOrDefault(i32, message_value, name, .sfixed32);
    }

    pub fn setSFixed64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i64) Error!void {
        try self.setScalar(message_value, name, .sfixed64, value);
    }

    pub fn addSFixed64(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i64) Error!void {
        try self.addScalar(message_value, name, .sfixed64, value);
    }

    pub fn getSFixed64(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i64 {
        return try self.getScalar(i64, message_value, name, .sfixed64);
    }

    pub fn getSFixed64OrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i64 {
        return try self.getScalarOrDefault(i64, message_value, name, .sfixed64);
    }

    pub fn setFloat(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: f32) Error!void {
        try self.setScalar(message_value, name, .float, value);
    }

    pub fn addFloat(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: f32) Error!void {
        try self.addScalar(message_value, name, .float, value);
    }

    pub fn getFloat(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!f32 {
        return try self.getScalar(f32, message_value, name, .float);
    }

    pub fn getFloatOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!f32 {
        return try self.getScalarOrDefault(f32, message_value, name, .float);
    }

    pub fn setDouble(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: f64) Error!void {
        try self.setScalar(message_value, name, .double, value);
    }

    pub fn addDouble(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: f64) Error!void {
        try self.addScalar(message_value, name, .double, value);
    }

    pub fn getDouble(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!f64 {
        return try self.getScalar(f64, message_value, name, .double);
    }

    pub fn getDoubleOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!f64 {
        return try self.getScalarOrDefault(f64, message_value, name, .double);
    }

    pub fn setBool(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: bool) Error!void {
        try self.setScalar(message_value, name, .boolean, value);
    }

    pub fn addBool(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: bool) Error!void {
        try self.addScalar(message_value, name, .boolean, value);
    }

    pub fn getBool(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!bool {
        return try self.getScalar(bool, message_value, name, .boolean);
    }

    pub fn getBoolOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!bool {
        return try self.getScalarOrDefault(bool, message_value, name, .boolean);
    }

    pub fn setString(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: []const u8) Error!void {
        const field = try self.fieldByName(message_value.descriptor, name);
        const owned = try self.allocator.dupe(u8, value);
        var owns_owned = true;
        errdefer if (owns_owned) self.allocator.free(owned);
        owns_owned = false;
        try self.set(message_value, field, .{ .string = owned });
    }

    pub fn addString(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: []const u8) Error!void {
        const field = try self.fieldByName(message_value.descriptor, name);
        const owned = try self.allocator.dupe(u8, value);
        var owns_owned = true;
        errdefer if (owns_owned) self.allocator.free(owned);
        owns_owned = false;
        try self.add(message_value, field, .{ .string = owned });
    }

    pub fn getString(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error![]const u8 {
        return try self.getScalar([]const u8, message_value, name, .string);
    }

    pub fn getStringOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error![]const u8 {
        return try self.getScalarOrDefault([]const u8, message_value, name, .string);
    }

    pub fn setBytes(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: []const u8) Error!void {
        const field = try self.fieldByName(message_value.descriptor, name);
        const owned = try self.allocator.dupe(u8, value);
        var owns_owned = true;
        errdefer if (owns_owned) self.allocator.free(owned);
        owns_owned = false;
        try self.set(message_value, field, .{ .bytes = owned });
    }

    pub fn addBytes(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: []const u8) Error!void {
        const field = try self.fieldByName(message_value.descriptor, name);
        const owned = try self.allocator.dupe(u8, value);
        var owns_owned = true;
        errdefer if (owns_owned) self.allocator.free(owned);
        owns_owned = false;
        try self.add(message_value, field, .{ .bytes = owned });
    }

    pub fn getBytes(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error![]const u8 {
        return try self.getScalar([]const u8, message_value, name, .bytes);
    }

    pub fn getBytesOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error![]const u8 {
        return try self.getScalarOrDefault([]const u8, message_value, name, .bytes);
    }

    pub fn setEnum(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i32) Error!void {
        try self.setScalar(message_value, name, .enumeration, value);
    }

    pub fn addEnum(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: i32) Error!void {
        try self.addScalar(message_value, name, .enumeration, value);
    }

    pub fn setEnumByName(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value_name: []const u8) Error!void {
        const field = try self.fieldByName(message_value.descriptor, name);
        const enum_desc = try self.enumForField(message_value.descriptor, field);
        const value = try self.enumValueByName(enum_desc, value_name);
        try self.set(message_value, field, .{ .enumeration = value.number });
    }

    pub fn addEnumByName(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value_name: []const u8) Error!void {
        const field = try self.fieldByName(message_value.descriptor, name);
        const enum_desc = try self.enumForField(message_value.descriptor, field);
        const value = try self.enumValueByName(enum_desc, value_name);
        try self.add(message_value, field, .{ .enumeration = value.number });
    }

    pub fn getEnum(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i32 {
        return try self.getScalar(i32, message_value, name, .enumeration);
    }

    pub fn getEnumOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!i32 {
        return switch (try self.getFieldOrDefault(message_value, name)) {
            .enumeration => |number| number,
            else => error.TypeMismatch,
        };
    }

    pub fn getEnumNameOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!?[]const u8 {
        const field = try self.fieldByName(message_value.descriptor, name);
        const owner_file = try self.fileOfMessage(message_value.descriptor);
        return message_value.getEnumNameOrDefaultWithRegistry(owner_file, self.registry, field);
    }

    pub fn repeatedEnumNames(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error![]const []const u8 {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.cardinality != .repeated or field.kind == .map) return error.TypeMismatch;
        const owner_file = try self.fileOfMessage(message_value.descriptor);
        return try message_value.getEnumNamesWithRegistry(self.allocator, owner_file, self.registry, field);
    }

    pub fn repeatedEnumName(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!?[]const u8 {
        const field = try self.fieldByName(message_value.descriptor, name);
        const number = try self.repeatedEnum(message_value, name, index);
        const descriptor = try self.enumForField(message_value.descriptor, field);
        if (descriptor.findValueByNumber(number)) |value| return value.name;
        return null;
    }

    pub fn getEnumValue(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!*const schema.EnumValueDescriptor {
        const field = try self.fieldByName(message_value.descriptor, name);
        const number = try self.getEnum(message_value, name);
        const descriptor = try self.enumForField(message_value.descriptor, field);
        return try self.enumValueByNumber(descriptor, number);
    }

    pub fn getEnumValueOrDefault(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!*const schema.EnumValueDescriptor {
        const field = try self.fieldByName(message_value.descriptor, name);
        const number = try self.getEnumOrDefault(message_value, name);
        const descriptor = try self.enumForField(message_value.descriptor, field);
        return try self.enumValueByNumber(descriptor, number);
    }

    pub fn repeatedEnumValue(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8, index: usize) Error!*const schema.EnumValueDescriptor {
        const field = try self.fieldByName(message_value.descriptor, name);
        const number = try self.repeatedEnum(message_value, name, index);
        const descriptor = try self.enumForField(message_value.descriptor, field);
        return try self.enumValueByNumber(descriptor, number);
    }

    pub fn setMessageOwned(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: *dynamic.DynamicMessage) Error!void {
        try self.set(message_value, try self.fieldByName(message_value.descriptor, name), .{ .message = value });
    }

    pub fn addMessageOwned(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: *dynamic.DynamicMessage) Error!void {
        try self.add(message_value, try self.fieldByName(message_value.descriptor, name), .{ .message = value });
    }

    pub fn getMessage(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!*dynamic.DynamicMessage {
        return try self.getScalar(*dynamic.DynamicMessage, message_value, name, .message);
    }

    pub fn mutableMessage(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8) Error!*dynamic.DynamicMessage {
        if (self.getMessage(message_value, name)) |existing| return existing else |err| switch (err) {
            error.MissingField => {},
            else => return err,
        }
        const field = try self.fieldByName(message_value.descriptor, name);
        const nested = try self.allocator.create(dynamic.DynamicMessage);
        errdefer self.allocator.destroy(nested);
        nested.* = try self.newMessageForField(message_value.descriptor, field);
        var owns_nested = true;
        errdefer if (owns_nested) nested.deinit();
        try self.set(message_value, field, .{ .message = nested });
        owns_nested = false;
        return nested;
    }

    pub fn addMutableMessage(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8) Error!*dynamic.DynamicMessage {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.cardinality != .repeated) return error.TypeMismatch;
        const nested = try self.allocator.create(dynamic.DynamicMessage);
        errdefer self.allocator.destroy(nested);
        nested.* = try self.newMessageForField(message_value.descriptor, field);
        var owns_nested = true;
        errdefer if (owns_nested) nested.deinit();
        try self.add(message_value, field, .{ .message = nested });
        owns_nested = false;
        return nested;
    }

    pub fn setGroupOwned(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: *dynamic.DynamicMessage) Error!void {
        try self.set(message_value, try self.fieldByName(message_value.descriptor, name), .{ .group = value });
    }

    pub fn addGroupOwned(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, value: *dynamic.DynamicMessage) Error!void {
        try self.add(message_value, try self.fieldByName(message_value.descriptor, name), .{ .group = value });
    }

    pub fn getGroup(self: Reflection, message_value: *const dynamic.DynamicMessage, name: []const u8) Error!*dynamic.DynamicMessage {
        return try self.getScalar(*dynamic.DynamicMessage, message_value, name, .group);
    }

    pub fn mutableGroup(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8) Error!*dynamic.DynamicMessage {
        if (self.getGroup(message_value, name)) |existing| return existing else |err| switch (err) {
            error.MissingField => {},
            else => return err,
        }
        const field = try self.fieldByName(message_value.descriptor, name);
        const nested = try self.allocator.create(dynamic.DynamicMessage);
        errdefer self.allocator.destroy(nested);
        nested.* = try self.newGroupForField(message_value.descriptor, field);
        var owns_nested = true;
        errdefer if (owns_nested) nested.deinit();
        try self.set(message_value, field, .{ .group = nested });
        owns_nested = false;
        return nested;
    }

    pub fn addMutableGroup(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8) Error!*dynamic.DynamicMessage {
        const field = try self.fieldByName(message_value.descriptor, name);
        if (field.cardinality != .repeated) return error.TypeMismatch;
        const nested = try self.allocator.create(dynamic.DynamicMessage);
        errdefer self.allocator.destroy(nested);
        nested.* = try self.newGroupForField(message_value.descriptor, field);
        var owns_nested = true;
        errdefer if (owns_nested) nested.deinit();
        try self.add(message_value, field, .{ .group = nested });
        owns_nested = false;
        return nested;
    }

    pub fn putMapEntryOwned(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, key: dynamic.Value, value: dynamic.Value) Error!void {
        var owned_key = key;
        var owns_key = true;
        errdefer if (owns_key) dynamic.deinitValue(&owned_key, self.allocator);
        var owned_value = value;
        var owns_value = true;
        errdefer if (owns_value) dynamic.deinitValue(&owned_value, self.allocator);
        const field = try self.fieldByName(message_value.descriptor, name);
        try self.validateMapEntryParts(message_value.descriptor, field, owned_key, owned_value);
        const entry = try self.allocator.create(dynamic.MapEntry);
        var owns_entry = true;
        errdefer if (owns_entry) self.allocator.destroy(entry);
        entry.* = .{ .key = owned_key, .value = owned_value };
        owns_key = false;
        owns_value = false;
        errdefer if (owns_entry) entry.deinit(self.allocator);
        try message_value.add(field, .{ .map_entry = entry });
        owns_entry = false;
    }

    pub fn putStringInt32MapEntry(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, key: []const u8, value: i32) Error!void {
        const owned_key = try self.allocator.dupe(u8, key);
        try self.putMapEntryOwned(message_value, name, .{ .string = owned_key }, .{ .int32 = value });
    }

    pub fn clearMapEntry(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, key: dynamic.Value) Error!bool {
        return message_value.clearMapEntry(try self.fieldByName(message_value.descriptor, name), key);
    }

    pub fn clearStringMapEntry(self: Reflection, message_value: *dynamic.DynamicMessage, name: []const u8, key: []const u8) Error!bool {
        const owned_key = try self.allocator.dupe(u8, key);
        defer self.allocator.free(owned_key);
        return try self.clearMapEntry(message_value, name, .{ .string = owned_key });
    }

    fn validateValueForField(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor, value: dynamic.Value) Error!void {
        if (field.kind == .map) {
            const entry = switch (value) {
                .map_entry => |entry| entry,
                else => return error.TypeMismatch,
            };
            return try self.validateMapEntryParts(message_descriptor, field, entry.key, entry.value);
        }
        if (value == .map_entry) return error.TypeMismatch;
        try self.validateValueForKind(message_descriptor, field, field.kind, value);
    }

    fn validateMapEntryParts(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor, key: dynamic.Value, value: dynamic.Value) Error!void {
        try self.validateMapKey(field, key);
        const map_type = field.kind.map;
        try self.validateValueForKind(message_descriptor, field, map_type.value.*, value);
    }

    fn validateMapKey(_: Reflection, field: *const schema.FieldDescriptor, key: dynamic.Value) Error!void {
        const map_type = switch (field.kind) {
            .map => |map_type| map_type,
            else => return error.TypeMismatch,
        };
        if (!valueMatchesScalar(map_type.key, key)) return error.TypeMismatch;
    }

    fn validateValueForKind(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor, kind: schema.FieldKind, value: dynamic.Value) Error!void {
        switch (kind) {
            .scalar => |scalar| if (!valueMatchesScalar(scalar, value)) return error.TypeMismatch,
            .enumeration => if (value != .enumeration) return error.TypeMismatch,
            .message => |type_name| {
                if (self.enumForKind(message_descriptor, field, kind)) |_| {
                    if (value != .enumeration) return error.TypeMismatch;
                    return;
                } else |err| switch (err) {
                    error.TypeMismatch, error.UnknownEnum => {},
                    else => return err,
                }
                try self.validateMessageValue(message_descriptor, field, type_name, value);
            },
            .group => |type_name| try self.validateGroupValue(message_descriptor, field, type_name, value),
            .map => return error.TypeMismatch,
        }
    }

    fn validateMessageValue(self: Reflection, parent_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor, type_name: []const u8, value: dynamic.Value) Error!void {
        const nested_message = switch (value) {
            .message => |nested| nested,
            else => return error.TypeMismatch,
        };
        const descriptor = try self.messageForFieldType(parent_descriptor, field, type_name);
        if (nested_message.descriptor != descriptor) return error.TypeMismatch;
    }

    fn validateGroupValue(self: Reflection, parent_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor, type_name: []const u8, value: dynamic.Value) Error!void {
        const nested_message = switch (value) {
            .group => |nested| nested,
            else => return error.TypeMismatch,
        };
        const descriptor = try self.messageForFieldType(parent_descriptor, field, type_name);
        if (nested_message.descriptor != descriptor) return error.TypeMismatch;
    }

    fn messageForFieldType(self: Reflection, parent_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor, type_name: []const u8) Error!*const schema.MessageDescriptor {
        return helpers.messageForFieldType(self, parent_descriptor, field, type_name);
    }

    fn fileForFieldContext(self: Reflection, message_descriptor: *const schema.MessageDescriptor, field: *const schema.FieldDescriptor) Error!*const schema.FileDescriptor {
        return helpers.fileForFieldContext(self, message_descriptor, field);
    }
};

const helpers = @import("reflect/helpers.zig");
const lastValue = helpers.lastValue;
const valueMatchesScalar = helpers.valueMatchesScalar;
const messageDirectlyContainsExtensionRange = helpers.messageDirectlyContainsExtensionRange;
const fieldLookupScope = helpers.fieldLookupScope;

test {
    _ = @import("reflect_tests.zig");
}
