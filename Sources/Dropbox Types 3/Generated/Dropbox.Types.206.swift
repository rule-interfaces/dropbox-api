import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkRemoveExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkRemoveExpiry.Tag

        public init() {
            self.tag = .sharedLinkRemoveExpiry
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkRemoveExpiry.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkRemoveExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkRemoveExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkRemoveExpiry = "shared_link_remove_expiry"
    }
}
