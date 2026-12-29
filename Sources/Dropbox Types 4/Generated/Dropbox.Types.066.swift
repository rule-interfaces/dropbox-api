import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePaperFolderTeamInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePaperFolderTeamInvite.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .paperFolderTeamInvite
        }

        private init(tag: Dropbox.TeamLogEventTypePaperFolderTeamInvite.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePaperFolderTeamInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePaperFolderTeamInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperFolderTeamInvite = "paper_folder_team_invite"
    }
}
