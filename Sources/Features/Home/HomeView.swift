import SwiftUI

struct HomeView: View {
    @State private var input = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("粘贴磁力链接、种子或直链")
                        .font(.title3.weight(.semibold))

                    TextEditor(text: $input)
                        .frame(minHeight: 120)
                        .padding(8)
                        .background(Color.secondary.opacity(0.10))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .strokeBorder(Color.secondary.opacity(0.25))
                        )
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    Button {
                        // P1: 解析磁力 / 直链并创建下载任务
                    } label: {
                        Label("解析并下载", systemImage: "arrow.down.doc")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .disabled(input.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)

                    VStack(alignment: .leading, spacing: 8) {
                        Label("P0 工程骨架", systemImage: "info.circle")
                            .font(.headline)
                        Text("当前版本用于验证 XcodeGen、VLCKit 链接与未签名 IPA 流水线。磁力解析、下载与边下边播将在 P1–P3 接入。")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.secondary.opacity(0.10))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding()
            }
            .navigationTitle("cili")
        }
    }
}
