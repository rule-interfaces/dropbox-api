import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAccountCaptureRelinquishAccount: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAccountCaptureRelinquishAccount.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .accountCaptureRelinquishAccount
        }

        private init(tag: Dropbox.TeamLogEventTypeAccountCaptureRelinquishAccount.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAccountCaptureRelinquishAccount.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAccountCaptureRelinquishAccount {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureRelinquishAccount = "account_capture_relinquish_account"
    }
}
