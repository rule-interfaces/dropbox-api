import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGroupRenameDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGroupRenameDetails.Tag
        public var newValue: String
        public var previousValue: String

        public init(newValue: String, previousValue: String) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .groupRenameDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGroupRenameDetails.Tag, newValue: String, previousValue: String) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsGroupRenameDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGroupRenameDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRenameDetails = "group_rename_details"
    }
}
