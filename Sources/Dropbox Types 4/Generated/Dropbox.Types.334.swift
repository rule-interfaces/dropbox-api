public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogGeoLocationLogInfo: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String
        public var city: String?
        public var country: String?
        public var region: String?

        public init(ipAddress: String, city: String? = nil, country: String? = nil, region: String? = nil) {
            self.ipAddress = ipAddress
            self.city = city
            self.country = country
            self.region = region
        }
    }
}
