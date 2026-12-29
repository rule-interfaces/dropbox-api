import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAppBlockedByPermissions: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAppBlockedByPermissions.Tag

        public init() {
            self.tag = .appBlockedByPermissions
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAppBlockedByPermissions.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAppBlockedByPermissions.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAppBlockedByPermissions {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBlockedByPermissions = "app_blocked_by_permissions"
    }
}
