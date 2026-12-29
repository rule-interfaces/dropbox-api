import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignSignatureRequestOpened: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestOpened.Tag

        public init() {
            self.tag = .signSignatureRequestOpened
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignSignatureRequestOpened.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestOpened.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignSignatureRequestOpened {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestOpened = "sign_signature_request_opened"
    }
}
