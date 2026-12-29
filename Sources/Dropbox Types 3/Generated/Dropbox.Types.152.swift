import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfAllowNonMembersToViewSharedLinks: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfAllowNonMembersToViewSharedLinks.Tag

        public init() {
            self.tag = .sfAllowNonMembersToViewSharedLinks
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfAllowNonMembersToViewSharedLinks.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfAllowNonMembersToViewSharedLinks.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfAllowNonMembersToViewSharedLinks {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfAllowNonMembersToViewSharedLinks = "sf_allow_non_members_to_view_shared_links"
    }
}
