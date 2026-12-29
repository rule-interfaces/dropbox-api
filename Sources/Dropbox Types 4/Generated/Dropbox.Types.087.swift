import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectInternalDomainsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectInternalDomainsChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectInternalDomainsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectInternalDomainsChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectInternalDomainsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectInternalDomainsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectInternalDomainsChanged = "protect_internal_domains_changed"
    }
}
