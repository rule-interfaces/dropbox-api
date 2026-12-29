import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDisabledDomainInvitesDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDisabledDomainInvitesDetails.Tag

        public init() {
            self.tag = .disabledDomainInvitesDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDisabledDomainInvitesDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDisabledDomainInvitesDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDisabledDomainInvitesDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabledDomainInvitesDetails = "disabled_domain_invites_details"
    }
}
