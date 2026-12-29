import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedLinkDefaultPermissionsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedLinkDefaultPermissionsPolicyChanged.Tag

        public init() {
            self.tag = .sharedLinkDefaultPermissionsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedLinkDefaultPermissionsPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkDefaultPermissionsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedLinkDefaultPermissionsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedLinkDefaultPermissionsPolicyChanged = "shared_link_default_permissions_policy_changed"
    }
}
