public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesUploadSessionAppendBatchEntryError: Hashable, Sendable, JSON.Coded {
        indirect case notFound(Dropbox.FilesUploadSessionAppendBatchEntryErrorNotFound)
        indirect case incorrectOffset(Dropbox.FilesUploadSessionAppendBatchEntryErrorIncorrectOffset)
        indirect case closed(Dropbox.FilesUploadSessionAppendBatchEntryErrorClosed)
        indirect case tooLarge(Dropbox.FilesUploadSessionAppendBatchEntryErrorTooLarge)
        indirect case concurrentSessionInvalidOffset(Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidOffset)
        indirect case concurrentSessionInvalidDataSize(Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidDataSize)
        case other(JSON)
    }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("incorrect_offset") { return .incorrectOffset(try Dropbox.FilesUploadSessionAppendBatchEntryErrorIncorrectOffset.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_found") { return .notFound(try Dropbox.FilesUploadSessionAppendBatchEntryErrorNotFound.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("closed") { return .closed(try Dropbox.FilesUploadSessionAppendBatchEntryErrorClosed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_large") { return .tooLarge(try Dropbox.FilesUploadSessionAppendBatchEntryErrorTooLarge.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("concurrent_session_invalid_offset") {
                    return .concurrentSessionInvalidOffset(try Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidOffset.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("concurrent_session_invalid_data_size") {
                    return .concurrentSessionInvalidDataSize(try Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidDataSize.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .notFound(let value): try Dropbox.FilesUploadSessionAppendBatchEntryErrorNotFound.coder.json(value)
                case .incorrectOffset(let value): try Dropbox.FilesUploadSessionAppendBatchEntryErrorIncorrectOffset.coder.json(value)
                case .closed(let value): try Dropbox.FilesUploadSessionAppendBatchEntryErrorClosed.coder.json(value)
                case .tooLarge(let value): try Dropbox.FilesUploadSessionAppendBatchEntryErrorTooLarge.coder.json(value)
                case .concurrentSessionInvalidOffset(let value): try Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidOffset.coder.json(value)
                case .concurrentSessionInvalidDataSize(let value): try Dropbox.FilesUploadSessionAppendBatchEntryErrorConcurrentSessionInvalidDataSize.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
