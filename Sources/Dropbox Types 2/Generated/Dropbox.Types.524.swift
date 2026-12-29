import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignSignatureRequestCompletedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignSignatureRequestCompletedDetails.Tag
        public var fileName: String
        public var recipient: String

        public init(fileName: String, recipient: String) {
            self.fileName = fileName
            self.recipient = recipient
            self.tag = .signSignatureRequestCompletedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignSignatureRequestCompletedDetails.Tag, fileName: String, recipient: String) {
            self.tag = tag
            self.fileName = fileName
            self.recipient = recipient
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestCompletedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestCompletedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestCompletedDetails = "sign_signature_request_completed_details"
    }
}
