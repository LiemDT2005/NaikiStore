<%--
    Document   : addVoucher
    Created on : 16 Oct 2025, 14:46:13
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
    <title>Add New Voucher</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/assets/css/dashboard.css">
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/styles/manage.css">

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        body {
            background-color: #f9fafb;
        }

        .widget-box {
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            padding: 24px;
            margin-bottom: 24px;
        }

        .widget-box h5 {
            font-weight: 600;
            margin-bottom: 20px;
            color: #343a40;
            border-bottom: 1px solid #e9ecef;
            padding-bottom: 12px;
        }

        .main-layout {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 24px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-group label {
            display: block;
            color: #495057;
            margin-bottom: 8px;
            font-size: 14px;
            font-weight: 500;
        }

        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group input[type="date"],
        .form-group textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #ced4da;
            border-radius: 8px;
            transition: border-color .15s ease-in-out, box-shadow .15s ease-in-out;
            font-size: 14px;
        }

        .form-group input:focus, .form-group textarea:focus {
            border-color: #435EBE;
            box-shadow: 0 0 0 0.2rem rgba(67, 94, 190, 0.25);
            outline: none;
        }

        .btn {
            border-radius: 8px;
            font-weight: 500;
            padding: 10px 18px;
            border: none;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: 100%;
            margin-bottom: 12px;
        }
        .btn-primary {
            background-color: #435EBE;
            color: #fff;
        }
        .btn-secondary {
            background-color: #e9ecef;
            color: #495057;
        }

        .error-message {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .field-error {
            color: #dc3545;
            font-size: 12px;
            margin-top: 6px;
            display: block;
        }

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

        /* Toggle Switch */
        .toggle-switch { position: relative; display: inline-block; width: 50px; height: 28px; }
        .toggle-switch input { opacity: 0; width: 0; height: 0; }
        .slider { position: absolute; cursor: pointer; top: 0; left: 0; right: 0; bottom: 0; background-color: #ccc; transition: .4s; border-radius: 28px; }
        .slider:before { position: absolute; content: ""; height: 20px; width: 20px; left: 4px; bottom: 4px; background-color: white; transition: .4s; border-radius: 50%; }
        input:checked + .slider { background-color: #1abc9c; }
        input:checked + .slider:before { transform: translateX(22px); }

        @media(max-width: 992px) {
            .main-layout { grid-template-columns: 1fr; }
        }
        @media(max-width: 768px) {
            .form-grid { grid-template-columns: 1fr; }
        }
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
                <h4 class="breadcrumb-title">Add New Voucher</h4>
            </div>

            <c:if test="${not empty error}"><div class="error-message">${error}</div></c:if>

            <form method="post" action="${pageContext.request.contextPath}/addvoucher">
                <div class="main-layout">
                    <div class="form-column">
                        <div class="widget-box">
                            <h5><i class="fa fa-info-circle"></i> Voucher Details</h5>
                            <div class="form-group ${not empty errors['name'] ? 'has-error' : ''}">
                                <label for="name">Voucher Name</label>
                                <input type="text" id="name" name="name" required placeholder="e.g. New Customer Discount" value="${fn:escapeXml(param.name)}" />
                                <c:if test="${not empty errors['name']}"><div class="field-error">${errors['name']}</div></c:if>
                            </div>
                            <div class="form-group ${not empty errors['code'] ? 'has-error' : ''}">
                                <label for="code">Voucher Code</label>
                                <input type="text" id="code" name="code" required placeholder="e.g. HELLO2025" value="${fn:escapeXml(param.code)}" />
                                <c:if test="${not empty errors['code']}"><div class="field-error">${errors['code']}</div></c:if>
                            </div>
                            <div class="form-group ${not empty errors['description'] ? 'has-error' : ''}">
                                <label for="description">Description</label>
                                <textarea id="description" name="description" rows="4" placeholder="Briefly describe what this voucher is for.">${fn:escapeXml(param.description)}</textarea>
                                <c:if test="${not empty errors['description']}"><div class="field-error">${errors['description']}</div></c:if>
                            </div>
                        </div>

                        <div class="widget-box">
                            <h5><i class="fa fa-percent"></i> Discount Rules</h5>
                            <div class="form-grid">
                                <div class="form-group ${not empty errors['discountPercentage'] ? 'has-error' : ''}">
                                    <label for="discountPercentage">Discount Percentage (%)</label>
                                    <input type="number" id="discountPercentage" name="discountPercentage" step="0.01" min="0" max="100" placeholder="e.g. 10.5" value="${param.discountPercentage}" />
                                    <c:if test="${not empty errors['discountPercentage']}"><div class="field-error">${errors['discountPercentage']}</div></c:if>
                                </div>
                                <div class="form-group ${not empty errors['maxReducing'] ? 'has-error' : ''}">
                                    <label for="maxReducing">Max Discount Amount (đ)</label>
                                    <input type="number" id="maxReducing" name="maxReducing" step="1000" min="0" placeholder="e.g. 50000" value="${param.maxReducing}" />
                                    <c:if test="${not empty errors['maxReducing']}"><div class="field-error">${errors['maxReducing']}</div></c:if>
                                </div>
                                <div class="form-group full-width ${not empty errors['minOrderValue'] ? 'has-error' : ''}">
                                    <label for="minOrderValue">Minimum Order Value (đ)</label>
                                    <input type="number" id="minOrderValue" name="minOrderValue" step="1000" min="0" placeholder="e.g. 200000" value="${param.minOrderValue}" />
                                    <c:if test="${not empty errors['minOrderValue']}"><div class="field-error">${errors['minOrderValue']}</div></c:if>
                                </div>
                            </div>
                        </div>
                        <div class="widget-box">
                            <h5><i class="fa fa-tasks"></i> Availability & Limits</h5>
                            <div class="form-grid">
                                <div class="form-group ${not empty errors['quantity'] ? 'has-error' : ''}">
                                    <label for="quantity">Quantity</label>
                                    <input type="number" id="quantity" name="quantity" min="1" placeholder="e.g. 100" value="${param.quantity}" />
                                    <c:if test="${not empty errors['quantity']}"><div class="field-error">${errors['quantity']}</div></c:if>
                                </div>
                                <div class="form-group ${not empty errors['startDate'] ? 'has-error' : ''}">
                                    <label for="startDate">Start Date</label>
                                    <input type="date" id="startDate" name="startDate" value="${param.startDate}" />
                                    <c:if test="${not empty errors['startDate']}"><div class="field-error">${errors['startDate']}</div></c:if>
                                </div>
                                <div class="form-group ${not empty errors['expiryDate'] ? 'has-error' : ''}">
                                    <label for="expiryDate">Expiry Date</label>
                                    <input type="date" id="expiryDate" name="expiryDate" value="${param.expiryDate}" />
                                    <c:if test="${not empty errors['expiryDate']}"><div class="field-error">${errors['expiryDate']}</div></c:if>
                                </div>
                                <div class="form-group full-width ${not empty errors['maxUsagePerUser'] ? 'has-error' : ''}">
                                    <label for="maxUsagePerUser">Max Usage Per User</label>
                                    <input type="number" id="maxUsagePerUser" name="maxUsagePerUser" min="1" placeholder="e.g. 1" value="${param.maxUsagePerUser}" />
                                    <c:if test="${not empty errors['maxUsagePerUser']}"><div class="field-error">${errors['maxUsagePerUser']}</div></c:if>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="action-column">
                        <div class="widget-box">
                            <h5><i class="fa fa-cog"></i> Actions</h5>
                            <div class="form-group">
                                <label for="isActive">Status</label>
                                <label class="toggle-switch">
                                    <input type="checkbox" id="isActive" name="isActive" value="true" <c:if test='${submitted ? (param.isActive == "true" || param.isActive == "on") : true}'>checked</c:if> >
                                    <span class="slider"></span>
                                </label>
                            </div>
                            <button type="submit" class="btn btn-primary"><i class="fa fa-save"></i> Save Voucher</button>
                            <a href="${pageContext.request.contextPath}/managevouchers" class="btn btn-secondary"><i class="fa fa-times"></i> Cancel</a>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </main>
</div>

<script>
// Remove error highlighting when user starts typing in any field
document.addEventListener('DOMContentLoaded', function() {
  // Get all input and textarea fields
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

    // Also handle on focus for better UX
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
// Client-side validation for Min Order Value and Max Discount Amount + required fields (English messages)
(function(){
  function $(sel, ctx){ return (ctx||document).querySelector(sel); }
  function $all(sel, ctx){ return Array.prototype.slice.call((ctx||document).querySelectorAll(sel)); }
  function getForm(){ return document.querySelector('form[action$="/addvoucher"]') || document.querySelector('form'); }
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
    var minEl = $('#minOrderValue');
    var maxEl = $('#maxReducing');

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
      else if (qn < 1) { showError(input, 'Quantity must be at least 1.'); valid = false; }
    }

    if (fieldName === 'maxUsagePerUser' && val !== '') {
      var mn = Number(val);
      if (!isFinite(mn)) { showError(input, 'Please enter a valid number.'); valid = false; }
      else if (mn < 1) { showError(input, 'Max Usage Per User must be at least 1.'); valid = false; }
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
      $('#name'), $('#code'), $('#discountPercentage'),
      $('#minOrderValue'), $('#maxReducing'), $('#quantity'),
      $('#startDate'), $('#expiryDate'), $('#maxUsagePerUser')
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

    allFields.forEach(function(id){
      var el = document.getElementById(id);
      if (!el) return;

      el.addEventListener('input', function(){
        touchedFields.add(id);
        validateField(this, false);
      });

      el.addEventListener('blur', function(){
        touchedFields.add(id);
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