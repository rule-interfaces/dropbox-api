import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamFolderRename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamFolderRename.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamFolderRename
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamFolderRename.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamFolderRename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamFolderRename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderRename = "team_folder_rename"
    }
}
