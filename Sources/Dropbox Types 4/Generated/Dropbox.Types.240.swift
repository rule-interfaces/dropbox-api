import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamFolderSpaceLimitsChangeCapsType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeCapsType.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamFolderSpaceLimitsChangeCapsType
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeCapsType.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeCapsType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamFolderSpaceLimitsChangeCapsType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderSpaceLimitsChangeCapsType = "team_folder_space_limits_change_caps_type"
    }
}
