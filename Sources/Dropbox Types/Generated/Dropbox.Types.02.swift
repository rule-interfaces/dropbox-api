public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesUploadSessionFinishBatchJobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.FilesUploadSessionFinishBatchJobStatusInProgress)
        indirect case complete(Dropbox.FilesUploadSessionFinishBatchJobStatusComplete)
        case other(JSON)
    }
}

extension Dropbox.FilesUploadSessionFinishBatchJobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesUploadSessionFinishBatchJobStatusComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.FilesUploadSessionFinishBatchJobStatusInProgress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.FilesUploadSessionFinishBatchJobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.FilesUploadSessionFinishBatchJobStatusComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
