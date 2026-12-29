import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignSignatureRequestDeclined: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestDeclined.Tag

        public init() {
            self.tag = .signSignatureRequestDeclined
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestDeclined.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestDeclined.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestDeclined {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestDeclined = "sign_signature_request_declined"
    }
}
