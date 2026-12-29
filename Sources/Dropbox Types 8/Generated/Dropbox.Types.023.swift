public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingShareFolderLaunch: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.SharingShareFolderLaunchAsyncJobId)
        indirect case complete(Dropbox.SharingShareFolderLaunchComplete)
        case other(JSON)
    }
}

extension Dropbox.SharingShareFolderLaunch {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.SharingShareFolderLaunchComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.SharingShareFolderLaunchAsyncJobId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.SharingShareFolderLaunchAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.SharingShareFolderLaunchComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
