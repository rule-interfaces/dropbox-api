import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgShmodelGroupShare: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgShmodelGroupShare.Tag

        public init() {
            self.tag = .shmodelGroupShare
        }

        private init(tag: Dropbox.TeamLogEventTypeArgShmodelGroupShare.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgShmodelGroupShare.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgShmodelGroupShare {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelGroupShare = "shmodel_group_share"
    }
}
