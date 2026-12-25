```html
<!DOCTYPE html>
<html lang="vi" class="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tải Roblox - Bản QT & VNG</title>
    <!-- Tải Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Font chữ Inter sắc nét -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
    <style>
        /* Cấu hình cơ bản & hiệu ứng nền Gaming Dark Mode */
        body {
            font-family: 'Inter', sans-serif;
            background-color: #0a0a0f;
            color: #f8fafc;
            overflow-x: hidden;
        }

        /* Ánh sáng mờ radial gradient ở các góc */
        .bg-glow-qt {
            background: radial-gradient(circle, rgba(0, 210, 255, 0.16) 0%, rgba(59, 130, 246, 0.05) 45%, transparent 70%);
        }
        .bg-glow-vng {
            background: radial-gradient(circle, rgba(255, 59, 59, 0.16) 0%, rgba(239, 68, 68, 0.05) 45%, transparent 70%);
        }

        /* Lưới họa tiết nhẹ phía sau */
        .bg-grid {
            background-image: linear-gradient(to right, rgba(255, 255, 255, 0.03) 1px, transparent 1px),
                              linear-gradient(to bottom, rgba(255, 255, 255, 0.03) 1px, transparent 1px);
            background-size: 36px 36px;
        }

        /* Hiệu ứng viền sáng neon khi hover card */
        .card-qt:hover {
            box-shadow: 0 0 35px -5px rgba(0, 210, 255, 0.35), inset 0 0 15px rgba(59, 130, 246, 0.08);
        }
        .card-vng:hover {
            box-shadow: 0 0 35px -5px rgba(255, 59, 59, 0.35), inset 0 0 15px rgba(239, 68, 68, 0.08);
        }

        /* Hiệu ứng Toast trượt lên mượt mà */
        #toast {
            transition: transform 0.3s cubic-bezier(0.16, 1, 0.3, 1), opacity 0.3s ease;
        }
        #toast.show {
            transform: translate(-50%, 0);
            opacity: 1;
            pointer-events: auto;
        }
        #toast.hide {
            transform: translate(-50%, 24px);
            opacity: 0;
            pointer-events: none;
        }
    </style>
</head>
<body class="min-h-screen flex flex-col justify-between relative selection:bg-blue-500 selection:text-white">

    <!-- Nền lưới và ánh sáng mờ ở 2 góc -->
    <div class="fixed inset-0 bg-grid pointer-events-none z-0"></div>
    <div class="fixed -top-40 -left-40 w-[500px] h-[500px] rounded-full bg-glow-qt pointer-events-none z-0 blur-2xl"></div>
    <div class="fixed -bottom-40 -right-40 w-[500px] h-[500px] rounded-full bg-glow-vng pointer-events-none z-0 blur-2xl"></div>

    <!-- Nội dung chính -->
    <main class="relative z-10 w-full max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 py-12 sm:py-16 flex-grow flex flex-col justify-center">
        
        <!-- Tiêu đề lớn ở giữa -->
        <header class="text-center mb-12 sm:mb-16">
            <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white/5 border border-white/10 text-xs sm:text-sm font-medium text-slate-300 mb-5 backdrop-blur-sm">
                <span class="w-2 h-2 rounded-full bg-emerald-400 animate-pulse"></span>
                Cổng tải nhanh &amp; an toàn
            </div>
            <h1 class="text-4xl sm:text-5xl md:text-6xl font-black tracking-tight text-white mb-4">
                TẢI <span class="text-transparent bg-clip-text bg-gradient-to-r from-[#00d2ff] via-white to-[#ff3b3b]">ROBLOX</span> NGAY
            </h1>
            <p class="text-slate-400 text-base sm:text-lg max-w-xl mx-auto leading-relaxed">
                Chọn phiên bản phù hợp với tài khoản của bạn. Hệ thống sẽ tự động chuyển hướng tới trang tải tốc độ cao.
            </p>
        </header>

        <!-- Lưới 2 mục (card) responsive: xếp dọc trên mobile, 2 cột trên desktop -->
        <section class="grid grid-cols-1 md:grid-cols-2 gap-6 sm:gap-8">

            <!-- CARD 1: Roblox QT (Bản Quốc Tế) - Tông xanh dương neon -->
            <div class="card-qt group relative bg-[#11111a]/90 backdrop-blur-md border border-[#3b82f6]/40 hover:border-[#00d2ff] rounded-3xl p-7 sm:p-8 flex flex-col justify-between transition-all duration-300">
                <div>
                    <!-- Header card: Icon SVG + Badge -->
                    <div class="flex items-start justify-between mb-6">
                        <div class="w-16 h-16 rounded-2xl bg-gradient-to-br from-[#00d2ff]/20 to-[#3b82f6]/10 border border-[#00d2ff]/40 flex items-center justify-center shadow-lg shadow-[#00d2ff]/10 group-hover:scale-105 transition-transform duration-300">
                            <!-- Icon SVG Quả địa cầu (Quốc Tế) -->
                            <svg class="w-9 h-9 text-[#00d2ff]" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="10"></circle>
                                <path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20"></path>
                                <path d="M2 12h20"></path>
                            </svg>
                        </div>
                        <span class="px-3 py-1 rounded-full text-xs font-bold uppercase tracking-wider bg-[#00d2ff]/10 text-[#00d2ff] border border-[#00d2ff]/30">
                            Global
                        </span>
                    </div>

                    <!-- Tiêu đề & Mô tả -->
                    <h2 class="text-2xl sm:text-3xl font-extrabold text-white mb-2 group-hover:text-[#00d2ff] transition-colors">
                        Roblox QT
                    </h2>
                    <p class="text-sm font-semibold text-[#3b82f6] mb-4">Bản Quốc Tế (International)</p>
                    <p class="text-slate-400 text-sm sm:text-base leading-relaxed mb-7">
                        Phiên bản Roblox toàn cầu, kết nối cộng đồng người chơi trên toàn thế giới với đầy đủ bản cập nhật sớm nhất.
                    </p>
                </div>

                <!-- Nút bấm Tải ngay -->
                <button 
                    type="button"
                    onclick="handleDownload('QT')"
                    class="w-full py-4 px-6 rounded-2xl font-bold text-base text-slate-950 bg-gradient-to-r from-[#00d2ff] to-[#3b82f6] hover:from-[#38e1ff] hover:to-[#60a5fa] active:scale-[0.98] transition-all duration-200 shadow-lg shadow-[#00d2ff]/25 flex items-center justify-center gap-2.5 cursor-pointer"
                >
                    <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                        <polyline points="7 10 12 15 17 10"></polyline>
                        <line x1="12" y1="15" x2="12" y2="3"></line>
                    </svg>
                    Tải ngay
                </button>
            </div>

            <!-- CARD 2: Roblox VNG (Bản Việt Nam) - Tông đỏ neon -->
            <div class="card-vng group relative bg-[#11111a]/90 backdrop-blur-md border border-[#ef4444]/40 hover:border-[#ff3b3b] rounded-3xl p-7 sm:p-8 flex flex-col justify-between transition-all duration-300">
                <div>
                    <!-- Header card: Icon SVG + Badge -->
                    <div class="flex items-start justify-between mb-6">
                        <div class="w-16 h-16 rounded-2xl bg-gradient-to-br from-[#ff3b3b]/20 to-[#ef4444]/10 border border-[#ff3b3b]/40 flex items-center justify-center shadow-lg shadow-[#ff3b3b]/10 group-hover:scale-105 transition-transform duration-300">
                            <!-- Icon SVG Ngôi sao (Việt Nam) -->
                            <svg class="w-9 h-9 text-[#ff3b3b]" viewBox="0 0 24 24" fill="currentColor">
                                <path d="M12 2.5l2.92 6.08 6.7.92-4.88 4.68 1.18 6.66L12 17.64l-5.92 3.2 1.18-6.66-4.88-4.68 6.7-.92L12 2.5z"/>
                            </svg>
                        </div>
                        <span class="px-3 py-1 rounded-full text-xs font-bold uppercase tracking-wider bg-[#ff3b3b]/10 text-[#ff3b3b] border border-[#ff3b3b]/30">
                            Việt Nam
                        </span>
                    </div>

                    <!-- Tiêu đề & Mô tả -->
                    <h2 class="text-2xl sm:text-3xl font-extrabold text-white mb-2 group-hover:text-[#ff3b3b] transition-colors">
                        Roblox VNG
                    </h2>
                    <p class="text-sm font-semibold text-[#ef4444] mb-4">Bản Việt Nam (Official VNG)</p>
                    <p class="text-slate-400 text-sm sm:text-base leading-relaxed mb-7">
                        Phiên bản phát hành chính thức tại Việt Nam bởi VNGGames, tối ưu đường truyền, ping thấp và hỗ trợ tiếng Việt đầy đủ.
                    </p>
                </div>

                <!-- Nút bấm Tải ngay -->
                <button 
                    type="button"
                    onclick="handleDownload('VNG')"
                    class="w-full py-4 px-6 rounded-2xl font-bold text-base text-white bg-gradient-to-r from-[#ff3b3b] to-[#ef4444] hover:from-[#ff5757] hover:to-[#f87171] active:scale-[0.98] transition-all duration-200 shadow-lg shadow-[#ff3b3b]/25 flex items-center justify-center gap-2.5 cursor-pointer"
                >
                    <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                        <polyline points="7 10 12 15 17 10"></polyline>
                        <line x1="12" y1="15" x2="12" y2="3"></line>
                    </svg>
                    Tải ngay
                </button>
            </div>

        </section>
    </main>

    <!-- Footer gọn gàng -->
    <footer class="relative z-10 text-center py-6 px-4 text-xs sm:text-sm text-slate-500 border-t border-white/5">
        &copy; 2026 Cổng Tải Roblox QT &amp; VNG. Thiết kế tối ưu cho cả Điện thoại &amp; Máy tính.
    </footer>

    <!-- Thông báo Toast -->
    <div 
        id="toast" 
        class="hide fixed bottom-6 left-1/2 z-50 px-5 py-3.5 rounded-2xl bg-[#161622]/95 backdrop-blur-md border border-white/15 shadow-2xl flex items-center gap-3 min-w-[290px] max-w-[92vw]"
        role="status"
        aria-live="polite"
    >
        <span id="toast-dot" class="w-2.5 h-2.5 rounded-full bg-blue-400 animate-ping flex-shrink-0"></span>
        <span id="toast-text" class="text-sm font-semibold text-white">Đang chuyển hướng...</span>
    </div>

    <!-- JavaScript xử lý chuyển hướng & Toast -->
    <script>
        /**
         * Cấu hình đường link tải thực tế
         */
        const DOWNLOAD_LINKS = {
            QT: {
                url: "https://bandishare.io/tai-blox-fruit/download/1/",
                message: "Đang chuyển hướng tới trang tải Roblox QT...",
                dotClass: "bg-[#00d2ff]",
                borderClass: "border-[#00d2ff]/50"
            },
            VNG: {
                url: "https://bandishare.io/tai-blox-fruit/download/2/",
                message: "Đang chuyển hướng tới trang tải Roblox VNG...",
                dotClass: "bg-[#ff3b3b]",
                borderClass: "border-[#ff3b3b]/50"
            }
        };

        let redirectTimer = null;

        /**
         * Hiển thị thông báo toast và tự động chuyển hướng
         * @param {'QT' | 'VNG'} version
         */
        function handleDownload(version) {
            const config = DOWNLOAD_LINKS[version];
            if (!config) return;

            const toast = document.getElementById("toast");
            const toastText = document.getElementById("toast-text");
            const toastDot = document.getElementById("toast-dot");

            // Cập nhật nội dung & màu sắc toast theo phiên bản
            toastText.textContent = config.message;
            toastDot.className = `w-2.5 h-2.5 rounded-full animate-ping flex-shrink-0 ${config.dotClass}`;
            toast.className = `show fixed bottom-6 left-1/2 z-50 px-5 py-3.5 rounded-2xl bg-[#161622]/95 backdrop-blur-md border shadow-2xl flex items-center gap-3 min-w-[290px] max-w-[92vw] ${config.borderClass}`;

            // Tránh xung đột nếu người dùng bấm liên tục
            if (redirectTimer) {
                clearTimeout(redirectTimer);
            }

            // Chuyển hướng sau 900ms để người dùng kịp thấy thông báo
            redirectTimer = setTimeout(() => {
                window.location.href = config.url;
            }, 900);
        }
    </script>
</body>
</html>
```
