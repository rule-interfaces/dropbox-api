import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignSignatureRequestCompleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignSignatureRequestCompleted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signSignatureRequestCompleted
        }

        private init(tag: Dropbox.TeamLogEventTypeSignSignatureRequestCompleted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestCompleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignSignatureRequestCompleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signSignatureRequestCompleted = "sign_signature_request_completed"
    }
}
