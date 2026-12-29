import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupRemoveExternalIdDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupRemoveExternalIdDetails.Tag
        public var previousValue: String

        public init(previousValue: String) {
            self.previousValue = previousValue
            self.tag = .groupRemoveExternalIdDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupRemoveExternalIdDetails.Tag, previousValue: String) {
            self.tag = tag
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupRemoveExternalIdDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupRemoveExternalIdDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRemoveExternalIdDetails = "group_remove_external_id_details"
    }
}
