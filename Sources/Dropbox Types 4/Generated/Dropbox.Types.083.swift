import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectCustomDataTypeDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectCustomDataTypeDeleted.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectCustomDataTypeDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectCustomDataTypeDeleted.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectCustomDataTypeDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectCustomDataTypeDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeDeleted = "protect_custom_data_type_deleted"
    }
}
