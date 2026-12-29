import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentRestoreInvitees: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentRestoreInvitees.Tag

        public init() {
            self.tag = .sharedContentRestoreInvitees
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentRestoreInvitees.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentRestoreInvitees.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentRestoreInvitees {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRestoreInvitees = "shared_content_restore_invitees"
    }
}
