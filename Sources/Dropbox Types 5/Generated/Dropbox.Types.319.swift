public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesUploadSessionLookupError: Hashable, Sendable, JSON.Coded {
        indirect case notFound(Dropbox.FilesUploadSessionLookupErrorNotFound)
        indirect case incorrectOffset(Dropbox.FilesUploadSessionLookupErrorIncorrectOffset)
        indirect case closed(Dropbox.FilesUploadSessionLookupErrorClosed)
        indirect case notClosed(Dropbox.FilesUploadSessionLookupErrorNotClosed)
        indirect case tooLarge(Dropbox.FilesUploadSessionLookupErrorTooLarge)
        indirect case concurrentSessionInvalidOffset(Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidOffset)
        indirect case concurrentSessionInvalidDataSize(Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidDataSize)
        indirect case payloadTooLarge(Dropbox.FilesUploadSessionLookupErrorPayloadTooLarge)
        case other(JSON)
    }
}

extension Dropbox.FilesUploadSessionLookupError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("incorrect_offset") { return .incorrectOffset(try Dropbox.FilesUploadSessionLookupErrorIncorrectOffset.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_found") { return .notFound(try Dropbox.FilesUploadSessionLookupErrorNotFound.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("closed") { return .closed(try Dropbox.FilesUploadSessionLookupErrorClosed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_closed") { return .notClosed(try Dropbox.FilesUploadSessionLookupErrorNotClosed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_large") { return .tooLarge(try Dropbox.FilesUploadSessionLookupErrorTooLarge.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("concurrent_session_invalid_offset") {
                    return .concurrentSessionInvalidOffset(try Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidOffset.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("concurrent_session_invalid_data_size") {
                    return .concurrentSessionInvalidDataSize(try Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidDataSize.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("payload_too_large") { return .payloadTooLarge(try Dropbox.FilesUploadSessionLookupErrorPayloadTooLarge.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .notFound(let value): try Dropbox.FilesUploadSessionLookupErrorNotFound.coder.json(value)
                case .incorrectOffset(let value): try Dropbox.FilesUploadSessionLookupErrorIncorrectOffset.coder.json(value)
                case .closed(let value): try Dropbox.FilesUploadSessionLookupErrorClosed.coder.json(value)
                case .notClosed(let value): try Dropbox.FilesUploadSessionLookupErrorNotClosed.coder.json(value)
                case .tooLarge(let value): try Dropbox.FilesUploadSessionLookupErrorTooLarge.coder.json(value)
                case .concurrentSessionInvalidOffset(let value): try Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidOffset.coder.json(value)
                case .concurrentSessionInvalidDataSize(let value): try Dropbox.FilesUploadSessionLookupErrorConcurrentSessionInvalidDataSize.coder.json(value)
                case .payloadTooLarge(let value): try Dropbox.FilesUploadSessionLookupErrorPayloadTooLarge.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
