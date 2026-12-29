import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignTemplateShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignTemplateShared.Tag

        public init() {
            self.tag = .signTemplateShared
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignTemplateShared.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignTemplateShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignTemplateShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signTemplateShared = "sign_template_shared"
    }
}
