import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEmmRemoveException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEmmRemoveException.Tag

        public init() {
            self.tag = .emmRemoveException
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEmmRemoveException.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEmmRemoveException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEmmRemoveException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmRemoveException = "emm_remove_exception"
    }
}
