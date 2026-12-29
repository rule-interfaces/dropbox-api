import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignSignatureRequestCanceled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignSignatureRequestCanceled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signSignatureRequestCanceled
        }

        private init(tag: Dropbox.TeamLogEventTypeSignSignatureRequestCanceled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestCanceled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestCanceled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestCanceled = "sign_signature_request_canceled"
    }
}
