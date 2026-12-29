import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentClaimInvitation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentClaimInvitation.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentClaimInvitation
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentClaimInvitation.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentClaimInvitation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentClaimInvitation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentClaimInvitation = "shared_content_claim_invitation"
    }
}
