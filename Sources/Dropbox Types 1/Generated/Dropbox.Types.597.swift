import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAlertRecipientsSettingTypeTeamAdmins: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAlertRecipientsSettingTypeTeamAdmins.Tag

        public init() {
            self.tag = .teamAdmins
        }

        private init(tag: Dropbox.TeamLogAlertRecipientsSettingTypeTeamAdmins.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAlertRecipientsSettingTypeTeamAdmins.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAlertRecipientsSettingTypeTeamAdmins {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAdmins = "team_admins"
    }
}
