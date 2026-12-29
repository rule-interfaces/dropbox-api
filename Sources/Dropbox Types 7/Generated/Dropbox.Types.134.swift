import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashViewedCompanyStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashViewedCompanyStackDetails.Tag
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashViewedCompanyStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashViewedCompanyStackDetails.Tag, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashViewedCompanyStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashViewedCompanyStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashViewedCompanyStackDetails = "dash_viewed_company_stack_details"
    }
}
