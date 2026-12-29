import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupAddExternalIdDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupAddExternalIdDetails.Tag
        public var newValue: String

        public init(newValue: String) {
            self.newValue = newValue
            self.tag = .groupAddExternalIdDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupAddExternalIdDetails.Tag, newValue: String) {
            self.tag = tag
            self.newValue = newValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupAddExternalIdDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupAddExternalIdDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupAddExternalIdDetails = "group_add_external_id_details"
    }
}
