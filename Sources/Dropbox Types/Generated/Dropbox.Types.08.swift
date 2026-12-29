public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesCreateFolderBatchLaunch: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.FilesCreateFolderBatchLaunchAsyncJobId)
        indirect case complete(Dropbox.FilesCreateFolderBatchLaunchComplete)
        case other(JSON)
    }
}

extension Dropbox.FilesCreateFolderBatchLaunch {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.FilesCreateFolderBatchLaunchComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.FilesCreateFolderBatchLaunchAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.FilesCreateFolderBatchLaunchAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.FilesCreateFolderBatchLaunchComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
