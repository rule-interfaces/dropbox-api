import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoAddCertDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoAddCertDetails.Tag
        public var certificateDetails: Dropbox.TeamLogCertificate

        public init(certificateDetails: Dropbox.TeamLogCertificate) {
            self.certificateDetails = certificateDetails
            self.tag = .ssoAddCertDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoAddCertDetails.Tag, certificateDetails: Dropbox.TeamLogCertificate) {
            self.tag = tag
            self.certificateDetails = certificateDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoAddCertDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoAddCertDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoAddCertDetails = "sso_add_cert_details"
    }
}
