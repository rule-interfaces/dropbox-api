import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfAllowNonMembersToViewSharedLinks: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfAllowNonMembersToViewSharedLinks.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfAllowNonMembersToViewSharedLinks
        }

        private init(tag: Dropbox.TeamLogEventTypeSfAllowNonMembersToViewSharedLinks.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfAllowNonMembersToViewSharedLinks.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfAllowNonMembersToViewSharedLinks {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfAllowNonMembersToViewSharedLinks = "sf_allow_non_members_to_view_shared_links"
    }
}
