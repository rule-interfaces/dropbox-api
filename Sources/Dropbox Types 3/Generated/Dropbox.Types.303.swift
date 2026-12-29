import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSendForSignaturePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSendForSignaturePolicyChanged.Tag

        public init() {
            self.tag = .sendForSignaturePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSendForSignaturePolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSendForSignaturePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSendForSignaturePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendForSignaturePolicyChanged = "send_for_signature_policy_changed"
    }
}
