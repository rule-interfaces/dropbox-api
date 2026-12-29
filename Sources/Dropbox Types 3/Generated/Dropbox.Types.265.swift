import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamFolderDowngrade: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamFolderDowngrade.Tag

        public init() {
            self.tag = .teamFolderDowngrade
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamFolderDowngrade.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderDowngrade.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamFolderDowngrade {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderDowngrade = "team_folder_downgrade"
    }
}
