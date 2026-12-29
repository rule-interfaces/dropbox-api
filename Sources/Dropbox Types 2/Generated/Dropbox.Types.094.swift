import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDisabledDomainInvites: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDisabledDomainInvites.Tag

        public init() {
            self.tag = .disabledDomainInvites
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDisabledDomainInvites.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDisabledDomainInvites.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDisabledDomainInvites {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabledDomainInvites = "disabled_domain_invites"
    }
}
