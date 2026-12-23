import SwiftUI

struct ContentView: View {
    @State private var status: String = "准备就绪"
    @State private var bundleName: String = "-"
    @State private var bundleID: String = "-"
    @State private var version: String = "-"
    @State private var minimumOS: String = "-"

    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 16) {
                Text("IPA 体检工具")
                    .font(.largeTitle.bold())

                Text(status)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Divider()

                InfoRow(title: "App 名称", value: bundleName)
                InfoRow(title: "Bundle ID", value: bundleID)
                InfoRow(title: "版本", value: version)
                InfoRow(title: "最低系统", value: minimumOS)

                Spacer()

                Button(action: loadSelfInfo) {
                    Text("读取本机 App 信息")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding(24)
            .navigationBarHidden(true)
        }
        .onAppear(perform: loadSelfInfo)
    }

    private func loadSelfInfo() {
        guard let info = Bundle.main.infoDictionary else {
            status = "读取失败"
            return
        }
        bundleName = info["CFBundleDisplayName"] as? String
            ?? info["CFBundleName"] as? String
            ?? "-"
        bundleID = info["CFBundleIdentifier"] as? String ?? "-"
        version = its(join: info["CFBundleShortVersionString"] as? String,
                      with: info["CFBundleVersion"] as? String)
        minimumOS = info["MinimumOSVersion"] as? String ?? "-"
        status = "读取成功"
    }

    private func its(join a: String?, with b: String?) -> String {
        switch (a, b) {
        case let (x?, y?): return "\(x) (\(y))"
        case let (x?, nil): return x
        case let (nil, y?): return y
        default: return "-"
        }
    }
}

struct InfoRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .frame(width: 88, alignment: .leading)
            Text(value)
                .font(.body)
                .textSelection(.enabled)
            Spacer()
        }
    }
}
