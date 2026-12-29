import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignSignatureRequestReminderSentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignSignatureRequestReminderSentDetails.Tag
        public var fileName: String
        public var recipient: String

        public init(fileName: String, recipient: String) {
            self.fileName = fileName
            self.recipient = recipient
            self.tag = .signSignatureRequestReminderSentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignSignatureRequestReminderSentDetails.Tag, fileName: String, recipient: String) {
            self.tag = tag
            self.fileName = fileName
            self.recipient = recipient
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestReminderSentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestReminderSentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestReminderSentDetails = "sign_signature_request_reminder_sent_details"
    }
}
