import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectCustomDataTypeModified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectCustomDataTypeModified.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectCustomDataTypeModified
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectCustomDataTypeModified.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectCustomDataTypeModified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectCustomDataTypeModified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeModified = "protect_custom_data_type_modified"
    }
}
