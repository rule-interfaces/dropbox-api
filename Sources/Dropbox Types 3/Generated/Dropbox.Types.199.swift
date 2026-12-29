import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkAddExpiry: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkAddExpiry.Tag

        public init() {
            self.tag = .sharedLinkAddExpiry
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkAddExpiry.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkAddExpiry.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkAddExpiry {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkAddExpiry = "shared_link_add_expiry"
    }
}
