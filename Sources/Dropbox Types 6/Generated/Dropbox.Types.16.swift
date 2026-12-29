public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogExtendedVersionHistoryPolicy: Hashable, Sendable, JSON.Coded {
        indirect case explicitlyLimited(Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyLimited)
        indirect case explicitlyUnlimited(Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyUnlimited)
        indirect case implicitlyLimited(Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyLimited)
        indirect case implicitlyUnlimited(Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyUnlimited)
        case other(JSON)
    }
}

extension Dropbox.TeamLogExtendedVersionHistoryPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("explicitly_limited") {
                    return .explicitlyLimited(try Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyLimited.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("explicitly_unlimited") {
                    return .explicitlyUnlimited(try Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyUnlimited.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("implicitly_limited") {
                    return .implicitlyLimited(try Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyLimited.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("implicitly_unlimited") {
                    return .implicitlyUnlimited(try Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyUnlimited.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .explicitlyLimited(let value): try Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyLimited.coder.json(value)
                case .explicitlyUnlimited(let value): try Dropbox.TeamLogExtendedVersionHistoryPolicyExplicitlyUnlimited.coder.json(value)
                case .implicitlyLimited(let value): try Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyLimited.coder.json(value)
                case .implicitlyUnlimited(let value): try Dropbox.TeamLogExtendedVersionHistoryPolicyImplicitlyUnlimited.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
