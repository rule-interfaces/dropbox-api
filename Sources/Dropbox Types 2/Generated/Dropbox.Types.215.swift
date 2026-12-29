import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAppPermissionsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAppPermissionsChanged.Tag

        public init() {
            self.tag = .appPermissionsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAppPermissionsChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAppPermissionsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAppPermissionsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appPermissionsChanged = "app_permissions_changed"
    }
}
