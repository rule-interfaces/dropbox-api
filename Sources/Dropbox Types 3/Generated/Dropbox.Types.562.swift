import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashExternalSharingPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashExternalSharingPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashExternalSharingPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeDashExternalSharingPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashExternalSharingPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashExternalSharingPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashExternalSharingPolicyChanged = "dash_external_sharing_policy_changed"
    }
}
