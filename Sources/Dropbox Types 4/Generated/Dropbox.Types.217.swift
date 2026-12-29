import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignSignatureRequestDeclined: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignSignatureRequestDeclined.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signSignatureRequestDeclined
        }

        private init(tag: Dropbox.TeamLogEventTypeSignSignatureRequestDeclined.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestDeclined.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestDeclined {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestDeclined = "sign_signature_request_declined"
    }
}
