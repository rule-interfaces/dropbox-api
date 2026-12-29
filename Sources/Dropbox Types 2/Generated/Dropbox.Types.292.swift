import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEnabledDomainInvitesDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEnabledDomainInvitesDetails.Tag

        public init() {
            self.tag = .enabledDomainInvitesDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEnabledDomainInvitesDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEnabledDomainInvitesDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEnabledDomainInvitesDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabledDomainInvitesDetails = "enabled_domain_invites_details"
    }
}
