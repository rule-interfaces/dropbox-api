import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentChangeLinkExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentChangeLinkExpiry.Tag

        public init() {
            self.tag = .sharedContentChangeLinkExpiry
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentChangeLinkExpiry.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeLinkExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeLinkExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeLinkExpiry = "shared_content_change_link_expiry"
    }
}
