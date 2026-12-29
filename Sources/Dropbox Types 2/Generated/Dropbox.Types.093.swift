import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAccountCaptureRelinquishAccount: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAccountCaptureRelinquishAccount.Tag

        public init() {
            self.tag = .accountCaptureRelinquishAccount
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAccountCaptureRelinquishAccount.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAccountCaptureRelinquishAccount.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAccountCaptureRelinquishAccount {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureRelinquishAccount = "account_capture_relinquish_account"
    }
}
