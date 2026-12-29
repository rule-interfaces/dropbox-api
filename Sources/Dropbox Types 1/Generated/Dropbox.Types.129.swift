public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamApiApp: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var appName: String
        public var isAppFolder: Bool
        public var linked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publisher: String?
        public var publisherUrl: String?

        public init(appId: String, appName: String, isAppFolder: Bool, linked: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, publisher: String? = nil, publisherUrl: String? = nil) {
            self.appId = appId
            self.appName = appName
            self.isAppFolder = isAppFolder
            self.linked = linked
            self.publisher = publisher
            self.publisherUrl = publisherUrl
        }
    }
}
