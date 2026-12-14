import SwiftUI
import JayceMouseCore

private func caption(_ smoothness: ScrollSmoothness) -> String {
    switch smoothness {
    case .off: return tr("Raw scroll wheel steps, only with the speed and direction you choose.", "Bước cuộn gốc của bánh xe, chỉ áp dụng tốc độ và hướng bạn chọn.", "原始滚轮步进，仅应用你选择的速度和方向。")
    case .low: return tr("Short, snappy glide that stops quickly.", "Lướt ngắn, gọn và dừng nhanh.", "短促灵敏的滑动，快速停止。")
    case .regular: return tr("Balanced glide — comfortable for documents and the web.", "Lướt cân bằng — dễ chịu khi đọc tài liệu và lướt web.", "平衡的滑动——适合文档和网页浏览。")
    case .high: return tr("Long, silky inertia like an Apple trackpad.", "Quán tính dài, mượt như trackpad của Apple.", "如 Apple 触控板般丝滑的长惯性。")
    }
}

struct ScrollSettingsView: View {
    @EnvironmentObject var model: AppModel

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            PageHeader(title: tr("Scrolling", "Cuộn", "滚动"), subtitle: tr("Make a plain scroll wheel glide like a trackpad.", "Giúp bánh xe cuộn thường lướt mượt như trackpad.", "让普通滚轮像触控板一样顺滑。"))

            Card {
                VStack(alignment: .leading, spacing: 18) {
                    SettingToggleRow(symbol: "wind", title: tr("Enhance scrolling", "Tăng cường cuộn", "增强滚动"), detail: tr("Turn off to hand scrolling back to macOS.", "Tắt để trả việc cuộn lại cho macOS.", "关闭后将把滚动控制权交还给 macOS。"), isOn: $model.config.scroll.enabled, tint: Theme.cyan)
                    Divider()
                    VStack(alignment: .leading, spacing: 10) {
                        Text(tr("Smoothness", "Độ mượt", "平滑度")).font(.system(size: 14, weight: .semibold))
                        SegmentedPills(options: ScrollSmoothness.allCases, selection: $model.config.scroll.smoothness) { $0.title }
                        Text(caption(model.config.scroll.smoothness)).font(.system(size: 12.5)).foregroundStyle(.secondary)
                    }
                    VStack(alignment: .leading, spacing: 10) {
                        Text(tr("Speed", "Tốc độ", "速度")).font(.system(size: 14, weight: .semibold))
                        SegmentedPills(options: ScrollSpeed.allCases, selection: $model.config.scroll.speed) { $0.title }
                        Text(tr("Scroll faster and the distance accelerates automatically.", "Cuộn càng nhanh, quãng đường càng tự động tăng tốc.", "滚动越快，距离自动加速。")).font(.system(size: 12.5)).foregroundStyle(.secondary)
                    }
                }
            }
            .opacity(model.config.scroll.enabled ? 1 : 0.55)

            Card {
                VStack(spacing: 10) {
                    SettingToggleRow(symbol: "arrow.up.arrow.down", title: tr("Reverse direction", "Đảo chiều cuộn", "反向滚动"), detail: tr("Flip the direction macOS gives the scroll wheel. Off follows your System Settings.", "Đảo hướng cuộn mà macOS áp dụng cho bánh xe. Khi tắt sẽ theo Cài đặt hệ thống.", "翻转 macOS 给滚轮的方向。关闭时跟随系统设置。"), isOn: $model.config.scroll.reverseDirection, tint: Theme.pink)
                    Divider()
                    SettingToggleRow(symbol: "hand.draw", title: tr("Trackpad simulation", "Giả lập trackpad", "触控板模拟"), detail: tr("Sends trackpad-style phases so apps use rubber banding and momentum.", "Gửi các pha cuộn như trackpad để ứng dụng có hiệu ứng nảy và quán tính.", "发送触控板风格阶段，让应用使用弹性滚动和惯性。"), isOn: $model.config.scroll.trackpadSimulation, tint: Theme.violet)
                    Divider()
                    SettingToggleRow(symbol: "tortoise", title: tr("Precise by default", "Mặc định cuộn chính xác", "默认精准滚动"), detail: tr("Smaller steps for detail work. Hold ⌥ Option for this on demand.", "Bước nhỏ hơn cho công việc tỉ mỉ. Giữ ⌥ Option để dùng khi cần.", "更小的步进用于精细工作。按住 ⌥ Option 可临时启用。"), isOn: $model.config.scroll.preciseByDefault, tint: Theme.mint)
                }
            }
            .opacity(model.config.scroll.enabled ? 1 : 0.55)

            Card {
                VStack(alignment: .leading, spacing: 12) {
                    Text(tr("Hold a key while scrolling", "Giữ phím khi cuộn", "滚动时按住按键")).font(.system(size: 14, weight: .semibold))
                    HStack(spacing: 10) {
                        shortcutChip("⇧ Shift", ScrollActivity.horizontal.title)
                        shortcutChip("⌃ Control", ScrollActivity.quick.title)
                        shortcutChip("⌥ Option", ScrollActivity.precise.title)
                        shortcutChip("⌘ Command", ScrollActivity.zoom.title)
                    }
                }
            }

            ScrollPlayground()
        }
    }

    private func shortcutChip(_ key: String, _ action: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(key).font(.system(size: 13, weight: .bold))
            Text(action).font(.system(size: 12)).foregroundStyle(.secondary)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color.primary.opacity(0.06)))
    }
}

struct ScrollPlayground: View {
    private let colors: [Color] = [Theme.violet, Theme.cyan, Theme.pink, Theme.mint]

    var body: some View {
        Card(padding: 0) {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Label(tr("Try it here", "Thử ở đây", "在这里试试"), systemImage: "hand.point.up.left.fill").font(.system(size: 14, weight: .semibold))
                    Spacer()
                    Text(tr("Scroll with your mouse wheel", "Cuộn bằng bánh xe chuột", "用鼠标滚轮滚动")).font(.system(size: 12)).foregroundStyle(.secondary)
                }
                .padding(20)
                Divider()
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(0..<24, id: \.self) { i in
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(colors[i % colors.count].gradient.opacity(0.85))
                                .frame(height: 64)
                                .overlay(alignment: .leading) {
                                    Text(tr("Row \(i + 1)", "Hàng \(i + 1)", "第 \(i + 1) 行")).font(.system(size: 15, weight: .bold, design: .rounded)).foregroundStyle(.white).padding(.leading, 20)
                                }
                        }
                    }
                    .padding(20)
                }
                .frame(height: 260)
            }
        }
    }
}

struct PointerView: View {
    @EnvironmentObject var model: AppModel

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            PageHeader(title: tr("Pointer", "Con trỏ", "指针"), subtitle: tr("Tune how the cursor tracks your mouse.", "Điều chỉnh cách con trỏ bám theo chuột.", "调整光标跟随鼠标的方式。"))

            Card {
                VStack(alignment: .leading, spacing: 20) {
                    SettingToggleRow(symbol: "gearshape.2", title: tr("Use system settings", "Dùng cài đặt hệ thống", "使用系统设置"), detail: tr("Leave pointer speed and acceleration exactly as macOS has them.", "Giữ nguyên tốc độ và gia tốc con trỏ như macOS đang đặt.", "保持指针速度和加速度与 macOS 设置一致。"), isOn: $model.config.pointer.useSystemAcceleration, tint: Theme.violet)
                    Divider()
                    slider(title: tr("Sensitivity", "Độ nhạy", "灵敏度"), value: $model.config.pointer.sensitivity, low: tr("Slow", "Chậm", "慢"), high: tr("Fast", "Nhanh", "快"))
                    slider(title: tr("Acceleration", "Gia tốc", "加速度"), value: $model.config.pointer.acceleration, low: tr("Linear", "Tuyến tính", "线性"), high: tr("Strong", "Mạnh", "强"))
                    Text(tr("Acceleration at the lowest setting makes the pointer move 1:1 with your hand. Changes apply to the system mouse speed while JayceMouse is running and are restored when you quit.", "Gia tốc ở mức thấp nhất giúp con trỏ di chuyển đúng 1:1 theo tay bạn. Thay đổi áp dụng cho tốc độ chuột của hệ thống khi JayceMouse đang chạy và được khôi phục khi bạn thoát.", "最低加速度设置使指针与手部移动 1:1 对应。更改将在 JayceMouse 运行时应用到系统鼠标速度，退出时恢复。"))
                        .font(.system(size: 12.5)).foregroundStyle(.secondary)
                }
            }
            .opacity(model.config.pointer.useSystemAcceleration ? 0.55 : 1)
            .allowsHitTesting(true)
        }
    }

    private func slider(title: String, value: Binding<Double>, low: String, high: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.system(size: 14, weight: .semibold))
            HStack(spacing: 12) {
                Text(low).font(.system(size: 12)).foregroundStyle(.secondary)
                Slider(value: value, in: 0...1).tint(Theme.violet)
                Text(high).font(.system(size: 12)).foregroundStyle(.secondary)
            }
        }
        .disabled(model.config.pointer.useSystemAcceleration)
    }
}

struct GeneralView: View {
    @EnvironmentObject var model: AppModel
    @State private var confirmReset = false

    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            PageHeader(title: tr("General", "Cài đặt chung", "通用"), subtitle: tr("Startup, menu bar, language and safety switches.", "Khởi động, thanh menu, ngôn ngữ và công tắc an toàn.", "启动、菜单栏、语言和安全开关。"))

            Card {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 14) {
                        Image(systemName: "globe")
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 34, height: 34)
                            .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(Theme.violet.gradient))
                        VStack(alignment: .leading, spacing: 2) {
                            Text(tr("Language", "Ngôn ngữ", "语言")).font(.system(size: 14, weight: .semibold))
                            Text(tr("Changes the app and menu bar text right away.", "Đổi ngôn ngữ của ứng dụng và menu trên thanh menu ngay lập tức.", "立即更改应用和菜单栏文本。"))
                                .font(.system(size: 12)).foregroundStyle(.secondary)
                        }
                    }
                    SegmentedPills(options: AppLanguage.allCases, selection: $model.config.general.language) { $0.displayName }
                }
            }

            Card {
                VStack(spacing: 10) {
                    SettingToggleRow(symbol: "power", title: tr("Launch at login", "Mở khi đăng nhập", "登录时启动"), detail: tr("Start JayceMouse automatically when you sign in.", "Tự động mở JayceMouse khi bạn đăng nhập.", "登录时自动启动 JayceMouse。"), isOn: $model.config.general.launchAtLogin, tint: Theme.mint)
                    if model.config.general.launchAtLogin && model.loginItemStatus != .enabled {
                        HStack(spacing: 10) {
                            Image(systemName: "exclamationmark.triangle.fill").foregroundStyle(Color.orange)
                            Text(model.loginItemStatus == .requiresApproval
                                 ? tr("macOS is blocking JayceMouse from opening at login. Turn it on under Open at Login / Allow in the Background.", "macOS đang chặn JayceMouse mở khi đăng nhập. Hãy bật trong Mở khi đăng nhập / Cho phép chạy nền.", "macOS 阻止 JayceMouse 在登录时打开。请在「登录时打开」/「允许在后台运行」中开启。")
                                 : tr("macOS has not registered JayceMouse as a login item. Check Login Items in System Settings.", "macOS chưa đăng ký JayceMouse làm mục đăng nhập. Hãy kiểm tra Mục đăng nhập trong Cài đặt hệ thống.", "macOS 未将 JayceMouse 注册为登录项。请在系统设置的「登录项」中检查。"))
                                .font(.system(size: 12)).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
                            Spacer(minLength: 8)
                            Button(tr("Open Login Items", "Mở Mục đăng nhập", "打开登录项")) { model.openLoginItemsSettings() }.buttonStyle(GradientButtonStyle(prominent: false))
                        }
                    }
                    Divider()
                    SettingToggleRow(symbol: "menubar.rectangle", title: tr("Show menu bar icon", "Hiện biểu tượng trên thanh menu", "显示菜单栏图标"), detail: tr("Quick access to pause features without opening the window.", "Truy cập nhanh để tạm dừng tính năng mà không cần mở cửa sổ.", "无需打开窗口即可快速暂停功能。"), isOn: $model.config.general.showMenuBarItem, tint: Theme.cyan)
                }
            }

            Card {
                VStack(spacing: 10) {
                    SettingToggleRow(symbol: "cursorarrow.click.2", title: tr("Disable button actions", "Tắt thao tác nút", "禁用按键操作"), detail: tr("Temporarily pass every button straight through to macOS.", "Tạm thời chuyển thẳng mọi nút cho macOS xử lý.", "暂时将每个按键直接传递给 macOS。"), isOn: $model.config.general.buttonKillSwitch, tint: Theme.pink)
                    Divider()
                    SettingToggleRow(symbol: "wind", title: tr("Disable scroll enhancements", "Tắt tăng cường cuộn", "禁用滚动增强"), detail: tr("Temporarily hand scrolling back to macOS.", "Tạm thời trả việc cuộn lại cho macOS.", "暂时将滚动控制权交还给 macOS。"), isOn: $model.config.general.scrollKillSwitch, tint: Theme.pink)
                    Divider()
                    SettingToggleRow(symbol: "lock", title: tr("Lock pointer during drag", "Khóa con trỏ khi kéo", "拖拽时锁定指针"), detail: tr("Freeze the cursor while a Click & Drag gesture is active.", "Giữ yên con trỏ khi đang thực hiện cử chỉ Nhấn & Kéo.", "在「点击并拖拽」手势激活时冻结光标。"), isOn: $model.config.general.lockPointerDuringDrag, tint: Theme.violet)
                }
            }

            Card {
                HStack(spacing: 14) {
                    Image(systemName: model.trusted ? "checkmark.shield.fill" : "exclamationmark.shield.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(model.trusted ? Theme.mint : Color.orange)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(tr("Accessibility access", "Quyền Trợ năng", "辅助功能权限")).font(.system(size: 14, weight: .semibold))
                        Text(model.trusted ? tr("Granted — JayceMouse can see and adjust your mouse.", "Đã cấp — JayceMouse có thể nhận và điều chỉnh chuột của bạn.", "已授予——JayceMouse 可以查看和调整你的鼠标。") : tr("Not granted — nothing will work until you allow it.", "Chưa cấp — mọi tính năng sẽ không hoạt động cho tới khi bạn cho phép.", "未授予——在你允许之前，所有功能将无法工作。"))
                            .font(.system(size: 12.5)).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button(tr("Open Settings", "Mở Cài đặt", "打开设置")) { model.openAccessibilitySettings() }.buttonStyle(GradientButtonStyle(prominent: false))
                }
            }

            HStack(spacing: 10) {
                Button(tr("Reveal config file", "Hiện tệp cấu hình", "显示配置文件")) {
                    NSWorkspace.shared.activateFileViewerSelecting([ConfigStore.fileURL])
                }
                .buttonStyle(GradientButtonStyle(prominent: false))
                Button(tr("Reset everything…", "Đặt lại tất cả…", "重置所有设置…")) { confirmReset = true }
                    .buttonStyle(GradientButtonStyle(prominent: false))
            }
            .confirmationDialog(tr("Reset all JayceMouse settings?", "Đặt lại toàn bộ cài đặt JayceMouse?", "重置所有 JayceMouse 设置？"), isPresented: $confirmReset) {
                Button(tr("Reset", "Đặt lại", "重置"), role: .destructive) { model.resetAll() }
            } message: {
                Text(tr("Buttons, scrolling, pointer and general settings return to their defaults. Your language choice is kept.", "Nút bấm, cuộn, con trỏ và cài đặt chung sẽ về mặc định. Lựa chọn ngôn ngữ được giữ nguyên.", "按键、滚动、指针和通用设置将恢复默认值。你的语言选择将保留。"))
            }
        }
    }
}

struct AboutView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            PageHeader(title: tr("About", "Giới thiệu", "关于"), subtitle: tr("A modern take on a great idea.", "Một cách làm hiện đại cho một ý tưởng tuyệt vời.", "对优秀理念的现代诠释。"))
            Card(padding: 32) {
                HStack(spacing: 24) {
                    Image(systemName: "computermouse.fill")
                        .font(.system(size: 44, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 92, height: 92)
                        .background(RoundedRectangle(cornerRadius: 26, style: .continuous).fill(Theme.gradient))
                        .shadow(color: Theme.violet.opacity(0.4), radius: 16, y: 8)
                    VStack(alignment: .leading, spacing: 6) {
                        Text("JayceMouse").font(.system(size: 26, weight: .bold, design: .rounded))
                        Text(tr("Version", "Phiên bản", "版本") + " " + (Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "dev"))
                            .font(.system(size: 13)).foregroundStyle(.secondary)
                        Text(tr("Smooth scrolling, trackpad-style gestures and fully custom buttons for any mouse.", "Cuộn mượt, cử chỉ như trackpad và nút bấm tùy chỉnh hoàn toàn cho mọi loại chuột.", "为任何鼠标提供平滑滚动、触控板风格手势和完全自定义按键。"))
                            .font(.system(size: 13.5)).foregroundStyle(.secondary)
                    }
                }
            }
            Card {
                HStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(tr("Enjoying JayceMouse?", "Bạn thích JayceMouse?", "喜欢 JayceMouse？")).font(.system(size: 14, weight: .semibold))
                        Text(tr("It is free and always will be. A coffee keeps the updates coming.", "Ứng dụng miễn phí và sẽ luôn miễn phí. Một ly cà phê giúp các bản cập nhật tiếp tục ra đời.", "它免费且永远免费。一杯咖啡能让更新持续下去。"))
                            .font(.system(size: 13)).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Link(destination: URL(string: "https://jaycemouse.vercel.app/#support")!) {
                        Label(tr("Buy me a coffee", "Mời tôi một ly cà phê", "请我喝杯咖啡"), systemImage: "cup.and.saucer.fill")
                            .font(.system(size: 13, weight: .semibold))
                    }
                }
            }
            Card {
                VStack(alignment: .leading, spacing: 8) {
                    Text(tr("Acknowledgements", "Ghi nhận", "致谢")).font(.system(size: 14, weight: .semibold))
                    Text(tr("JayceMouse is inspired by Mac Mouse Fix by Noah Nuebling. It is an independent implementation written from scratch and shares no code or assets with it.", "JayceMouse lấy cảm hứng từ Mac Mouse Fix của Noah Nuebling. Đây là bản hiện thực độc lập, viết lại từ đầu và không dùng chung mã nguồn hay tài nguyên nào.", "JayceMouse 灵感来自 Noah Nuebling 的 Mac Mouse Fix。这是一个独立的从零开始的实现，与其不共享任何代码或资源。"))
                        .font(.system(size: 13)).foregroundStyle(.secondary)
                    Link(tr("Mac Mouse Fix on GitHub", "Mac Mouse Fix trên GitHub", "GitHub 上的 Mac Mouse Fix"), destination: URL(string: "https://github.com/noah-nuebling/mac-mouse-fix")!)
                        .font(.system(size: 13, weight: .semibold))
                }
            }
        }
    }
}
