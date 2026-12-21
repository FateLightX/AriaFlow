import Testing
@testable import AriaFlow

@Suite("Engine TLS policy")
struct EngineTLSPolicyTests {
    @Test("bundled Aria2 Next uses macOS native trust")
    func bundledUsesNativeTrust() {
        #expect(
            EngineManager.certificateArguments(
                usesNativeTrust: true,
                caCertificatePath: "/etc/ssl/cert.pem"
            ) == ["--check-certificate=true"]
        )
        #expect(
            EngineManager.certificateConfigLines(
                usesNativeTrust: true,
                caCertificatePath: "/etc/ssl/cert.pem"
            ) == ["check-certificate=true"]
        )
    }

    @Test("system aria2 fallback keeps the explicit CA bundle")
    func systemFallbackUsesCAFile() {
        #expect(
            EngineManager.certificateArguments(
                usesNativeTrust: false,
                caCertificatePath: "/etc/ssl/cert.pem"
            ) == [
                "--check-certificate=true",
                "--ca-certificate=/etc/ssl/cert.pem"
            ]
        )
        #expect(
            EngineManager.certificateConfigLines(
                usesNativeTrust: false,
                caCertificatePath: "/etc/ssl/cert.pem"
            ) == [
                "check-certificate=true",
                "ca-certificate=/etc/ssl/cert.pem"
            ]
        )
    }

    @Test("system fallback without a readable bundle disables verification")
    func systemFallbackWithoutCAFile() {
        #expect(
            EngineManager.certificateArguments(
                usesNativeTrust: false,
                caCertificatePath: nil
            ) == ["--check-certificate=false"]
        )
        #expect(
            EngineManager.certificateConfigLines(
                usesNativeTrust: false,
                caCertificatePath: nil
            ) == ["check-certificate=false"]
        )
    }
}
