import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberDeleteManualContacts: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberDeleteManualContacts.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberDeleteManualContacts
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberDeleteManualContacts.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberDeleteManualContacts.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberDeleteManualContacts {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberDeleteManualContacts = "member_delete_manual_contacts"
    }
}
