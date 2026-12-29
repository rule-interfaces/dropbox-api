import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectCustomDataTypeDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDisabled.Tag

        public init() {
            self.tag = .protectCustomDataTypeDisabled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectCustomDataTypeDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeDisabled = "protect_custom_data_type_disabled"
    }
}
