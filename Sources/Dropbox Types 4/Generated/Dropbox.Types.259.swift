import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendExternalSharingPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendExternalSharingPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendExternalSharingPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeSendExternalSharingPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendExternalSharingPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendExternalSharingPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendExternalSharingPolicyChanged = "send_external_sharing_policy_changed"
    }
}
