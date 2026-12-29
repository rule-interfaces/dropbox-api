import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentRestoreInviteesDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentRestoreInviteesDetails.Tag
        public var invitees: [String]
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel

        public init(invitees: [String], sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.invitees = invitees
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.tag = .sharedContentRestoreInviteesDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentRestoreInviteesDetails.Tag, invitees: [String], sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.tag = tag
            self.invitees = invitees
            self.sharedContentAccessLevel = sharedContentAccessLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentRestoreInviteesDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentRestoreInviteesDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRestoreInviteesDetails = "shared_content_restore_invitees_details"
    }
}
