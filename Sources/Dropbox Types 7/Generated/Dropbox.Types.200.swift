import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentChangeMemberRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentChangeMemberRoleDetails.Tag
        public var newAccessLevel: Dropbox.SharingAccessLevel
        public var previousAccessLevel: Dropbox.SharingAccessLevel?

        public init(newAccessLevel: Dropbox.SharingAccessLevel, previousAccessLevel: Dropbox.SharingAccessLevel? = nil) {
            self.newAccessLevel = newAccessLevel
            self.previousAccessLevel = previousAccessLevel
            self.tag = .sharedContentChangeMemberRoleDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentChangeMemberRoleDetails.Tag, newAccessLevel: Dropbox.SharingAccessLevel, previousAccessLevel: Dropbox.SharingAccessLevel?) {
            self.tag = tag
            self.newAccessLevel = newAccessLevel
            self.previousAccessLevel = previousAccessLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeMemberRoleDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentChangeMemberRoleDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeMemberRoleDetails = "shared_content_change_member_role_details"
    }
}
