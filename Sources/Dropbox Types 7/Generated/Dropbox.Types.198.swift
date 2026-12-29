import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentChangeInviteeRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentChangeInviteeRoleDetails.Tag
        public var invitee: String
        public var newAccessLevel: Dropbox.SharingAccessLevel
        public var previousAccessLevel: Dropbox.SharingAccessLevel?

        public init(invitee: String, newAccessLevel: Dropbox.SharingAccessLevel, previousAccessLevel: Dropbox.SharingAccessLevel? = nil) {
            self.invitee = invitee
            self.newAccessLevel = newAccessLevel
            self.previousAccessLevel = previousAccessLevel
            self.tag = .sharedContentChangeInviteeRoleDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedContentChangeInviteeRoleDetails.Tag,
            invitee: String,
            newAccessLevel: Dropbox.SharingAccessLevel,
            previousAccessLevel: Dropbox.SharingAccessLevel?
        ) {
            self.tag = tag
            self.invitee = invitee
            self.newAccessLevel = newAccessLevel
            self.previousAccessLevel = previousAccessLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeInviteeRoleDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeInviteeRoleDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeInviteeRoleDetails = "shared_content_change_invitee_role_details"
    }
}
