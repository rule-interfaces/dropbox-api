import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectCustomDataTypeDeletedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeDeletedDetails.Tag
        public var customDataTypeId: String
        public var name: String

        public init(customDataTypeId: String, name: String) {
            self.customDataTypeId = customDataTypeId
            self.name = name
            self.tag = .protectCustomDataTypeDeletedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectCustomDataTypeDeletedDetails.Tag, customDataTypeId: String, name: String) {
            self.tag = tag
            self.customDataTypeId = customDataTypeId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeDeletedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectCustomDataTypeDeletedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectCustomDataTypeDeletedDetails = "protect_custom_data_type_deleted_details"
    }
}
