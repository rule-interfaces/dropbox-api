import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignTemplateCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignTemplateCreated.Tag

        public init() {
            self.tag = .signTemplateCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignTemplateCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignTemplateCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignTemplateCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signTemplateCreated = "sign_template_created"
    }
}
