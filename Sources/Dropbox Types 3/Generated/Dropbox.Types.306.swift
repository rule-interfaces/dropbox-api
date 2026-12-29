import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharingChangeLinkAllowChangeExpirationPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharingChangeLinkAllowChangeExpirationPolicy.Tag

        public init() {
            self.tag = .sharingChangeLinkAllowChangeExpirationPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharingChangeLinkAllowChangeExpirationPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharingChangeLinkAllowChangeExpirationPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharingChangeLinkAllowChangeExpirationPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkAllowChangeExpirationPolicy = "sharing_change_link_allow_change_expiration_policy"
    }
}
