public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilePropertiesPropertyFieldTemplatePropertyType: Hashable, Sendable, JSON.Coded {
        indirect case string(Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString)
        case other(JSON)
    }
}

extension Dropbox.FilePropertiesPropertyFieldTemplatePropertyType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("string") { return .string(try Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .string(let value): try Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
