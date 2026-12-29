public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesUploadSessionFinishBatchLaunch: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.FilesUploadSessionFinishBatchLaunchAsyncJobId)
        indirect case complete(Dropbox.FilesUploadSessionFinishBatchLaunchComplete)
        case other(JSON)
    }
}

extension Dropbox.FilesUploadSessionFinishBatchLaunch {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesUploadSessionFinishBatchLaunchComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.FilesUploadSessionFinishBatchLaunchAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.FilesUploadSessionFinishBatchLaunchAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.FilesUploadSessionFinishBatchLaunchComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
