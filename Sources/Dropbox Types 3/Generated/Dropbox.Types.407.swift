import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashViewedCompanyStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashViewedCompanyStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashViewedCompanyStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashViewedCompanyStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashViewedCompanyStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashViewedCompanyStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashViewedCompanyStack = "dash_viewed_company_stack"
    }
}
