import Byte
import Dropbox
import Dropbox_Test_Support
import Testing

@Suite struct `Dropbox.API.Laws Tests` {}

extension `Dropbox.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Dropbox.API.Call = .files(.getTemporaryLink(.init(.init(path: "/video.mp4"))))
        let api = Dropbox.API(sending: { request in
            guard request.target.reference == "/2/files/get_temporary_link" else { return HTTP.Router.Response(status: .notFound) }
            let link =
                #"{"link":"https://example.com/1","metadata":{"name":"video.mp4","id":"id:1","client_modified":"2015-05-12T15:50:38Z","server_modified":"2015-05-12T15:50:38Z","rev":"a1c10ce0dd78","size":7}}"#
            return HTTP.Router.Response(status: .ok, headers: [], content: link.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Dropbox.API.router.request(for: call).target.reference == "/2/files/get_temporary_link")
        #expect(try Dropbox.API.Laws.reads(call))
        #expect(try await Dropbox.Path(api).files.getTemporaryLink(path: "/video.mp4").link == "https://example.com/1")
    }
}
