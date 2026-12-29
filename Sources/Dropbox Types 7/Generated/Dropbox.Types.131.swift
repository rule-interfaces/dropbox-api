import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashRenamedStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashRenamedStackDetails.Tag
        public var newName: String
        public var oldName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(newName: String, oldName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.newName = newName
            self.oldName = oldName
            self.stackType = stackType
            self.tag = .dashRenamedStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashRenamedStackDetails.Tag, newName: String, oldName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.newName = newName
            self.oldName = oldName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashRenamedStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashRenamedStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRenamedStackDetails = "dash_renamed_stack_details"
    }
}
