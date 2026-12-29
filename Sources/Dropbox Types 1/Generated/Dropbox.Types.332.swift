import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainVerificationAddDomainSuccessDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainVerificationAddDomainSuccessDetails.Tag
        public var domainNames: [String]
        public var verificationMethod: String?

        public init(domainNames: [String], verificationMethod: String? = nil) {
            self.domainNames = domainNames
            self.verificationMethod = verificationMethod
            self.tag = .domainVerificationAddDomainSuccessDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainVerificationAddDomainSuccessDetails.Tag, domainNames: [String], verificationMethod: String?) {
            self.tag = tag
            self.domainNames = domainNames
            self.verificationMethod = verificationMethod
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainVerificationAddDomainSuccessDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainVerificationAddDomainSuccessDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainVerificationAddDomainSuccessDetails = "domain_verification_add_domain_success_details"
    }
}
