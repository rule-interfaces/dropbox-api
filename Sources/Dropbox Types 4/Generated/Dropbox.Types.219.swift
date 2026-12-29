import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignSignatureRequestReminderSent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignSignatureRequestReminderSent.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signSignatureRequestReminderSent
        }

        private init(tag: Dropbox.TeamLogEventTypeSignSignatureRequestReminderSent.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestReminderSent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestReminderSent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestReminderSent = "sign_signature_request_reminder_sent"
    }
}
