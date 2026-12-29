public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogSmartSyncOptOutPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogSmartSyncOptOutPolicyDefault)
        indirect case optedOut(Dropbox.TeamLogSmartSyncOptOutPolicyOptedOut)
        case other(JSON)
    }
}

extension Dropbox.TeamLogSmartSyncOptOutPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogSmartSyncOptOutPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("opted_out") { return .optedOut(try Dropbox.TeamLogSmartSyncOptOutPolicyOptedOut.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogSmartSyncOptOutPolicyDefault.coder.json(value)
                case .optedOut(let value): try Dropbox.TeamLogSmartSyncOptOutPolicyOptedOut.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
