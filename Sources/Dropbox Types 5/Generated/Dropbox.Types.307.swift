public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDeviceUnlinkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case keep(Dropbox.TeamLogDeviceUnlinkPolicyKeep)
        indirect case remove(Dropbox.TeamLogDeviceUnlinkPolicyRemove)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDeviceUnlinkPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("keep") { return .keep(try Dropbox.TeamLogDeviceUnlinkPolicyKeep.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("remove") { return .remove(try Dropbox.TeamLogDeviceUnlinkPolicyRemove.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .keep(let value): try Dropbox.TeamLogDeviceUnlinkPolicyKeep.coder.json(value)
                case .remove(let value): try Dropbox.TeamLogDeviceUnlinkPolicyRemove.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
