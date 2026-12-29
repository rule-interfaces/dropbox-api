import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfAddGroup: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfAddGroup.Tag

        public init() {
            self.tag = .sfAddGroup
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfAddGroup.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfAddGroup.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfAddGroup {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfAddGroup = "sf_add_group"
    }
}
