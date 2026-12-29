import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedLinkDefaultPermissionsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedLinkDefaultPermissionsPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedLinkDefaultPermissionsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedLinkDefaultPermissionsPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedLinkDefaultPermissionsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedLinkDefaultPermissionsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkDefaultPermissionsPolicyChanged = "shared_link_default_permissions_policy_changed"
    }
}
