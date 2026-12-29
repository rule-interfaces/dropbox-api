import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamFolderPermanentlyDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamFolderPermanentlyDelete.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamFolderPermanentlyDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamFolderPermanentlyDelete.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamFolderPermanentlyDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamFolderPermanentlyDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderPermanentlyDelete = "team_folder_permanently_delete"
    }
}
