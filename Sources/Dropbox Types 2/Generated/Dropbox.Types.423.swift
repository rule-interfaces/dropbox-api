import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectCustomDataTypeModifiedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeModifiedDetails.Tag
        public var customDataTypeId: String
        public var name: String

        public init(customDataTypeId: String, name: String) {
            self.customDataTypeId = customDataTypeId
            self.name = name
            self.tag = .protectCustomDataTypeModifiedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeModifiedDetails.Tag, customDataTypeId: String, name: String) {
            self.tag = tag
            self.customDataTypeId = customDataTypeId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeModifiedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeModifiedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeModifiedDetails = "protect_custom_data_type_modified_details"
    }
}
