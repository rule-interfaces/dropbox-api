import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaRemoveException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaRemoveException.Tag

        public init() {
            self.tag = .tfaRemoveException
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaRemoveException.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaRemoveException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaRemoveException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaRemoveException = "tfa_remove_exception"
    }
}
