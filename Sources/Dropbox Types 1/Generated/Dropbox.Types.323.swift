import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAccountCaptureRelinquishAccountDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAccountCaptureRelinquishAccountDetails.Tag
        public var domainName: String

        public init(domainName: String) {
            self.domainName = domainName
            self.tag = .accountCaptureRelinquishAccountDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAccountCaptureRelinquishAccountDetails.Tag, domainName: String) {
            self.tag = tag
            self.domainName = domainName
        }
    }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureRelinquishAccountDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAccountCaptureRelinquishAccountDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureRelinquishAccountDetails = "account_capture_relinquish_account_details"
    }
}
