import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignSignatureRequestCanceled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestCanceled.Tag

        public init() {
            self.tag = .signSignatureRequestCanceled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestCanceled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestCanceled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestCanceled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestCanceled = "sign_signature_request_canceled"
    }
}
