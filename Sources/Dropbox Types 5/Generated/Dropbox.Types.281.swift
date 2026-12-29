public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDashPreviewOptOutStatus: Hashable, Sendable, JSON.Coded {
        indirect case optedIn(Dropbox.TeamLogDashPreviewOptOutStatusOptedIn)
        indirect case optedOut(Dropbox.TeamLogDashPreviewOptOutStatusOptedOut)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDashPreviewOptOutStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("opted_in") { return .optedIn(try Dropbox.TeamLogDashPreviewOptOutStatusOptedIn.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("opted_out") { return .optedOut(try Dropbox.TeamLogDashPreviewOptOutStatusOptedOut.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .optedIn(let value): try Dropbox.TeamLogDashPreviewOptOutStatusOptedIn.coder.json(value)
                case .optedOut(let value): try Dropbox.TeamLogDashPreviewOptOutStatusOptedOut.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
