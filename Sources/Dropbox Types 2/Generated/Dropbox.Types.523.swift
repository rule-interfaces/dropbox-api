import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignSignatureRequestCanceledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignSignatureRequestCanceledDetails.Tag
        public var fileName: String
        public var recipient: String

        public init(fileName: String, recipient: String) {
            self.fileName = fileName
            self.recipient = recipient
            self.tag = .signSignatureRequestCanceledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignSignatureRequestCanceledDetails.Tag, fileName: String, recipient: String) {
            self.tag = tag
            self.fileName = fileName
            self.recipient = recipient
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestCanceledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestCanceledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestCanceledDetails = "sign_signature_request_canceled_details"
    }
}
