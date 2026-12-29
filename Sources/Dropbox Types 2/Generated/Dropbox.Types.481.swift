import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentClaimInvitationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentClaimInvitationDetails.Tag
        public var sharedContentLink: String?

        public init(sharedContentLink: String? = nil) {
            self.sharedContentLink = sharedContentLink
            self.tag = .sharedContentClaimInvitationDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentClaimInvitationDetails.Tag, sharedContentLink: String?) {
            self.tag = tag
            self.sharedContentLink = sharedContentLink
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentClaimInvitationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentClaimInvitationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentClaimInvitationDetails = "shared_content_claim_invitation_details"
    }
}
