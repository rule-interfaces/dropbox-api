import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentRestoreInvitees: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentRestoreInvitees.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentRestoreInvitees
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentRestoreInvitees.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentRestoreInvitees.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentRestoreInvitees {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRestoreInvitees = "shared_content_restore_invitees"
    }
}
