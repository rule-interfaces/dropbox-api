import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgNoteAclTeamLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgNoteAclTeamLink.Tag

        public init() {
            self.tag = .noteAclTeamLink
        }

        private init(tag: Dropbox.TeamLogEventTypeArgNoteAclTeamLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgNoteAclTeamLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgNoteAclTeamLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteAclTeamLink = "note_acl_team_link"
    }
}
