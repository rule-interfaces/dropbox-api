import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentAddInviteesDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentAddInviteesDetails.Tag
        public var invitees: [String]
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel

        public init(invitees: [String], sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.invitees = invitees
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.tag = .sharedContentAddInviteesDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentAddInviteesDetails.Tag, invitees: [String], sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.tag = tag
            self.invitees = invitees
            self.sharedContentAccessLevel = sharedContentAccessLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentAddInviteesDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentAddInviteesDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentAddInviteesDetails = "shared_content_add_invitees_details"
    }
}
