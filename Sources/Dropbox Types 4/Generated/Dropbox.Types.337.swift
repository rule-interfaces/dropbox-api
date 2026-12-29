public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProductLogInfo: Hashable, Sendable, JSON.Coded {
        public var productName: String

        public init(productName: String) {
            self.productName = productName
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMediaHubProjectLogInfo: Hashable, Sendable, JSON.Coded {
        public var projectName: String
        public var projectId: String?

        public init(projectName: String, projectId: String? = nil) {
            self.projectName = projectName
            self.projectId = projectId
        }
    }
}
