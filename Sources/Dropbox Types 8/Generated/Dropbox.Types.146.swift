public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogOriginLogInfo: Hashable, Sendable, JSON.Coded {
        public var accessMethod: Dropbox.TeamLogAccessMethodLogInfo
        public var geoLocation: Dropbox.TeamLogGeoLocationLogInfo?

        public init(accessMethod: Dropbox.TeamLogAccessMethodLogInfo, geoLocation: Dropbox.TeamLogGeoLocationLogInfo? = nil) {
            self.accessMethod = accessMethod
            self.geoLocation = geoLocation
        }
    }
}
