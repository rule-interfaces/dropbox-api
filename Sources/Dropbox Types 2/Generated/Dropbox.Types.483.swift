import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentRemoveInviteesDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentRemoveInviteesDetails.Tag
        public var invitees: [String]

        public init(invitees: [String]) {
            self.invitees = invitees
            self.tag = .sharedContentRemoveInviteesDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentRemoveInviteesDetails.Tag, invitees: [String]) {
            self.tag = tag
            self.invitees = invitees
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentRemoveInviteesDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentRemoveInviteesDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveInviteesDetails = "shared_content_remove_invitees_details"
    }
}
