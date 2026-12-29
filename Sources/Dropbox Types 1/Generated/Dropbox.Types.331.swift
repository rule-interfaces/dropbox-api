import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainVerificationAddDomainFailDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainVerificationAddDomainFailDetails.Tag
        public var domainName: String
        public var verificationMethod: String?

        public init(domainName: String, verificationMethod: String? = nil) {
            self.domainName = domainName
            self.verificationMethod = verificationMethod
            self.tag = .domainVerificationAddDomainFailDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainVerificationAddDomainFailDetails.Tag, domainName: String, verificationMethod: String?) {
            self.tag = tag
            self.domainName = domainName
            self.verificationMethod = verificationMethod
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainVerificationAddDomainFailDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainVerificationAddDomainFailDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainVerificationAddDomainFailDetails = "domain_verification_add_domain_fail_details"
    }
}
