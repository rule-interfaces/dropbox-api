public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAddonLogInfo: Hashable, Sendable, JSON.Coded {
        public var addonName: String

        public init(addonName: String) {
            self.addonName = addonName
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogCertificate: Hashable, Sendable, JSON.Coded {
        public var expirationDate: String
        public var issueDate: String
        public var issuer: String
        public var serialNumber: String
        public var sha1Fingerprint: String
        public var subject: String
        public var commonName: String?

        public init(expirationDate: String, issueDate: String, issuer: String, serialNumber: String, sha1Fingerprint: String, subject: String, commonName: String? = nil) {
            self.expirationDate = expirationDate
            self.issueDate = issueDate
            self.issuer = issuer
            self.serialNumber = serialNumber
            self.sha1Fingerprint = sha1Fingerprint
            self.subject = subject
            self.commonName = commonName
        }
    }
}
