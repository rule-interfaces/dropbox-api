public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamRevokeDeviceSessionError: Hashable, Sendable, JSON.Coded {
        indirect case deviceSessionNotFound(Dropbox.TeamRevokeDeviceSessionErrorDeviceSessionNotFound)
        indirect case memberNotFound(Dropbox.TeamRevokeDeviceSessionErrorMemberNotFound)
        case other(JSON)
    }
}

extension Dropbox.TeamRevokeDeviceSessionError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("device_session_not_found") {
                    return .deviceSessionNotFound(try Dropbox.TeamRevokeDeviceSessionErrorDeviceSessionNotFound.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("member_not_found") { return .memberNotFound(try Dropbox.TeamRevokeDeviceSessionErrorMemberNotFound.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .deviceSessionNotFound(let value): try Dropbox.TeamRevokeDeviceSessionErrorDeviceSessionNotFound.coder.json(value)
                case .memberNotFound(let value): try Dropbox.TeamRevokeDeviceSessionErrorMemberNotFound.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
