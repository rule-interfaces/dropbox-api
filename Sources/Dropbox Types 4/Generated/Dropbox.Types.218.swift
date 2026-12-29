import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignSignatureRequestOpened: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignSignatureRequestOpened.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signSignatureRequestOpened
        }

        private init(tag: Dropbox.TeamLogEventTypeSignSignatureRequestOpened.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestOpened.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestOpened {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestOpened = "sign_signature_request_opened"
    }
}
