import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupChangeExternalIdDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupChangeExternalIdDetails.Tag
        public var newValue: String
        public var previousValue: String

        public init(newValue: String, previousValue: String) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .groupChangeExternalIdDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupChangeExternalIdDetails.Tag, newValue: String, previousValue: String) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupChangeExternalIdDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupChangeExternalIdDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupChangeExternalIdDetails = "group_change_external_id_details"
    }
}
