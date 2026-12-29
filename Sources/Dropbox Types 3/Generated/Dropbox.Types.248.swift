import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignSignatureRequestCompleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestCompleted.Tag

        public init() {
            self.tag = .signSignatureRequestCompleted
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestCompleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestCompleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestCompleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestCompleted = "sign_signature_request_completed"
    }
}
