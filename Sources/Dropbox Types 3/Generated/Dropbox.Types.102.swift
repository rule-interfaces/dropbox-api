import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectCustomDataTypeEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeEnabled.Tag

        public init() {
            self.tag = .protectCustomDataTypeEnabled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeEnabled = "protect_custom_data_type_enabled"
    }
}
