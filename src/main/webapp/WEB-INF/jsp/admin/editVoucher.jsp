<%--
    Document   : editVoucher
    Created on : 17 Oct 2025, 11:29:47
    Author     : Tran Gia Dat - CE190694
--%>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Voucher</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/css/dashboard.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/styles/manage.css">

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        body { background-color: #f9fafb; }
        .widget-box { background: #ffffff; border-radius: 12px; box-shadow: 0 4px 12px rgba(0,0,0,0.05); padding: 24px; margin-bottom: 24px; }
        .widget-box h5 { font-weight: 600; margin-bottom: 20px; color: #343a40; border-bottom: 1px solid #e9ecef; padding-bottom: 12px; }
        .main-layout { display: grid; grid-template-columns: 2fr 1fr; gap: 24px; }
        .form-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; }
        .form-group.full-width { grid-column: 1 / -1; }
        .form-group label { display: block; color: #495057; margin-bottom: 8px; font-size: 14px; font-weight: 500; }
        .form-group input[type="text"], .form-group input[type="number"], .form-group input[type="date"], .form-group textarea { width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 8px; font-size: 14px; }
        .form-group input:focus, .form-group textarea:focus { border-color: #435EBE; box-shadow: 0 0 0 0.2rem rgba(67, 94, 190, 0.25); outline: none; }
        .btn { border-radius: 8px; font-weight: 500; padding: 10px 18px; border: none; cursor: pointer; text-decoration: none; display: inline-flex; align-items: center; justify-content: center; gap: 8px; width: 100%; margin-bottom: 12px; }
        .btn-primary { background-color: #435EBE; color: #fff; }
        .btn-secondary { background-color: #e9ecef; color: #495057; }
        .btn-danger { background-color: #e74c3c; color: white; }
        .btn-danger-outline { background-color: transparent; color: #e74c3c; border: 1px solid #e74c3c; }
        .error-message{ background:#f8d7da; color:#721c24; border:1px solid #f5c6cb; padding:12px; border-radius:8px; margin-bottom:20px; }
        .field-error { color: #dc3545; font-size: 12px; margin-top: 6px; display: block; }

        /* Highlight input fields with errors */
        .form-group.has-error input,
        .form-group.has-error textarea {
            border-color: #dc3545 !important;
            background-color: #fff5f5;
        }
        .form-group.has-error input:focus,
        .form-group.has-error textarea:focus {
            border-color: #dc3545 !important;
            box-shadow: 0 0 0 0.2rem rgba(220, 53, 69, 0.25) !important;
        }

        .toggle-switch { position: relative; display: inline-block; width: 50px; height: 28px; }
        .toggle-switch input { opacity: 0; width: 0; height: 0; }
        .slider { position: absolute; cursor: pointer; top: 0; left: 0; right: 0; bottom: 0; background-color: #ccc; transition: .4s; border-radius: 28px; }
        .slider:before { position: absolute; content: ""; height: 20px; width: 20px; left: 4px; bottom: 4px; background-color: white; transition: .4s; border-radius: 50%; }
        input:checked + .slider { background-color: #1abc9c; }
        input:checked + .slider:before { transform: translateX(22px); }
        @media(max-width: 992px) { .main-layout { grid-template-columns: 1fr; } }
        @media(max-width: 768px) { .form-grid { grid-template-columns: 1fr; } }

        /* --- CSS FOR DELETE MODAL --- */
        .modal-overlay { position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0, 0, 0, 0.6); z-index: 1000; display: none; align-items: center; justify-content: center; }
        .modal-box { background: white; padding: 30px; border-radius: 12px; width: 100%; max-width: 450px; text-align: center; box-shadow: 0 5px 15px rgba(0,0,0,0.3); }
        .modal-box .icon { font-size: 48px; color: #e74c3c; margin-bottom: 15px; }
        .modal-box h4 { font-weight: 600; margin-bottom: 10px; color: #2c3e50; }
        .modal-box p { color: #7f8c8d; margin-bottom: 25px; }
        .modal-actions { display: flex; gap: 15px; justify-content: center; }
        .modal-actions .btn { width: auto; padding: 10px 25px; }
    </style>
</head>
<body class="ttr-opened-sidebar ttr-pinned-sidebar">
<jsp:include page="/components/common/sidebar.jsp"/>

<c:set var="errors" value="${requestScope.errors}" />
<c:set var="error" value="${requestScope.error}" />
<c:set var="submitted" value="${requestScope.submitted}" />

<div id="content-area" class="main-content">
    <main class="ttr-wrapper">
        <div class="container-fluid">
            <div class="db-breadcrumb">
                <h4 class="breadcrumb-title">Edit Voucher</h4>
            </div>

            <c:if test="${not empty error}"><div class="error-message">${error}</div></c:if>

            <c:if test="${empty voucher}">
                <div class="widget-box">Voucher not found. <a href="${pageContext.request.contextPath}/managevouchers">Back to list</a></div>
            </c:if>

            <c:if test="${not empty voucher}">
                <form method="post" action="${pageContext.request.contextPath}/updatevoucher">
                    <input type="hidden" name="voucherId" value="${voucher.voucherID}"/>
                    <div class="main-layout">
                        <div class="form-column">
                            <div class="widget-box">
                                <h5><i class="fa fa-ticket"></i> Voucher Information</h5>
                                <div class="form-grid">
                                    <div class="form-group ${not empty errors['name'] ? 'has-error' : ''}">
                                        <label>Voucher Name</label>
                                        <input type="text" name="name" required value="${submitted ? fn:escapeXml(param.name) : voucher.name}" />
                                        <c:if test="${not empty errors['name']}"><div class="field-error">${errors['name']}</div></c:if>
                                    </div>
                                    <div class="form-group ${not empty errors['code'] ? 'has-error' : ''}">
                                        <label>Voucher Code</label>
                                        <input type="text" name="code" required value="${submitted ? fn:escapeXml(param.code) : voucher.code}" />
                                        <c:if test="${not empty errors['code']}"><div class="field-error">${errors['code']}</div></c:if>
                                    </div>
                                    <div class="form-group ${not empty errors['discountPercentage'] ? 'has-error' : ''}">
                                        <label>Discount Percentage (%)</label>
                                        <input type="number" name="discountPercentage" step="0.01" min="0" max="100" value="${submitted ? param.discountPercentage : voucher.discountPercentage}" />
                                        <c:if test="${not empty errors['discountPercentage']}"><div class="field-error">${errors['discountPercentage']}</div></c:if>
                                    </div>
                                    <div class="form-group ${not empty errors['maxReducing'] ? 'has-error' : ''}">
                                        <label>Max Discount Amount (VND)</label>
                                        <input type="number" name="maxReducing" step="0.01" min="0" value="${submitted ? param.maxReducing : voucher.maxReducing}" />
                                        <c:if test="${not empty errors['maxReducing']}"><div class="field-error">${errors['maxReducing']}</div></c:if>
                                    </div>
                                    <div class="form-group ${not empty errors['quantity'] ? 'has-error' : ''}">
                                        <label>Quantity</label>
                                        <input type="number" name="quantity" min="0" value="${submitted ? param.quantity : voucher.quantity}" />
                                        <c:if test="${not empty errors['quantity']}"><div class="field-error">${errors['quantity']}</div></c:if>
                                    </div>
                                    <c:set var="startStr"><fmt:formatDate value="${voucher.startDate}" pattern="yyyy-MM-dd"/></c:set>
                                    <div class="form-group ${not empty errors['startDate'] ? 'has-error' : ''}">
                                        <label>Start Date</label>
                                        <input type="date" name="startDate" value="${submitted ? param.startDate : startStr}" />
                                        <c:if test="${not empty errors['startDate']}"><div class="field-error">${errors['startDate']}</div></c:if>
                                    </div>
                                    <c:set var="expiryStr"><fmt:formatDate value="${voucher.expiryDate}" pattern="yyyy-MM-dd"/></c:set>
                                    <div class="form-group ${not empty errors['expiryDate'] ? 'has-error' : ''}">
                                        <label>Expiry Date</label>
                                        <input type="date" name="expiryDate" value="${submitted ? param.expiryDate : expiryStr}" />
                                        <c:if test="${not empty errors['expiryDate']}"><div class="field-error">${errors['expiryDate']}</div></c:if>
                                    </div>
                                    <div class="form-group ${not empty errors['minOrderValue'] ? 'has-error' : ''}">
                                        <label>Minimum Order Value (VND)</label>
                                        <input type="number" name="minOrderValue" step="0.01" min="0" value="${submitted ? param.minOrderValue : voucher.minOrderValue}" />
                                        <c:if test="${not empty errors['minOrderValue']}"><div class="field-error">${errors['minOrderValue']}</div></c:if>
                                    </div>
                                    <div class="form-group ${not empty errors['maxUsagePerUser'] ? 'has-error' : ''}">
                                        <label>Max Usage Per User</label>
                                        <input type="number" name="maxUsagePerUser" min="0" value="${submitted ? param.maxUsagePerUser : voucher.maxUsagePerUser}" />
                                        <c:if test="${not empty errors['maxUsagePerUser']}"><div class="field-error">${errors['maxUsagePerUser']}</div></c:if>
                                    </div>
                                    <div class="form-group full-width ${not empty errors['description'] ? 'has-error' : ''}">
                                        <label>Description</label>
                                        <textarea name="description" rows="4">${submitted ? fn:escapeXml(param.description) : voucher.description}</textarea>
                                        <c:if test="${not empty errors['description']}"><div class="field-error">${errors['description']}</div></c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="action-column">
                            <div class="widget-box">
                                <h5><i class="fa fa-cog"></i> Actions</h5>
                                <div class="form-group">
                                    <label>Status</label>
                                    <label class="toggle-switch">
                                        <input type="checkbox" name="active" value="true" <c:if test='${submitted ? (param.active == "true" || param.active == "on") : voucher.active}'>checked</c:if> >
                                        <span class="slider"></span>
                                    </label>
                                </div>
                                <button type="submit" class="btn btn-primary"><i class="fa fa-save"></i> Save Changes</button>
                                <a href="${pageContext.request.contextPath}/managevouchers" class="btn btn-secondary"><i class="fa fa-times"></i> Cancel</a>
                                <button type="button" id="delete-voucher-btn" class="btn btn-danger-outline" style="margin-top: 20px;"><i class="fa fa-trash-alt"></i> Delete Voucher</button>
                            </div>
                        </div>
                    </div>
                </form>

                <form id="delete-form" method="post" action="${pageContext.request.contextPath}/deletevoucher" style="display: none;">
                    <input type="hidden" name="voucherId" value="${voucher.voucherID}"/>
                </form>
            </c:if>
        </div>
    </main>
</div>

<div id="delete-modal" class="modal-overlay">
    <div class="modal-box">
        <div class="icon"><i class="fa fa-exclamation-triangle"></i></div>
        <h4>Confirm Deletion</h4>
        <p>Are you sure you want to permanently delete this voucher? This action cannot be undone.</p>
        <div class="modal-actions">
            <button id="cancel-delete-btn" class="btn btn-secondary">Cancel</button>
            <button id="confirm-delete-btn" class="btn btn-danger">Confirm Delete</button>
        </div>
    </div>
</div>


<script>
    document.addEventListener('DOMContentLoaded', function() {
        const deleteModal = document.getElementById('delete-modal');
        const openModalBtn = document.getElementById('delete-voucher-btn');
        const closeModalBtn = document.getElementById('cancel-delete-btn');
        const confirmDeleteBtn = document.getElementById('confirm-delete-btn');
        const deleteForm = document.getElementById('delete-form');

        // Function to show the modal
        const showModal = () => {
            deleteModal.style.display = 'flex';
        };

        // Function to hide the modal
        const hideModal = () => {
            deleteModal.style.display = 'none';
        };

        // Event listeners
        openModalBtn.addEventListener('click', showModal);
        closeModalBtn.addEventListener('click', hideModal);

        // Hide modal if user clicks on the overlay
        deleteModal.addEventListener('click', function(event) {
            if (event.target === deleteModal) {
                hideModal();
            }
        });

        // Handle the final delete confirmation
        confirmDeleteBtn.addEventListener('click', function() {
            deleteForm.submit();
        });

        // Remove error highlighting when user starts typing in any field
        var allInputs = document.querySelectorAll('input[type="text"], input[type="number"], input[type="date"], textarea');

        allInputs.forEach(function(input) {
            input.addEventListener('input', function() {
                var formGroup = input.closest('.form-group');
                if (formGroup && formGroup.classList.contains('has-error')) {
                    // Hide all error messages in this form group
                    var errorDivs = formGroup.querySelectorAll('.field-error');
                    errorDivs.forEach(function(errorDiv) {
                        errorDiv.style.display = 'none';
                    });
                    // Remove has-error class
                    formGroup.classList.remove('has-error');
                }
            });

            input.addEventListener('focus', function() {
                var formGroup = input.closest('.form-group');
                if (formGroup && formGroup.classList.contains('has-error')) {
                    // Hide all error messages in this form group
                    var errorDivs = formGroup.querySelectorAll('.field-error');
                    errorDivs.forEach(function(errorDiv) {
                        errorDiv.style.display = 'none';
                    });
                    formGroup.classList.remove('has-error');
                }
            });
        });
    });
</script>
<script>
// Client-side validation for Edit Voucher: required fields + money fields (English messages)
(function(){
  function $(sel, ctx){ return (ctx||document).querySelector(sel); }
  function $all(sel, ctx){ return Array.prototype.slice.call((ctx||document).querySelectorAll(sel)); }
  function getForm(){ return document.querySelector('form[action$="/updatevoucher"]') || document.querySelector('form'); }
  function ensureClientErrorEl(group){
    var el = group.querySelector('.field-error[data-client]');
    if (!el) {
      el = document.createElement('div');
      el.className = 'field-error';
      el.setAttribute('data-client','');
      group.appendChild(el);
    }
    return el;
  }
  function showError(input, msg){
    if (!input) return;
    var group = input.closest('.form-group');
    if (!group) return;
    var err = ensureClientErrorEl(group);
    err.textContent = msg;
    err.style.display = 'block';
    group.classList.add('has-error');
  }
  function hideClientError(input){
    if (!input) return;
    var group = input.closest('.form-group');
    if (!group) return;
    var err = group.querySelector('.field-error[data-client]');
    if (err) {
      err.style.display = 'none';
      err.textContent = '';
    }
    // Only check server-side errors (without data-client attribute)
    var anyVisible = $all('.field-error:not([data-client])', group).some(function(e){
      return e.style.display !== 'none' && e.textContent.trim() !== '';
    });
    if (!anyVisible) {
      group.classList.remove('has-error');
    }
  }
  function isMultipleOf(value, step){
    if (!step) return true;
    var v = Number(value);
    var s = Number(step);
    if (!isFinite(v) || !isFinite(s) || s === 0) return true;
    // For very small steps (like 0.01), be more lenient with floating point errors
    var tolerance = s < 1 ? 1e-6 : 1e-9;
    return Math.abs(v % s) < tolerance;
  }
  var touchedFields = new Set();

  function validateField(input, isSubmit){
    if (!input) return true;
    var valid = true;
    var minEl = $('input[name="minOrderValue"]');
    var maxEl = $('input[name="maxReducing"]');

    hideClientError(input);

    var val = (input.value || '').trim();
    var fieldName = input.name || input.id;

    // Required field check
    var requiredFields = ['name', 'code', 'discountPercentage', 'minOrderValue', 'maxReducing', 'quantity', 'startDate', 'expiryDate', 'maxUsagePerUser'];
    if (requiredFields.indexOf(fieldName) >= 0) {
      if (val === '') {
        var msgs = {
          'name': 'Voucher Name is required.',
          'code': 'Voucher Code is required.',
          'discountPercentage': 'Discount Percentage is required.',
          'minOrderValue': 'Minimum Order Value is required.',
          'maxReducing': 'Max Discount Amount is required.',
          'quantity': 'Quantity is required.',
          'startDate': 'Start Date is required.',
          'expiryDate': 'Expiry Date is required.',
          'maxUsagePerUser': 'Max Usage Per User is required.'
        };
        showError(input, msgs[fieldName]);
        return false;
      }
    }

    // Specific validations
    if (fieldName === 'discountPercentage' && val !== '') {
      var dpNum = Number(val);
      if (!isFinite(dpNum)) { showError(input, 'Please enter a valid number.'); valid = false; }
      else if (dpNum < 0 || dpNum > 100) { showError(input, 'Discount Percentage must be between 0 and 100.'); valid = false; }
    }

    if (fieldName === 'quantity' && val !== '') {
      var qn = Number(val);
      if (!isFinite(qn)) { showError(input, 'Please enter a valid number.'); valid = false; }
      else if (qn < 0) { showError(input, 'Quantity must be 0 or greater.'); valid = false; }
    }

    if (fieldName === 'maxUsagePerUser' && val !== '') {
      var mn = Number(val);
      if (!isFinite(mn)) { showError(input, 'Please enter a valid number.'); valid = false; }
      else if (mn < 0) { showError(input, 'Max Usage Per User must be 0 or greater.'); valid = false; }
    }

    var UPPER = 1000000000;
    if (fieldName === 'minOrderValue' && val !== '') {
      var minVal = Number(val);
      if (!isFinite(minVal)) { showError(input, 'Please enter a valid number.'); valid = false; }
      else if (minVal < 0) { showError(input, 'Value must be greater than or equal to 0 đ.'); valid = false; }
      else if (minVal > UPPER) { showError(input, 'Value is too large (maximum 1,000,000,000 đ).'); valid = false; }
    }

    if (fieldName === 'maxReducing' && val !== '') {
      var maxVal = Number(val);
      if (!isFinite(maxVal)) { showError(input, 'Please enter a valid number.'); valid = false; }
      else if (maxVal < 0) { showError(input, 'Value must be greater than or equal to 0 đ.'); valid = false; }
      else if (maxVal > UPPER) { showError(input, 'Value is too large (maximum 1,000,000,000 đ).'); valid = false; }
    }

    // Cross-field validation (only on submit or if both touched)
    if ((isSubmit || (touchedFields.has('minOrderValue') && touchedFields.has('maxReducing'))) && minEl && maxEl) {
      var minRaw = minEl.value ? minEl.value.trim() : '';
      var maxRaw = maxEl.value ? maxEl.value.trim() : '';
      if (minRaw !== '' && maxRaw !== '') {
        var min = Number(minRaw);
        var max = Number(maxRaw);
        if (isFinite(min) && isFinite(max) && max > min) {
          if (fieldName === 'maxReducing' || isSubmit) {
            showError(maxEl, 'Max Discount Amount cannot be greater than Minimum Order Value.');
            valid = false;
          }
        }
      }
    }

    return valid;
  }

  function validateAll(){
    var form = getForm();
    if (!form) return true;
    var valid = true;

    var fields = [
      $('input[name="name"]'), $('input[name="code"]'), $('input[name="discountPercentage"]'),
      $('input[name="minOrderValue"]'), $('input[name="maxReducing"]'), $('input[name="quantity"]'),
      $('input[name="startDate"]'), $('input[name="expiryDate"]'), $('input[name="maxUsagePerUser"]')
    ];

    fields.forEach(function(f){
      if (f && !validateField(f, true)) {
        valid = false;
      }
    });

    return valid;
  }

  document.addEventListener('DOMContentLoaded', function(){
    var form = getForm();
    if (!form) return;

    var allFields = ['name','code','discountPercentage','minOrderValue','maxReducing','quantity','startDate','expiryDate','maxUsagePerUser'];

    allFields.forEach(function(fieldName){
      var el = document.querySelector('input[name="'+fieldName+'"]');
      if (!el) return;

      el.addEventListener('input', function(){
        touchedFields.add(fieldName);
        validateField(this, false);
      });

      el.addEventListener('blur', function(){
        touchedFields.add(fieldName);
        validateField(this, false);
      });
    });

    form.addEventListener('submit', function(e){
      if (!validateAll()){
        e.preventDefault();
        var firstErr = document.querySelector('.form-group.has-error');
        if (firstErr && typeof firstErr.scrollIntoView === 'function') {
          firstErr.scrollIntoView({behavior:'smooth', block:'center'});
        }
      }
    });
  });
})();
</script>
</body>
</html>

