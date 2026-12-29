public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum AsyncCommonLaunchEmptyResult: Hashable, Sendable, JSON.Coded {
        indirect case asyncJobId(Dropbox.AsyncCommonLaunchEmptyResultAsyncJobId)
        indirect case complete(Dropbox.AsyncCommonLaunchEmptyResultComplete)
        case other(JSON)
    }
}

extension Dropbox.AsyncCommonLaunchEmptyResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("async_job_id") { return .asyncJobId(try Dropbox.AsyncCommonLaunchEmptyResultAsyncJobId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.AsyncCommonLaunchEmptyResultComplete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .asyncJobId(let value): try Dropbox.AsyncCommonLaunchEmptyResultAsyncJobId.coder.json(value)
                case .complete(let value): try Dropbox.AsyncCommonLaunchEmptyResultComplete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
