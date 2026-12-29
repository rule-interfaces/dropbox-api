public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesUploadSessionAppendBatchResultEntry: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.FilesUploadSessionAppendBatchResultEntrySuccess)
        indirect case failure(Dropbox.FilesUploadSessionAppendBatchResultEntryFailure)
        case other(JSON)
    }
}

extension Dropbox.FilesUploadSessionAppendBatchResultEntry {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("failure") { return .failure(try Dropbox.FilesUploadSessionAppendBatchResultEntryFailure.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.FilesUploadSessionAppendBatchResultEntrySuccess.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.FilesUploadSessionAppendBatchResultEntrySuccess.coder.json(value)
                case .failure(let value): try Dropbox.FilesUploadSessionAppendBatchResultEntryFailure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
