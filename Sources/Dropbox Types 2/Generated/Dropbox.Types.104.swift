import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEnabledDomainInvites: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEnabledDomainInvites.Tag

        public init() {
            self.tag = .enabledDomainInvites
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEnabledDomainInvites.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEnabledDomainInvites.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEnabledDomainInvites {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabledDomainInvites = "enabled_domain_invites"
    }
}
