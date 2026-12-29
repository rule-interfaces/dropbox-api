public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesDeleteBatchLaunch: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.FilesDeleteBatchLaunchAsyncJobId)
        indirect case complete(Dropbox.FilesDeleteBatchLaunchComplete)
        case other(JSON)
    }
}

extension Dropbox.FilesDeleteBatchLaunch {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesDeleteBatchLaunchComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.FilesDeleteBatchLaunchAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.FilesDeleteBatchLaunchAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.FilesDeleteBatchLaunchComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
