import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharingChangeLinkDefaultExpirationPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharingChangeLinkDefaultExpirationPolicy.Tag

        public init() {
            self.tag = .sharingChangeLinkDefaultExpirationPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharingChangeLinkDefaultExpirationPolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharingChangeLinkDefaultExpirationPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharingChangeLinkDefaultExpirationPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkDefaultExpirationPolicy = "sharing_change_link_default_expiration_policy"
    }
}
