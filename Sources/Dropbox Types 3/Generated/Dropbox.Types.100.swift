import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectCustomDataTypeDeleted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDeleted.Tag

        public init() {
            self.tag = .protectCustomDataTypeDeleted
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDeleted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDeleted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDeleted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeDeleted = "protect_custom_data_type_deleted"
    }
}
