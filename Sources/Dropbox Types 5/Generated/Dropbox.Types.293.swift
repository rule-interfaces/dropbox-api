public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAiThirdPartySharingDropboxBasePolicy: Hashable, Sendable, JSON.Coded {
        indirect case adminsOnly(Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyAdminsOnly)
        indirect case `default`(Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDefault)
        indirect case disabled(Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDisabled)
        indirect case enabled(Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admins_only") { return .adminsOnly(try Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyAdminsOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminsOnly(let value): try Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyAdminsOnly.coder.json(value)
                case .`default`(let value): try Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
