public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON

extension Dropbox {
    public enum FilesRelocationBatchJobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.FilesRelocationBatchJobStatusInProgress)
        indirect case complete(Dropbox.FilesRelocationBatchJobStatusComplete)
        indirect case failed(Dropbox.FilesRelocationBatchJobStatusFailed)
        case other(JSON)
    }
}

extension Dropbox.FilesRelocationBatchJobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesRelocationBatchJobStatusComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failed") { return .failed(try Dropbox.FilesRelocationBatchJobStatusFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.FilesRelocationBatchJobStatusInProgress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.FilesRelocationBatchJobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.FilesRelocationBatchJobStatusComplete.coder.json(value)
                case .failed(let value): try Dropbox.FilesRelocationBatchJobStatusFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
