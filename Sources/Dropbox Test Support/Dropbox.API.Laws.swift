public import Dropbox

extension Dropbox.API {
    public enum Laws {}
}

extension Dropbox.API.Laws {
    public static func reads(_ call: Dropbox.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Dropbox.API.router)
    }
}
