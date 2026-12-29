import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDomainVerificationAddDomainSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDomainVerificationAddDomainSuccess.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .domainVerificationAddDomainSuccess
        }

        private init(tag: Dropbox.TeamLogEventTypeDomainVerificationAddDomainSuccess.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDomainVerificationAddDomainSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDomainVerificationAddDomainSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainVerificationAddDomainSuccess = "domain_verification_add_domain_success"
    }
}
