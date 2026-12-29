public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesRelocationBatchV2JobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.FilesRelocationBatchV2JobStatusInProgress)
        indirect case complete(Dropbox.FilesRelocationBatchV2JobStatusComplete)
        case other(JSON)
    }
}

extension Dropbox.FilesRelocationBatchV2JobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesRelocationBatchV2JobStatusComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.FilesRelocationBatchV2JobStatusInProgress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.FilesRelocationBatchV2JobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.FilesRelocationBatchV2JobStatusComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
