public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesRelocationBatchV2Launch: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.FilesRelocationBatchV2LaunchAsyncJobId)
        indirect case complete(Dropbox.FilesRelocationBatchV2LaunchComplete)
        case other(JSON)
    }
}

extension Dropbox.FilesRelocationBatchV2Launch {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesRelocationBatchV2LaunchComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.FilesRelocationBatchV2LaunchAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.FilesRelocationBatchV2LaunchAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.FilesRelocationBatchV2LaunchComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
