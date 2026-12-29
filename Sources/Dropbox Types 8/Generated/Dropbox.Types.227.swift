public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilePropertiesInvalidPropertyGroupError: Hashable, Sendable, JSON.Coded {
        indirect case templateNotFound(Dropbox.FilePropertiesInvalidPropertyGroupErrorTemplateNotFound)
        indirect case restrictedContent(Dropbox.FilePropertiesInvalidPropertyGroupErrorRestrictedContent)
        indirect case path(Dropbox.FilePropertiesInvalidPropertyGroupErrorPath)
        indirect case unsupportedFolder(Dropbox.FilePropertiesInvalidPropertyGroupErrorUnsupportedFolder)
        indirect case propertyFieldTooLarge(Dropbox.FilePropertiesInvalidPropertyGroupErrorPropertyFieldTooLarge)
        indirect case doesNotFitTemplate(Dropbox.FilePropertiesInvalidPropertyGroupErrorDoesNotFitTemplate)
        indirect case duplicatePropertyGroups(Dropbox.FilePropertiesInvalidPropertyGroupErrorDuplicatePropertyGroups)
        case other(JSON)
    }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("path") { return .path(try Dropbox.FilePropertiesInvalidPropertyGroupErrorPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("template_not_found") {
                    return .templateNotFound(try Dropbox.FilePropertiesInvalidPropertyGroupErrorTemplateNotFound.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("restricted_content") {
                    return .restrictedContent(try Dropbox.FilePropertiesInvalidPropertyGroupErrorRestrictedContent.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("unsupported_folder") {
                    return .unsupportedFolder(try Dropbox.FilePropertiesInvalidPropertyGroupErrorUnsupportedFolder.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("property_field_too_large") {
                    return .propertyFieldTooLarge(try Dropbox.FilePropertiesInvalidPropertyGroupErrorPropertyFieldTooLarge.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("does_not_fit_template") {
                    return .doesNotFitTemplate(try Dropbox.FilePropertiesInvalidPropertyGroupErrorDoesNotFitTemplate.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("duplicate_property_groups") {
                    return .duplicatePropertyGroups(try Dropbox.FilePropertiesInvalidPropertyGroupErrorDuplicatePropertyGroups.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .templateNotFound(let value): try Dropbox.FilePropertiesInvalidPropertyGroupErrorTemplateNotFound.coder.json(value)
                case .restrictedContent(let value): try Dropbox.FilePropertiesInvalidPropertyGroupErrorRestrictedContent.coder.json(value)
                case .path(let value): try Dropbox.FilePropertiesInvalidPropertyGroupErrorPath.coder.json(value)
                case .unsupportedFolder(let value): try Dropbox.FilePropertiesInvalidPropertyGroupErrorUnsupportedFolder.coder.json(value)
                case .propertyFieldTooLarge(let value): try Dropbox.FilePropertiesInvalidPropertyGroupErrorPropertyFieldTooLarge.coder.json(value)
                case .doesNotFitTemplate(let value): try Dropbox.FilePropertiesInvalidPropertyGroupErrorDoesNotFitTemplate.coder.json(value)
                case .duplicatePropertyGroups(let value): try Dropbox.FilePropertiesInvalidPropertyGroupErrorDuplicatePropertyGroups.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
