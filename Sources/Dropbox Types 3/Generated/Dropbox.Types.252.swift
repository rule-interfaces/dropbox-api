import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignSignatureRequestSent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestSent.Tag

        public init() {
            self.tag = .signSignatureRequestSent
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestSent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestSent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestSent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestSent = "sign_signature_request_sent"
    }
}
