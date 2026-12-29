import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentAddInvitees: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentAddInvitees.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentAddInvitees
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentAddInvitees.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentAddInvitees.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentAddInvitees {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentAddInvitees = "shared_content_add_invitees"
    }
}
