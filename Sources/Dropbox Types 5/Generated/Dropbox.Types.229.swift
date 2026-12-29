import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoChangeCertDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoChangeCertDetails.Tag
        public var newCertificateDetails: Dropbox.TeamLogCertificate
        public var previousCertificateDetails: Dropbox.TeamLogCertificate?

        public init(newCertificateDetails: Dropbox.TeamLogCertificate, previousCertificateDetails: Dropbox.TeamLogCertificate? = nil) {
            self.newCertificateDetails = newCertificateDetails
            self.previousCertificateDetails = previousCertificateDetails
            self.tag = .ssoChangeCertDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoChangeCertDetails.Tag, newCertificateDetails: Dropbox.TeamLogCertificate, previousCertificateDetails: Dropbox.TeamLogCertificate?) {
            self.tag = tag
            self.newCertificateDetails = newCertificateDetails
            self.previousCertificateDetails = previousCertificateDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoChangeCertDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoChangeCertDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeCertDetails = "sso_change_cert_details"
    }
}
