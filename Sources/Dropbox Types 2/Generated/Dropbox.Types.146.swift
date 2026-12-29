import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGroupChangeManagementType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGroupChangeManagementType.Tag

        public init() {
            self.tag = .groupChangeManagementType
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGroupChangeManagementType.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGroupChangeManagementType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGroupChangeManagementType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupChangeManagementType = "group_change_management_type"
    }
}
