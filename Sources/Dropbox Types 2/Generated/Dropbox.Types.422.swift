import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectCustomDataTypeEnabledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeEnabledDetails.Tag
        public var customDataTypeId: String
        public var name: String

        public init(customDataTypeId: String, name: String) {
            self.customDataTypeId = customDataTypeId
            self.name = name
            self.tag = .protectCustomDataTypeEnabledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeEnabledDetails.Tag, customDataTypeId: String, name: String) {
            self.tag = tag
            self.customDataTypeId = customDataTypeId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeEnabledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeEnabledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeEnabledDetails = "protect_custom_data_type_enabled_details"
    }
}
