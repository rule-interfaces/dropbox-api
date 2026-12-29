import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPasskeyRemoveDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPasskeyRemoveDetails.Tag

        public init() {
            self.tag = .passkeyRemoveDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPasskeyRemoveDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsPasskeyRemoveDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPasskeyRemoveDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkeyRemoveDetails = "passkey_remove_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTfaAddBackupPhoneDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTfaAddBackupPhoneDetails.Tag

        public init() {
            self.tag = .tfaAddBackupPhoneDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTfaAddBackupPhoneDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTfaAddBackupPhoneDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTfaAddBackupPhoneDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaAddBackupPhoneDetails = "tfa_add_backup_phone_details"
    }
}
