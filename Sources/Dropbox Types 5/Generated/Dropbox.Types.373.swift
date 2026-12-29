public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilePropertiesLookupError: Hashable, Sendable, JSON.Coded {
        indirect case malformedPath(Dropbox.FilePropertiesLookupErrorMalformedPath)
        indirect case notFound(Dropbox.FilePropertiesLookupErrorNotFound)
        indirect case notFile(Dropbox.FilePropertiesLookupErrorNotFile)
        indirect case notFolder(Dropbox.FilePropertiesLookupErrorNotFolder)
        indirect case restrictedContent(Dropbox.FilePropertiesLookupErrorRestrictedContent)
        case other(JSON)
    }
}

extension Dropbox.FilePropertiesLookupError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("malformed_path") { return .malformedPath(try Dropbox.FilePropertiesLookupErrorMalformedPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_found") { return .notFound(try Dropbox.FilePropertiesLookupErrorNotFound.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_file") { return .notFile(try Dropbox.FilePropertiesLookupErrorNotFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_folder") { return .notFolder(try Dropbox.FilePropertiesLookupErrorNotFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("restricted_content") { return .restrictedContent(try Dropbox.FilePropertiesLookupErrorRestrictedContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .malformedPath(let value): try Dropbox.FilePropertiesLookupErrorMalformedPath.coder.json(value)
                case .notFound(let value): try Dropbox.FilePropertiesLookupErrorNotFound.coder.json(value)
                case .notFile(let value): try Dropbox.FilePropertiesLookupErrorNotFile.coder.json(value)
                case .notFolder(let value): try Dropbox.FilePropertiesLookupErrorNotFolder.coder.json(value)
                case .restrictedContent(let value): try Dropbox.FilePropertiesLookupErrorRestrictedContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
