import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectInternalDomainsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectInternalDomainsChanged.Tag

        public init() {
            self.tag = .protectInternalDomainsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectInternalDomainsChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectInternalDomainsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectInternalDomainsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectInternalDomainsChanged = "protect_internal_domains_changed"
    }
}
