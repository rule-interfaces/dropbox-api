import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainVerificationRemoveDomainDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainVerificationRemoveDomainDetails.Tag
        public var domainNames: [String]

        public init(domainNames: [String]) {
            self.domainNames = domainNames
            self.tag = .domainVerificationRemoveDomainDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainVerificationRemoveDomainDetails.Tag, domainNames: [String]) {
            self.tag = tag
            self.domainNames = domainNames
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainVerificationRemoveDomainDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainVerificationRemoveDomainDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainVerificationRemoveDomainDetails = "domain_verification_remove_domain_details"
    }
}
