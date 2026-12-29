import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeProtectCustomDataTypeEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeProtectCustomDataTypeEnabled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .protectCustomDataTypeEnabled
        }

        private init(tag: Dropbox.TeamLogEventTypeProtectCustomDataTypeEnabled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeProtectCustomDataTypeEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeProtectCustomDataTypeEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeEnabled = "protect_custom_data_type_enabled"
    }
}
