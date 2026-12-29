public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON

extension Dropbox {
    public enum SharingShareFolderJobStatus: Hashable, Sendable, JSON.Coded {
        indirect case inProgress(Dropbox.SharingShareFolderJobStatusInProgress)
        indirect case complete(Dropbox.SharingShareFolderJobStatusComplete)
        indirect case failed(Dropbox.SharingShareFolderJobStatusFailed)
        case other(JSON)
    }
}

extension Dropbox.SharingShareFolderJobStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("complete") { return .complete(try Dropbox.SharingShareFolderJobStatusComplete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("failed") { return .failed(try Dropbox.SharingShareFolderJobStatusFailed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("in_progress") { return .inProgress(try Dropbox.SharingShareFolderJobStatusInProgress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inProgress(let value): try Dropbox.SharingShareFolderJobStatusInProgress.coder.json(value)
                case .complete(let value): try Dropbox.SharingShareFolderJobStatusComplete.coder.json(value)
                case .failed(let value): try Dropbox.SharingShareFolderJobStatusFailed.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
