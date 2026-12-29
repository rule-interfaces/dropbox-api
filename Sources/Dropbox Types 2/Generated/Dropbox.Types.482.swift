import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedContentRelinquishMembershipDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedContentRelinquishMembershipDetails.Tag

        public init() {
            self.tag = .sharedContentRelinquishMembershipDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedContentRelinquishMembershipDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedContentRelinquishMembershipDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedContentRelinquishMembershipDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRelinquishMembershipDetails = "shared_content_relinquish_membership_details"
    }
}
