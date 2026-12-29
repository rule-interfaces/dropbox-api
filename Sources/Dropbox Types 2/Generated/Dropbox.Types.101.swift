import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainVerificationAddDomainFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainFail.Tag

        public init() {
            self.tag = .domainVerificationAddDomainFail
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainFail.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainVerificationAddDomainFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainVerificationAddDomainFail = "domain_verification_add_domain_fail"
    }
}
