import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainVerificationRemoveDomain: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainVerificationRemoveDomain.Tag

        public init() {
            self.tag = .domainVerificationRemoveDomain
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainVerificationRemoveDomain.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainVerificationRemoveDomain.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainVerificationRemoveDomain {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainVerificationRemoveDomain = "domain_verification_remove_domain"
    }
}
