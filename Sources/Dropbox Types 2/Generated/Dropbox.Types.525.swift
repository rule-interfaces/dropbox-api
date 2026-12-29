import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignSignatureRequestDeclinedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignSignatureRequestDeclinedDetails.Tag
        public var fileName: String
        public var recipient: String

        public init(fileName: String, recipient: String) {
            self.fileName = fileName
            self.recipient = recipient
            self.tag = .signSignatureRequestDeclinedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignSignatureRequestDeclinedDetails.Tag, fileName: String, recipient: String) {
            self.tag = tag
            self.fileName = fileName
            self.recipient = recipient
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestDeclinedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignSignatureRequestDeclinedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestDeclinedDetails = "sign_signature_request_declined_details"
    }
}
