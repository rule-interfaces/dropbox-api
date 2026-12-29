import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAppBlockedByPermissions: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAppBlockedByPermissions.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .appBlockedByPermissions
        }

        private init(tag: Dropbox.TeamLogEventTypeAppBlockedByPermissions.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAppBlockedByPermissions.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAppBlockedByPermissions {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appBlockedByPermissions = "app_blocked_by_permissions"
    }
}
