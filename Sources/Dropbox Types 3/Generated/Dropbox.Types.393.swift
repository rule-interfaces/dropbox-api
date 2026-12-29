import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashExternalUserOpenedStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashExternalUserOpenedStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashExternalUserOpenedStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashExternalUserOpenedStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashExternalUserOpenedStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashExternalUserOpenedStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashExternalUserOpenedStack = "dash_external_user_opened_stack"
    }
}
