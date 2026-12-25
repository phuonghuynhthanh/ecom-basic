<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

        <!-- Dashboard Content -->
        <div class="admin-dashboard">
            <dl class="market-totals">
                <div>
                    <dt>Người dùng</dt>
                    <dd>${totalUsers}</dd>
                </div>
                <div>
                    <dt>Đang hoạt động</dt>
                    <dd>${activeUsers} <small>(${activeUserPercentage}%)</small></dd>
                </div>
                <div>
                    <dt>Đơn hàng</dt>
                    <dd>${totalOrders}</dd>
                </div>
                <div>
                    <dt>Sản phẩm</dt>
                    <dd>${totalProducts}</dd>
                </div>
            </dl>

            <!-- User Activity Chart -->
            <div class="row mb-4">
                <div class="col-12">
                    <div class="dashboard-card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h2 class="h5 card-title mb-0">Đơn hàng theo thời gian</h2>
                            <div class="card-tools d-flex flex-wrap gap-2">
                                <button class="btn btn-outline-primary btn-sm" onclick="openExportModal()">
                                    <i class="fas fa-file-excel me-1" aria-hidden="true"></i>Xuất báo cáo Excel
                                </button>
                                <select class="form-select form-select-sm" id="activityPeriod"
                                    onchange="loadChartData()" aria-label="Khoảng thời gian">
                                    <option value="today">Hôm nay</option>
                                    <option value="week">Tuần này</option>
                                    <option value="month" selected>Tháng này</option>
                                    <option value="year">Năm nay</option>
                                </select>
                            </div>
                        </div>
                        <div class="card-body">
                            <!-- Summary Statistics -->
                            <div class="row mb-4" id="chartSummary" style="display: none;">
                                <div class="col-6 col-md-3">
                                    <div class="summary-stat">
                                        <div class="stat-content">
                                            <strong class="h4" id="summaryTotalOrders">0</strong>
                                            <p>Tổng đơn hàng</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6 col-md-3">
                                    <div class="summary-stat">
                                        <div class="stat-content">
                                            <strong class="h4" id="summaryPending">0</strong>
                                            <p>Chờ xử lý</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6 col-md-3">
                                    <div class="summary-stat">
                                        <div class="stat-content">
                                            <strong class="h4" id="summaryPaid">0</strong>
                                            <p>Đã thanh toán</p>
                                            <small class="text-success" id="successRate"></small>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-6 col-md-3">
                                    <div class="summary-stat">
                                        <div class="stat-content">
                                            <strong class="h4" id="summaryCanceled">0</strong>
                                            <p>Đã hủy</p>
                                            <small class="text-danger" id="cancelRate"></small>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Chart -->
                            <div class="chart-container" style="position: relative; height: 400px;">
                                <canvas id="userActivityChart"></canvas>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Export Modal -->
        <div class="modal fade" id="exportModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h2 class="h5 modal-title">
                            <i class="fas fa-file-excel me-2"></i>Xuất báo cáo Excel
                        </h2>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                    </div>
                    <div class="modal-body">
                        <form id="exportForm">
                            <div class="mb-3">
                                <label class="form-label fw-bold">
                                    <i class="fas fa-file-alt me-1"></i>Loại báo cáo
                                </label>
                                <select class="form-select" id="reportType" name="reportType" aria-label="Loại báo cáo">
                                    <option value="summary">Tổng quan (Thống kê tổng hợp)</option>
                                    <option value="users">Người dùng (Toàn hệ thống - không theo thời gian)</option>
                                    <option value="orders">Đơn hàng (Theo thời gian)</option>
                                    <option value="products">Sản phẩm (Theo thời gian)</option>
                                </select>
                                <div class="form-text" id="reportTypeHelp">
                                    <i class="fas fa-info-circle"></i>
                                    <span id="reportTypeDescription">Chọn loại báo cáo phù hợp với nhu cầu của
                                        bạn</span>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label fw-bold">
                                            <i class="fas fa-calendar-alt me-1"></i>Từ ngày
                                        </label>
                                        <input type="date" class="form-control" aria-label="Từ ngày" id="startDate" name="startDate">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-3">
                                        <label class="form-label fw-bold">
                                            <i class="fas fa-calendar-check me-1"></i>Đến ngày
                                        </label>
                                        <input type="date" class="form-control" aria-label="Đến ngày" id="endDate" name="endDate">
                                    </div>
                                </div>
                            </div>

                        </form>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="button" class="btn btn-success" onclick="exportExcel()">
                            <i class="fas fa-download me-1"></i>Tải xuống
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Chart.js Library -->
        <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>

        <!-- Dashboard Chart Script -->
        <script>
            let chartInstance = null;

            // Load chart data when page loads
            document.addEventListener('DOMContentLoaded', function () {
                loadChartData();

                // Set default dates (last 30 days)
                const today = new Date();
                const lastMonth = new Date(today);
                lastMonth.setMonth(lastMonth.getMonth() - 1);

                document.getElementById('endDate').valueAsDate = today;
                document.getElementById('startDate').valueAsDate = lastMonth;

                // Add report type change listener
                document.getElementById('reportType').addEventListener('change', function () {
                    updateReportTypeDescription(this.value);
                });
            });

            function loadChartData() {
                const period = document.getElementById('activityPeriod').value;

                fetch('/api/admin/dashboard/user-activity-chart?period=' + period + '&v=' + Date.now())
                    .then(response => response.json())
                    .then(data => {
                        console.log('Chart data loaded:', data); // Debug log
                        renderChart(data);
                        updateSummary(data.summary);
                    })
                    .catch(error => {
                        console.error('Error loading chart data:', error);
                    });
            }

            function updateSummary(summary) {
                if (!summary) return;

                document.getElementById('chartSummary').style.display = 'flex';
                document.getElementById('summaryTotalOrders').textContent = summary.totalOrders.toLocaleString();
                document.getElementById('summaryPending').textContent = summary.totalPending.toLocaleString();
                document.getElementById('summaryPaid').textContent = summary.totalPaid.toLocaleString();
                document.getElementById('summaryCanceled').textContent = summary.totalCanceled.toLocaleString();

                document.getElementById('successRate').textContent =
                    summary.successRate.toFixed(1) + '% thành công';
                document.getElementById('cancelRate').textContent =
                    summary.cancelRate.toFixed(1) + '% hủy';
            }

            function renderChart(data) {
                const ctx = document.getElementById('userActivityChart').getContext('2d');

                // Destroy existing chart if exists
                if (chartInstance) {
                    chartInstance.destroy();
                }

                chartInstance = new Chart(ctx, {
                    type: 'line',
                    data: {
                        labels: data.labels,
                        datasets: [
                            {
                                label: 'Đơn chờ xử lý',
                                data: data.pendingOrders,
                                borderColor: getComputedStyle(document.documentElement).getPropertyValue("--warning").trim(),
                                backgroundColor: getComputedStyle(document.documentElement).getPropertyValue("--chart-warning").trim(),
                                borderWidth: 2,
                                tension: 0.4,
                                fill: true,
                                pointRadius: 3,
                                pointHoverRadius: 5
                            },
                            {
                                label: 'Đơn đã thanh toán',
                                data: data.paidOrders,
                                borderColor: getComputedStyle(document.documentElement).getPropertyValue("--info").trim(),
                                backgroundColor: getComputedStyle(document.documentElement).getPropertyValue("--chart-info").trim(),
                                borderWidth: 2,
                                tension: 0.4,
                                fill: true,
                                pointRadius: 3,
                                pointHoverRadius: 5
                            },
                            {
                                label: 'Đơn đã hủy',
                                data: data.canceledOrders,
                                borderColor: getComputedStyle(document.documentElement).getPropertyValue("--error").trim(),
                                backgroundColor: getComputedStyle(document.documentElement).getPropertyValue("--chart-error").trim(),
                                borderWidth: 2,
                                tension: 0.4,
                                fill: true,
                                pointRadius: 3,
                                pointHoverRadius: 5
                            }
                        ]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: {
                                position: 'top',
                                labels: {
                                    usePointStyle: true,
                                    padding: 15,
                                    font: {
                                        size: 12
                                    }
                                }
                            },
                            title: {
                                display: false
                            },
                            tooltip: {
                                mode: 'index',
                                intersect: false,
                                backgroundColor: getComputedStyle(document.documentElement).getPropertyValue("--awning-slate").trim(),
                                padding: 12,
                                titleFont: {
                                    size: 14
                                },
                                bodyFont: {
                                    size: 13
                                },
                                callbacks: {
                                    label: function (context) {
                                        let label = context.dataset.label || '';
                                        if (label) {
                                            label += ': ';
                                        }
                                        if (context.parsed.y !== null) {
                                            label += context.parsed.y + ' đơn';
                                        }
                                        return label;
                                    }
                                }
                            }
                        },
                        scales: {
                            y: {
                                beginAtZero: true,
                                ticks: {
                                    stepSize: 1,
                                    callback: function (value) {
                                        return Number.isInteger(value) ? value : '';
                                    }
                                },
                                title: {
                                    display: true,
                                    text: 'Số lượng đơn hàng',
                                    font: {
                                        size: 13,
                                        weight: 'bold'
                                    }
                                },
                                grid: {
                                    drawBorder: false
                                }
                            },
                            x: {
                                grid: {
                                    display: false
                                }
                            }
                        },
                        interaction: {
                            mode: 'nearest',
                            axis: 'x',
                            intersect: false
                        }
                    }
                });
            }

            function openExportModal() {
                const modal = new bootstrap.Modal(document.getElementById('exportModal'));
                modal.show();
                updateReportTypeDescription('all'); // Set default description
            }

            function updateReportTypeDescription(reportType) {
                const descElement = document.getElementById('reportTypeDescription');
                const descriptions = {
                    'summary': 'Xuất bảng thống kê tổng hợp về đơn hàng, sản phẩm và người dùng',
                    'users': 'Xuất danh sách tất cả người dùng (không phụ thuộc vào thời gian chọn)',
                    'orders': 'Xuất danh sách đơn hàng chi tiết trong khoảng thời gian đã chọn',
                    'products': 'Xuất danh sách sản phẩm chi tiết trong khoảng thời gian đã chọn'
                };
                descElement.textContent = descriptions[reportType] || descriptions['summary'];
            }

            function exportExcel() {
                const reportType = document.getElementById('reportType').value;
                const startDate = document.getElementById('startDate').value;
                const endDate = document.getElementById('endDate').value;

                if (!startDate || !endDate) {
                    alert('Vui lòng chọn khoảng thời gian');
                    return;
                }

                // Build URL with parameters
                let url = '/api/admin/dashboard/export-report?reportType=' + reportType;
                if (startDate) url += '&startDate=' + startDate;
                if (endDate) url += '&endDate=' + endDate;

                // Download file
                window.location.href = url;

                // Close modal after a short delay
                setTimeout(() => {
                    bootstrap.Modal.getInstance(document.getElementById('exportModal')).hide();
                }, 500);
            }
        </script>

        <style>
            .dashboard-card {
                background: var(--paper);
                border-radius: 8px;
                box-shadow: none;
                margin-bottom: 20px;
            }

            .dashboard-card .card-header {
                padding: 15px 0;
                border-bottom: 1px solid var(--line);
                background: transparent;
            }

            .dashboard-card .card-title {
                margin: 0;
                font-size: 1.1rem;
                font-weight: 600;
                color: var(--ink);
            }

            .dashboard-card .card-body {
                padding: 0;
            }

            .chart-container {
                position: relative;
            }

            .card-tools .form-select {
                width: auto;
                min-width: 126px;
                padding-right: 36px;
            }

            #chartSummary {
                padding: 15px 0;
                border-bottom: 1px solid var(--line);
                margin-bottom: 20px;
            }

            .summary-stat .stat-content {
                display: flex;
                flex-direction: column;
                gap: 4px;
                padding-block: 6px;
            }

            .summary-stat .stat-content .h4 {
                margin: 0;
                font-weight: 700;
                color: var(--ink);
                font-variant-numeric: tabular-nums;
            }

            .summary-stat .stat-content p {
                order: -1;
                margin: 0;
                font-size: 13px;
                color: var(--soft);
            }

            .summary-stat .stat-content small {
                font-size: 12px;
                font-weight: 600;
            }

            /* Export Modal Styles */
            #reportTypeHelp {
                margin-top: 8px;
                padding: 8px 12px;
                background: var(--tint);
                border-left: 0;
                border-radius: 4px;
                font-size: 13px;
                color: var(--info);
            }

            #reportTypeHelp i {
                color: var(--info);
            }

            .form-label.fw-bold {
                color: var(--ink);
                margin-bottom: 8px;
            }

            .form-label.fw-bold i {
                color: var(--action);
            }

            .alert-info ul {
                padding-left: 20px;
            }

            .alert-info ul li {
                margin-bottom: 4px;
            }

            .form-select {
                font-size: 14px;
                padding: 10px 12px;
            }

            .form-select:focus {
                border-color: var(--info);
                box-shadow: none;
            }
        </style>