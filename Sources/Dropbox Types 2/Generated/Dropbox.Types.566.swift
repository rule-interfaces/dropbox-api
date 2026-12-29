import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaRemoveBackupPhoneDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaRemoveBackupPhoneDetails.Tag

        public init() {
            self.tag = .tfaRemoveBackupPhoneDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaRemoveBackupPhoneDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaRemoveBackupPhoneDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaRemoveBackupPhoneDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaRemoveBackupPhoneDetails = "tfa_remove_backup_phone_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaRemoveSecurityKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaRemoveSecurityKeyDetails.Tag

        public init() {
            self.tag = .tfaRemoveSecurityKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaRemoveSecurityKeyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaRemoveSecurityKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaRemoveSecurityKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaRemoveSecurityKeyDetails = "tfa_remove_security_key_details"
    }
}
