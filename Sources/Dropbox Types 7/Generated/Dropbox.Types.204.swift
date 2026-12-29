import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentRestoreMemberDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentRestoreMemberDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.tag = .sharedContentRestoreMemberDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentRestoreMemberDetails.Tag, sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentRestoreMemberDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentRestoreMemberDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRestoreMemberDetails = "shared_content_restore_member_details"
    }
}
