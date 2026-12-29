import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGroupChangeManagementType: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGroupChangeManagementType.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .groupChangeManagementType
        }

        private init(tag: Dropbox.TeamLogEventTypeGroupChangeManagementType.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGroupChangeManagementType.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGroupChangeManagementType {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupChangeManagementType = "group_change_management_type"
    }
}
