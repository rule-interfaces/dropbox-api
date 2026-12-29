import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentRemoveMemberDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentRemoveMemberDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel?

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel? = nil) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.tag = .sharedContentRemoveMemberDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentRemoveMemberDetails.Tag, sharedContentAccessLevel: Dropbox.SharingAccessLevel?) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentRemoveMemberDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentRemoveMemberDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveMemberDetails = "shared_content_remove_member_details"
    }
}
