import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEmailIngestReceiveFileDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEmailIngestReceiveFileDetails.Tag
        public var attachmentNames: [String]
        public var inboxName: String
        public var fromEmail: String?
        public var fromName: String?
        public var subject: String?

        public init(attachmentNames: [String], inboxName: String, fromEmail: String? = nil, fromName: String? = nil, subject: String? = nil) {
            self.attachmentNames = attachmentNames
            self.inboxName = inboxName
            self.fromEmail = fromEmail
            self.fromName = fromName
            self.subject = subject
            self.tag = .emailIngestReceiveFileDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEmailIngestReceiveFileDetails.Tag, attachmentNames: [String], inboxName: String, fromEmail: String?, fromName: String?, subject: String?) {
            self.tag = tag
            self.attachmentNames = attachmentNames
            self.inboxName = inboxName
            self.fromEmail = fromEmail
            self.fromName = fromName
            self.subject = subject
        }
    }
}

extension Dropbox.TeamLogEventDetailsEmailIngestReceiveFileDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEmailIngestReceiveFileDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailIngestReceiveFileDetails = "email_ingest_receive_file_details"
    }
}
