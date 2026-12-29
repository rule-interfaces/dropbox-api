import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaAddSecurityKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaAddSecurityKeyDetails.Tag

        public init() {
            self.tag = .tfaAddSecurityKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaAddSecurityKeyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaAddSecurityKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaAddSecurityKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaAddSecurityKeyDetails = "tfa_add_security_key_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaChangeBackupPhoneDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaChangeBackupPhoneDetails.Tag

        public init() {
            self.tag = .tfaChangeBackupPhoneDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaChangeBackupPhoneDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaChangeBackupPhoneDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaChangeBackupPhoneDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaChangeBackupPhoneDetails = "tfa_change_backup_phone_details"
    }
}
