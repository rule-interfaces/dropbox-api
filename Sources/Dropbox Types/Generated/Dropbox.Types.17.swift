public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingJobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.SharingJobStatusInProgress)
        indirect case complete(Dropbox.SharingJobStatusComplete)
        indirect case failed(Dropbox.SharingJobStatusFailed)
        case other(JSON)
    }
}

extension Dropbox.SharingJobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("failed") { return .failed(try Dropbox.SharingJobStatusFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.SharingJobStatusInProgress.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.SharingJobStatusComplete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.SharingJobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.SharingJobStatusComplete.coder.json(value)
                case .failed(let value): try Dropbox.SharingJobStatusFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
