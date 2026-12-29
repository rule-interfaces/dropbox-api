import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamFolderDowngrade: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamFolderDowngrade.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamFolderDowngrade
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamFolderDowngrade.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamFolderDowngrade.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamFolderDowngrade {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderDowngrade = "team_folder_downgrade"
    }
}
