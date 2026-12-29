import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPaperFolderTeamInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPaperFolderTeamInvite.Tag

        public init() {
            self.tag = .paperFolderTeamInvite
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPaperFolderTeamInvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPaperFolderTeamInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPaperFolderTeamInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperFolderTeamInvite = "paper_folder_team_invite"
    }
}
