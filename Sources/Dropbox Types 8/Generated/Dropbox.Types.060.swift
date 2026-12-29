public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesGetThumbnailBatchResultEntry: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.FilesGetThumbnailBatchResultEntrySuccess)
        indirect case failure(Dropbox.FilesGetThumbnailBatchResultEntryFailure)
        case other(JSON)
    }
}

extension Dropbox.FilesGetThumbnailBatchResultEntry {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.FilesGetThumbnailBatchResultEntrySuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failure") { return .failure(try Dropbox.FilesGetThumbnailBatchResultEntryFailure.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.FilesGetThumbnailBatchResultEntrySuccess.coder.json(value)
                case .failure(let value): try Dropbox.FilesGetThumbnailBatchResultEntryFailure.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
