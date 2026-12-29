import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamSharingWhitelistSubjectsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamSharingWhitelistSubjectsChanged.Tag

        public init() {
            self.tag = .teamSharingWhitelistSubjectsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamSharingWhitelistSubjectsChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamSharingWhitelistSubjectsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamSharingWhitelistSubjectsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamSharingWhitelistSubjectsChanged = "team_sharing_whitelist_subjects_changed"
    }
}
