public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDownloadPolicyType: Hashable, Sendable, JSON.Coded {
        indirect case allow(Dropbox.TeamLogDownloadPolicyTypeAllow)
        indirect case disallow(Dropbox.TeamLogDownloadPolicyTypeDisallow)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDownloadPolicyType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("allow") { return .allow(try Dropbox.TeamLogDownloadPolicyTypeAllow.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disallow") { return .disallow(try Dropbox.TeamLogDownloadPolicyTypeDisallow.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .allow(let value): try Dropbox.TeamLogDownloadPolicyTypeAllow.coder.json(value)
                case .disallow(let value): try Dropbox.TeamLogDownloadPolicyTypeDisallow.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
