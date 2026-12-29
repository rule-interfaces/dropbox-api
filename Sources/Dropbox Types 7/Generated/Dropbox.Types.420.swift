import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActionDetailsRemoveAction: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActionDetailsRemoveAction.Tag
        public var removeAction: Dropbox.TeamLogMemberRemoveActionType

        public init(removeAction: Dropbox.TeamLogMemberRemoveActionType) {
            self.removeAction = removeAction
            self.tag = .removeAction
        }

        private init(tag: Dropbox.TeamLogActionDetailsRemoveAction.Tag, removeAction: Dropbox.TeamLogMemberRemoveActionType) {
            self.tag = tag
            self.removeAction = removeAction
        }
    }
}

extension Dropbox.TeamLogActionDetailsRemoveAction.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActionDetailsRemoveAction {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removeAction = "remove_action"
    }
}
