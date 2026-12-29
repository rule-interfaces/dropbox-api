import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectCustomDataTypeCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectCustomDataTypeCreated.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectCustomDataTypeCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectCustomDataTypeCreated.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectCustomDataTypeCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectCustomDataTypeCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeCreated = "protect_custom_data_type_created"
    }
}
