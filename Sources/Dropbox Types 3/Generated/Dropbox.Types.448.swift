import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDisabledDomainInvites: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDisabledDomainInvites.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .disabledDomainInvites
        }

        private init(tag: Dropbox.TeamLogEventTypeDisabledDomainInvites.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDisabledDomainInvites.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDisabledDomainInvites {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabledDomainInvites = "disabled_domain_invites"
    }
}
