import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentRemoveInvitees: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentRemoveInvitees.Tag

        public init() {
            self.tag = .sharedContentRemoveInvitees
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentRemoveInvitees.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentRemoveInvitees.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentRemoveInvitees {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveInvitees = "shared_content_remove_invitees"
    }
}
