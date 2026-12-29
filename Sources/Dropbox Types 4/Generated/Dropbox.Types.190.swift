import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeShmodelGroupShare: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeShmodelGroupShare.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .shmodelGroupShare
        }

        private init(tag: Dropbox.TeamLogEventTypeShmodelGroupShare.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeShmodelGroupShare.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeShmodelGroupShare {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelGroupShare = "shmodel_group_share"
    }
}
