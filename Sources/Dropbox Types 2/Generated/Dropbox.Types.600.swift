import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAppPermissionsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAppPermissionsChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .appPermissionsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeAppPermissionsChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAppPermissionsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAppPermissionsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appPermissionsChanged = "app_permissions_changed"
    }
}
