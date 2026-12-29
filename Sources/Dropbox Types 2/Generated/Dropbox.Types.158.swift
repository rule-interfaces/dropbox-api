import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEmmError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEmmError.Tag

        public init() {
            self.tag = .emmError
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEmmError.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEmmError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEmmError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmError = "emm_error"
    }
}
