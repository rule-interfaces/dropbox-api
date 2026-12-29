import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamSharingWhitelistSubjectsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamSharingWhitelistSubjectsChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamSharingWhitelistSubjectsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamSharingWhitelistSubjectsChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamSharingWhitelistSubjectsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamSharingWhitelistSubjectsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSharingWhitelistSubjectsChanged = "team_sharing_whitelist_subjects_changed"
    }
}
