import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainVerificationAddDomainSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainSuccess.Tag

        public init() {
            self.tag = .domainVerificationAddDomainSuccess
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainVerificationAddDomainSuccess = "domain_verification_add_domain_success"
    }
}
