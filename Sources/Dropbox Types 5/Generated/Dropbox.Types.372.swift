public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogUserLinkedAppLogInfo: Hashable, Sendable, JSON.Coded {
        public var appId: String?
        public var displayName: String?

        public init(appId: String? = nil, displayName: String? = nil) {
            self.appId = appId
            self.displayName = displayName
        }
    }
}
