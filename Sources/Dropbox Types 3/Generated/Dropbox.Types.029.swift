import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberDeleteManualContacts: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberDeleteManualContacts.Tag

        public init() {
            self.tag = .memberDeleteManualContacts
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberDeleteManualContacts.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberDeleteManualContacts.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberDeleteManualContacts {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberDeleteManualContacts = "member_delete_manual_contacts"
    }
}
