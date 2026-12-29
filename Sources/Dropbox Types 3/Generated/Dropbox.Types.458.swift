import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEnabledDomainInvites: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEnabledDomainInvites.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .enabledDomainInvites
        }

        private init(tag: Dropbox.TeamLogEventTypeEnabledDomainInvites.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEnabledDomainInvites.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEnabledDomainInvites {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabledDomainInvites = "enabled_domain_invites"
    }
}
