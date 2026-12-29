import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectCustomDataTypeDisabledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeDisabledDetails.Tag
        public var customDataTypeId: String
        public var name: String

        public init(customDataTypeId: String, name: String) {
            self.customDataTypeId = customDataTypeId
            self.name = name
            self.tag = .protectCustomDataTypeDisabledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeDisabledDetails.Tag, customDataTypeId: String, name: String) {
            self.tag = tag
            self.customDataTypeId = customDataTypeId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeDisabledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeDisabledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeDisabledDetails = "protect_custom_data_type_disabled_details"
    }
}
