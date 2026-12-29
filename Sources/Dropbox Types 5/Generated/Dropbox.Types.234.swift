public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesLookupError: Hashable, Sendable, JSON.Coded {
        indirect case malformedPath(Dropbox.FilesLookupErrorMalformedPath)
        indirect case notFound(Dropbox.FilesLookupErrorNotFound)
        indirect case notFile(Dropbox.FilesLookupErrorNotFile)
        indirect case notFolder(Dropbox.FilesLookupErrorNotFolder)
        indirect case restrictedContent(Dropbox.FilesLookupErrorRestrictedContent)
        indirect case unsupportedContentType(Dropbox.FilesLookupErrorUnsupportedContentType)
        indirect case locked(Dropbox.FilesLookupErrorLocked)
        case other(JSON)
    }
}

extension Dropbox.FilesLookupError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("malformed_path") { return .malformedPath(try Dropbox.FilesLookupErrorMalformedPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_found") { return .notFound(try Dropbox.FilesLookupErrorNotFound.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_file") { return .notFile(try Dropbox.FilesLookupErrorNotFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_folder") { return .notFolder(try Dropbox.FilesLookupErrorNotFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("restricted_content") { return .restrictedContent(try Dropbox.FilesLookupErrorRestrictedContent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unsupported_content_type") { return .unsupportedContentType(try Dropbox.FilesLookupErrorUnsupportedContentType.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("locked") { return .locked(try Dropbox.FilesLookupErrorLocked.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .malformedPath(let value): try Dropbox.FilesLookupErrorMalformedPath.coder.json(value)
                case .notFound(let value): try Dropbox.FilesLookupErrorNotFound.coder.json(value)
                case .notFile(let value): try Dropbox.FilesLookupErrorNotFile.coder.json(value)
                case .notFolder(let value): try Dropbox.FilesLookupErrorNotFolder.coder.json(value)
                case .restrictedContent(let value): try Dropbox.FilesLookupErrorRestrictedContent.coder.json(value)
                case .unsupportedContentType(let value): try Dropbox.FilesLookupErrorUnsupportedContentType.coder.json(value)
                case .locked(let value): try Dropbox.FilesLookupErrorLocked.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
