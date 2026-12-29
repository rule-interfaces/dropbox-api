import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignExternalSharingPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignExternalSharingPolicyChanged.Tag

        public init() {
            self.tag = .signExternalSharingPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignExternalSharingPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignExternalSharingPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignExternalSharingPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signExternalSharingPolicyChanged = "sign_external_sharing_policy_changed"
    }
}
