import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectCustomDataTypeModified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeModified.Tag

        public init() {
            self.tag = .protectCustomDataTypeModified
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeModified.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeModified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeModified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeModified = "protect_custom_data_type_modified"
    }
}
