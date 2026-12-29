import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendForSignaturePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendForSignaturePolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendForSignaturePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeSendForSignaturePolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendForSignaturePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendForSignaturePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendForSignaturePolicyChanged = "send_for_signature_policy_changed"
    }
}
