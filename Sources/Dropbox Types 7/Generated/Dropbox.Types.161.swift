import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupChangeManagementTypeDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupChangeManagementTypeDetails.Tag
        public var newValue: Dropbox.TeamCommonGroupManagementType
        public var previousValue: Dropbox.TeamCommonGroupManagementType?

        public init(newValue: Dropbox.TeamCommonGroupManagementType, previousValue: Dropbox.TeamCommonGroupManagementType? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .groupChangeManagementTypeDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupChangeManagementTypeDetails.Tag, newValue: Dropbox.TeamCommonGroupManagementType, previousValue: Dropbox.TeamCommonGroupManagementType?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupChangeManagementTypeDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupChangeManagementTypeDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupChangeManagementTypeDetails = "group_change_management_type_details"
    }
}
