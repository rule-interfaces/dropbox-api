import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAccountCaptureMigrateAccountDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAccountCaptureMigrateAccountDetails.Tag
        public var domainName: String

        public init(domainName: String) {
            self.domainName = domainName
            self.tag = .accountCaptureMigrateAccountDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAccountCaptureMigrateAccountDetails.Tag, domainName: String) {
            self.tag = tag
            self.domainName = domainName
        }
    }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureMigrateAccountDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureMigrateAccountDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureMigrateAccountDetails = "account_capture_migrate_account_details"
    }
}
