import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentAddMemberDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentAddMemberDetails.Tag
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel

        public init(sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.tag = .sharedContentAddMemberDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentAddMemberDetails.Tag, sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.tag = tag
            self.sharedContentAccessLevel = sharedContentAccessLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentAddMemberDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentAddMemberDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentAddMemberDetails = "shared_content_add_member_details"
    }
}
