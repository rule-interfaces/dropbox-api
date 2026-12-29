public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesUploadSessionFinishError: Hashable, Sendable, JSON.Coded {
        indirect case lookupFailed(Dropbox.FilesUploadSessionFinishErrorLookupFailed)
        indirect case path(Dropbox.FilesUploadSessionFinishErrorPath)
        indirect case propertiesError(Dropbox.FilesUploadSessionFinishErrorPropertiesError)
        indirect case tooManySharedFolderTargets(Dropbox.FilesUploadSessionFinishErrorTooManySharedFolderTargets)
        indirect case tooManyWriteOperations(Dropbox.FilesUploadSessionFinishErrorTooManyWriteOperations)
        indirect case concurrentSessionDataNotAllowed(Dropbox.FilesUploadSessionFinishErrorConcurrentSessionDataNotAllowed)
        indirect case concurrentSessionNotClosed(Dropbox.FilesUploadSessionFinishErrorConcurrentSessionNotClosed)
        indirect case concurrentSessionMissingData(Dropbox.FilesUploadSessionFinishErrorConcurrentSessionMissingData)
        indirect case payloadTooLarge(Dropbox.FilesUploadSessionFinishErrorPayloadTooLarge)
        indirect case contentHashMismatch(Dropbox.FilesUploadSessionFinishErrorContentHashMismatch)
        indirect case encryptionNotSupported(Dropbox.FilesUploadSessionFinishErrorEncryptionNotSupported)
        case other(JSON)
    }
}

extension Dropbox.FilesUploadSessionFinishError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("lookup_failed") { return .lookupFailed(try Dropbox.FilesUploadSessionFinishErrorLookupFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("path") { return .path(try Dropbox.FilesUploadSessionFinishErrorPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("properties_error") { return .propertiesError(try Dropbox.FilesUploadSessionFinishErrorPropertiesError.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("too_many_shared_folder_targets") {
                    return .tooManySharedFolderTargets(try Dropbox.FilesUploadSessionFinishErrorTooManySharedFolderTargets.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("too_many_write_operations") {
                    return .tooManyWriteOperations(try Dropbox.FilesUploadSessionFinishErrorTooManyWriteOperations.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("concurrent_session_data_not_allowed") {
                    return .concurrentSessionDataNotAllowed(try Dropbox.FilesUploadSessionFinishErrorConcurrentSessionDataNotAllowed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("concurrent_session_not_closed") {
                    return .concurrentSessionNotClosed(try Dropbox.FilesUploadSessionFinishErrorConcurrentSessionNotClosed.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("concurrent_session_missing_data") {
                    return .concurrentSessionMissingData(try Dropbox.FilesUploadSessionFinishErrorConcurrentSessionMissingData.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("payload_too_large") { return .payloadTooLarge(try Dropbox.FilesUploadSessionFinishErrorPayloadTooLarge.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("content_hash_mismatch") {
                    return .contentHashMismatch(try Dropbox.FilesUploadSessionFinishErrorContentHashMismatch.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("encryption_not_supported") {
                    return .encryptionNotSupported(try Dropbox.FilesUploadSessionFinishErrorEncryptionNotSupported.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .lookupFailed(let value): try Dropbox.FilesUploadSessionFinishErrorLookupFailed.coder.json(value)
                case .path(let value): try Dropbox.FilesUploadSessionFinishErrorPath.coder.json(value)
                case .propertiesError(let value): try Dropbox.FilesUploadSessionFinishErrorPropertiesError.coder.json(value)
                case .tooManySharedFolderTargets(let value): try Dropbox.FilesUploadSessionFinishErrorTooManySharedFolderTargets.coder.json(value)
                case .tooManyWriteOperations(let value): try Dropbox.FilesUploadSessionFinishErrorTooManyWriteOperations.coder.json(value)
                case .concurrentSessionDataNotAllowed(let value): try Dropbox.FilesUploadSessionFinishErrorConcurrentSessionDataNotAllowed.coder.json(value)
                case .concurrentSessionNotClosed(let value): try Dropbox.FilesUploadSessionFinishErrorConcurrentSessionNotClosed.coder.json(value)
                case .concurrentSessionMissingData(let value): try Dropbox.FilesUploadSessionFinishErrorConcurrentSessionMissingData.coder.json(value)
                case .payloadTooLarge(let value): try Dropbox.FilesUploadSessionFinishErrorPayloadTooLarge.coder.json(value)
                case .contentHashMismatch(let value): try Dropbox.FilesUploadSessionFinishErrorContentHashMismatch.coder.json(value)
                case .encryptionNotSupported(let value): try Dropbox.FilesUploadSessionFinishErrorEncryptionNotSupported.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
