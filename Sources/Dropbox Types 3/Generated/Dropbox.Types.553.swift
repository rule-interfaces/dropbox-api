import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoteAclLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoteAclLink.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noteAclLink
        }

        private init(tag: Dropbox.TeamLogEventTypeNoteAclLink.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoteAclLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoteAclLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteAclLink = "note_acl_link"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeNoteAclTeamLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeNoteAclTeamLink.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .noteAclTeamLink
        }

        private init(tag: Dropbox.TeamLogEventTypeNoteAclTeamLink.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeNoteAclTeamLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeNoteAclTeamLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noteAclTeamLink = "note_acl_team_link"
    }
}
