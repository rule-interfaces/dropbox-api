import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDomainVerificationAddDomainFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDomainVerificationAddDomainFail.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .domainVerificationAddDomainFail
        }

        private init(tag: Dropbox.TeamLogEventTypeDomainVerificationAddDomainFail.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDomainVerificationAddDomainFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDomainVerificationAddDomainFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainVerificationAddDomainFail = "domain_verification_add_domain_fail"
    }
}
