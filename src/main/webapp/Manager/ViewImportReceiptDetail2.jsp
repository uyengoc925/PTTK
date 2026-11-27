<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.ImportReceipt2DAO, dao.ImportReceiptDetai2DAO, model.ImportReceipt2, model.ImportReceiptDetail2, java.util.List, java.time.format.DateTimeFormatter" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setLocale value="vi_VN"/>
<%
    int idReceipt = Integer.parseInt(request.getParameter("idReceipt"));
    int idSupplier = Integer.parseInt(request.getParameter("idSupplier"));
    String startDateStr = request.getParameter("startDate");
    String endDateStr = request.getParameter("endDate");

    ImportReceipt2DAO receiptDAO = new ImportReceipt2DAO();
    ImportReceipt2 receipt = receiptDAO.getImportReceipt(idReceipt);

    ImportReceiptDetai2DAO detailDAO = new ImportReceiptDetai2DAO();
    List<ImportReceiptDetail2> listDetails = detailDAO.getImportReceiptDetail(idReceipt);

    int totalQuantity = 0;
    double grandTotal = 0;
    for (ImportReceiptDetail2 d : listDetails) {
        totalQuantity += d.getImportQuantity();
        grandTotal += d.getImportQuantity() * d.getImportUnitPrice();

    }

    DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    String formattedDateTime = receipt.getImportDateTime().format(dtf);
    String receiptCode = "PN" + String.format("%06d", receipt.getId());
    request.setAttribute("receiptCode", receiptCode);

    request.setAttribute("receipt", receipt);
    request.setAttribute("listDetails", listDetails);
    request.setAttribute("formattedDateTime", formattedDateTime);
    request.setAttribute("totalQuantity", totalQuantity);
    request.setAttribute("grandTotal", grandTotal);
    request.setAttribute("idSupplier", idSupplier);
    request.setAttribute("startDate", startDateStr);
    request.setAttribute("endDate", endDateStr);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hóa đơn nhập kho chi tiết</title>
    <style>
        /*<!-- padding: cach ở strong */
        /*margin: cách ở người */
        /*color: màu chữ */
        /*background-color: màu nền */
        /*justify-content: space-between  : để căn chỉnh giữa
        */

        body { font-family: Arial, sans-serif; margin: 20px 40px; color: #333; }
        h2 { color: #002B66; text-align: center; text-transform: uppercase; margin-bottom: 25px; }
        .invoice-info { display: flex; justify-content: space-between; gap: 20px; margin-bottom: 20px; clear: both; }
        .info-box { width: 50%; }
        .info-box h3 { margin: 0 0 8px 0; font-size: 15px; color: #002B66; text-transform: uppercase; }
        .info-table { width: 100%; border-collapse: collapse; border: none; }
        .info-table th { background-color: #FFF; color: #002B66; padding: 2px 10px 2px 0; font-size: 14px; text-align: left; width: 38%; border: none; line-height: 1.4; }
        .info-table td { padding: 2px 0; font-size: 14px; text-align: left; background-color: #fff; border: none; line-height: 1.4; }
        .info-table tr:nth-child(even) { background-color: transparent; }
        .btn-back { background-color: #5B9BD5; color: white; border: none; padding: 8px 25px; font-weight: bold; text-decoration: none; border-radius: 3px; float: right; margin-bottom: 15px; }
        table { width: 100%; border-collapse: collapse; clear: both; }
        th { background-color: #002B66; color: white; padding: 10px; border: 1px solid #ccc; font-size: 14px; }
        td { padding: 10px; border: 1px solid #ccc; text-align: center; font-size: 14px; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .total-row { font-weight: bold; background-color: #e6f0ff !important; }
    </style>
</head>
<body>
<h2>HÓA ĐƠN NHẬP KHO CHI TIẾT</h2>

<a href="ViewSupplierImportHistory2.jsp?idSupplier=${idSupplier}&startDate=${startDate}&endDate=${endDate}" class="btn-back">Quay lại</a>

<div class="invoice-info">
    <!-- Bảng thông tin nhà cung cấp -->
    <div class="info-box">
        <h3>Thông tin nhà cung cấp</h3>
        <table class="info-table">
            <tr>
                <th>Mã nhà cung cấp</th>
                <td>NCC<fmt:formatNumber value="${receipt.supplier.id}" pattern="000000"/></td>
            </tr>
            <tr>
                <th>Tên nhà cung cấp</th>
                <td>${receipt.supplier.supplierName}</td>
            </tr>
            <tr>
                <th>Địa chỉ</th>
                <td>${receipt.supplier.address}</td>
            </tr>
            <tr>
                <th>Mã số thuế</th>
                <td>${receipt.supplier.taxCode}</td>
            </tr>
            <tr>
                <th>Số điện thoại</th>
                <td>${receipt.supplier.phoneNumber}</td>
            </tr>
        </table>
    </div>

    <!-- Bảng thông tin phiếu nhập -->
    <div class="info-box">
        <h3>Thông tin phiếu nhập</h3>
        <table class="info-table">
            <tr>
                <th>Mã phiếu nhập</th>
                <td>${receiptCode}</td>
            </tr>
            <tr>
                <th>Thời gian nhập kho</th>
                <td>${formattedDateTime}</td>
            </tr>
            <tr>
                <th>Nhân viên nhập kho</th>
                <td>${receipt.warehouseStaff.fullName} (NV<fmt:formatNumber value="${receipt.warehouseStaff.id}" pattern="000000"/>)</td>
            </tr>
        </table>
    </div>
</div>

<table>
    <thead>
    <tr>
        <th>STT</th>
        <th>Mã phụ tùng</th>
        <th>Tên phụ tùng</th>
        <th>Đơn vị tính</th>
        <th>SL nhập</th>
        <th>Đơn giá nhập (VNĐ)</th>
        <th>Thành tiền (VNĐ)</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="detail" items="${listDetails}" varStatus="loop">
        <tr>
            <td>${loop.index + 1}</td>
            <td>PT<fmt:formatNumber value="${detail.sparePart.id}" pattern="000000"/></td>
            <td style="text-align: left;">${detail.sparePart.partName}</td>
            <td>${detail.sparePart.unit}</td>
            <td style="text-align: right;">${detail.importQuantity}</td>
            <td style="text-align: right;"><fmt:formatNumber value="${detail.importUnitPrice}" type="number" groupingUsed="true"/></td>
            <td style="text-align: right;"><fmt:formatNumber value="${detail.importQuantity * detail.importUnitPrice}" type="number" groupingUsed="true"/></td>      </tr>
    </c:forEach>
    <tr class="total-row">
        <td colspan="4" style="text-align: left;">TỔNG CỘNG</td>
        <td style="text-align: right;">${totalQuantity}</td>
        <td></td>
        <td style="text-align: right;"><fmt:formatNumber value="${grandTotal}" type="number" groupingUsed="true"/></td>
    </tr>
    </tbody>
</table>
</body>
</html>