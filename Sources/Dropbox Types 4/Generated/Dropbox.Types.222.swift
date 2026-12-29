import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignTemplateShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignTemplateShared.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signTemplateShared
        }

        private init(tag: Dropbox.TeamLogEventTypeSignTemplateShared.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignTemplateShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignTemplateShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signTemplateShared = "sign_template_shared"
    }
}
