public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesSaveUrlError: Hashable, Sendable, JSON.Coded {
        indirect case path(Dropbox.FilesSaveUrlErrorPath)
        indirect case downloadFailed(Dropbox.FilesSaveUrlErrorDownloadFailed)
        indirect case invalidUrl(Dropbox.FilesSaveUrlErrorInvalidUrl)
        indirect case notFound(Dropbox.FilesSaveUrlErrorNotFound)
        case other(JSON)
    }
}

extension Dropbox.FilesSaveUrlError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("path") { return .path(try Dropbox.FilesSaveUrlErrorPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("download_failed") { return .downloadFailed(try Dropbox.FilesSaveUrlErrorDownloadFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid_url") { return .invalidUrl(try Dropbox.FilesSaveUrlErrorInvalidUrl.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_found") { return .notFound(try Dropbox.FilesSaveUrlErrorNotFound.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .path(let value): try Dropbox.FilesSaveUrlErrorPath.coder.json(value)
                case .downloadFailed(let value): try Dropbox.FilesSaveUrlErrorDownloadFailed.coder.json(value)
                case .invalidUrl(let value): try Dropbox.FilesSaveUrlErrorInvalidUrl.coder.json(value)
                case .notFound(let value): try Dropbox.FilesSaveUrlErrorNotFound.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
