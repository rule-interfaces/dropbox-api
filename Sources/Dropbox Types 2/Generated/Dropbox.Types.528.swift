import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignSignatureRequestSentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignSignatureRequestSentDetails.Tag
        public var fileName: String
        public var recipient: String

        public init(fileName: String, recipient: String) {
            self.fileName = fileName
            self.recipient = recipient
            self.tag = .signSignatureRequestSentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignSignatureRequestSentDetails.Tag, fileName: String, recipient: String) {
            self.tag = tag
            self.fileName = fileName
            self.recipient = recipient
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestSentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestSentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestSentDetails = "sign_signature_request_sent_details"
    }
}
