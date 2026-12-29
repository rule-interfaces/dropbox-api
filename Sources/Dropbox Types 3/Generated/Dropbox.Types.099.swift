import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectCustomDataTypeCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeCreated.Tag

        public init() {
            self.tag = .protectCustomDataTypeCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeCreated = "protect_custom_data_type_created"
    }
}
