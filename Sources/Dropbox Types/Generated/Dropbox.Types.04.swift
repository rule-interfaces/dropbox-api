public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesRelocationBatchLaunch: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.FilesRelocationBatchLaunchAsyncJobId)
        indirect case complete(Dropbox.FilesRelocationBatchLaunchComplete)
        case other(JSON)
    }
}

extension Dropbox.FilesRelocationBatchLaunch {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesRelocationBatchLaunchComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.FilesRelocationBatchLaunchAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.FilesRelocationBatchLaunchAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.FilesRelocationBatchLaunchComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
