import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentAddLinkExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentAddLinkExpiry.Tag

        public init() {
            self.tag = .sharedContentAddLinkExpiry
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentAddLinkExpiry.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentAddLinkExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentAddLinkExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentAddLinkExpiry = "shared_content_add_link_expiry"
    }
}
