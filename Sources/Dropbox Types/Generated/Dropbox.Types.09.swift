public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesCreateFolderBatchJobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.FilesCreateFolderBatchJobStatusInProgress)
        indirect case complete(Dropbox.FilesCreateFolderBatchJobStatusComplete)
        indirect case failed(Dropbox.FilesCreateFolderBatchJobStatusFailed)
        case other(JSON)
    }
}

extension Dropbox.FilesCreateFolderBatchJobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesCreateFolderBatchJobStatusComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failed") { return .failed(try Dropbox.FilesCreateFolderBatchJobStatusFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.FilesCreateFolderBatchJobStatusInProgress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.FilesCreateFolderBatchJobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.FilesCreateFolderBatchJobStatusComplete.coder.json(value)
                case .failed(let value): try Dropbox.FilesCreateFolderBatchJobStatusFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
