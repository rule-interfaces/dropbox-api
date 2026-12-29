import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentChangeInviteeRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentChangeInviteeRole.Tag

        public init() {
            self.tag = .sharedContentChangeInviteeRole
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentChangeInviteeRole.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeInviteeRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeInviteeRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeInviteeRole = "shared_content_change_invitee_role"
    }
}
