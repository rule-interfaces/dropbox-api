import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharingChangeLinkAllowChangeExpirationPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharingChangeLinkAllowChangeExpirationPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharingChangeLinkAllowChangeExpirationPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharingChangeLinkAllowChangeExpirationPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharingChangeLinkAllowChangeExpirationPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharingChangeLinkAllowChangeExpirationPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkAllowChangeExpirationPolicy = "sharing_change_link_allow_change_expiration_policy"
    }
}
