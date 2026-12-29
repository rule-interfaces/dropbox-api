import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectCustomDataTypeCreatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeCreatedDetails.Tag
        public var customDataTypeId: String
        public var name: String

        public init(customDataTypeId: String, name: String) {
            self.customDataTypeId = customDataTypeId
            self.name = name
            self.tag = .protectCustomDataTypeCreatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeCreatedDetails.Tag, customDataTypeId: String, name: String) {
            self.tag = tag
            self.customDataTypeId = customDataTypeId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeCreatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeCreatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeCreatedDetails = "protect_custom_data_type_created_details"
    }
}
