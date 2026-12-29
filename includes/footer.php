<?php
// This footer file requires the following variables to be defined in the parent scope:
// - $school_name, $school_motto, $school_address, $school_phone, $school_email, $school_website
// - $cartItems, $cartSubtotal, $cartCount
// - $order_confirmation
// - $flash
?>
<!-- ==================== FOOTER ==================== -->
<footer class="footer-gss">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-4">
                <div class="footer-brand">
                    <span class="fs-5 fw-bold text-white ms-0"><?= htmlspecialchars($school_name) ?></span>
                </div>
                <p class="mb-3"><?= htmlspecialchars($school_motto) ?></p>
                <div class="social-icons">
                    <a href="#" aria-label="Facebook"><i class="fa-brands fa-facebook-f"></i></a>
                    <a href="#" aria-label="Twitter / X"><i class="fa-brands fa-x-twitter"></i></a>
                    <a href="#" aria-label="Instagram"><i class="fa-brands fa-instagram"></i></a>
                    <a href="#" aria-label="YouTube"><i class="fa-brands fa-youtube"></i></a>
                </div>
            </div>
            <div class="col-lg-2 col-6">
                <h5>Quick Links</h5>
                <ul class="list-unstyled footer-links">
                    <li><a href="#feePayment" data-bs-toggle="modal">Payments</a></li>
                    <li><a href="<?= htmlspecialchars(gss_url('staff/superadmin/students/add_student.php?public=1&modal=1'), ENT_QUOTES, 'UTF-8') ?>">Admission</a></li>
                </ul>
            </div>
            <div class="col-lg-3 col-6">
                <h5>Contact</h5>
                <ul class="list-unstyled footer-links">
                    <li><i class="bi bi-geo-alt me-2"></i><?= htmlspecialchars($school_address) ?></li>
                    <li><i class="bi bi-telephone me-2"></i><a href="tel:<?= htmlspecialchars($school_phone) ?>"><?= htmlspecialchars($school_phone) ?></a></li>
                    <?php if (empty($hide_legacy_school_contact_links)): ?>
                        <li><i class="bi bi-envelope me-2"></i><a href="mailto:<?= htmlspecialchars($school_email) ?>"><?= htmlspecialchars($school_email) ?></a></li>
                    <?php endif; ?>
                    <?php if (empty($hide_legacy_school_contact_links) && !empty($school_website)): ?>
                        <li><i class="bi bi-globe me-2"></i><a href="<?= htmlspecialchars($school_website) ?>" target="_blank" rel="noopener noreferrer">Visit Website</a></li>
                    <?php endif; ?>
                </ul>
            </div>
            <div class="col-lg-3">
                <h5>Newsletter</h5>
                <p class="small">Get school updates in your inbox.</p>
                <form class="newsletter-form d-flex" onsubmit="event.preventDefault(); showGssToast('Thanks for subscribing!', 'success'); this.reset();">
                    <input type="email" class="form-control" placeholder="Your email" required>
                    <button class="btn btn-gss-gold btn-ripple" type="submit"><i class="bi bi-send"></i></button>
                </form>
            </div>
        </div>
        <div class="footer-bottom">
            &copy; <?= date('Y') ?> <?= htmlspecialchars($school_name) ?>. All Rights Reserved.
        </div>
    </div>
</footer>

<!-- ==================== CART OFFCANVAS ==================== -->
<div class="offcanvas offcanvas-end" tabindex="-1" id="cartOffcanvas" hidden>
    <div class="offcanvas-header">
        <h5 class="offcanvas-title"><i class="bi bi-bag me-2"></i>Your Cart</h5>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas"></button>
    </div>
    <div class="offcanvas-body d-flex flex-column">
        <div class="flex-grow-1" id="cartItemsContainer">
            <?php if (empty($cartItems)): ?>
                <p class="text-muted text-center mt-5">Your cart is empty.</p>
            <?php else: foreach ($cartItems as $item): $p = $item['product']; ?>
                <div class="d-flex gap-3 border-bottom pb-3 mb-3">
                    <img src="<?= htmlspecialchars($p['image_url']) ?>" alt="<?= htmlspecialchars($p['name']) ?>" style="width:56px;height:56px;object-fit:contain;background:#f8f9fa;border-radius:8px;">
                    <div class="flex-grow-1">
                        <div class="fw-semibold small"><?= htmlspecialchars($p['name']) ?></div>
                        <div class="text-primary-gss small">GH₵ <?= number_format($p['price'], 2) ?> × <?= (int)$item['qty'] ?></div>
                        <div class="cart-quantity-control mt-2">
                            <button type="button" class="btn btn-sm btn-outline-secondary cart-quantity-button" data-product-id="<?= (int)$p['id'] ?>" data-change="-1" aria-label="Decrease quantity">-</button>
                            <input class="form-control form-control-sm cart-quantity-input" type="number" min="1" max="<?= (int)$p['stock'] ?>" value="<?= (int)$item['qty'] ?>" data-product-id="<?= (int)$p['id'] ?>" aria-label="Quantity for <?= htmlspecialchars($p['name']) ?>">
                            <button type="button" class="btn btn-sm btn-outline-secondary cart-quantity-button" data-product-id="<?= (int)$p['id'] ?>" data-change="1" aria-label="Increase quantity">+</button>
                        </div>
                        <form method="post" action="index.php#shop" class="mt-1 cart-action-form">
                            <input type="hidden" name="action" value="remove_from_cart">
                            <input type="hidden" name="product_id" value="<?= (int)$p['id'] ?>">
                            <input type="hidden" name="ajax" value="1">
                            <button type="submit" class="btn btn-link btn-sm text-danger p-0">Remove</button>
                        </form>
                    </div>
                </div>
            <?php endforeach; endif; ?>
        </div>
        <div class="border-top pt-3" id="cartSummary" <?= empty($cartItems) ? 'style="display:none"' : '' ?>>
            <div class="d-flex justify-content-between fw-bold mb-3">
                <span>Subtotal</span><span>GH₵ <?= number_format($cartSubtotal, 2) ?></span>
            </div>
            <button type="button" class="btn btn-gss-primary btn-ripple w-100" data-bs-toggle="modal" data-bs-target="#checkoutModal" data-bs-dismiss="offcanvas">
                Proceed to Checkout
            </button>
        </div>
    </div>
</div>

<!-- ==================== CHECKOUT MODAL ==================== -->
<div class="modal fade" id="checkoutModal" tabindex="-1" hidden>
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content rounded-4">
            <?php if ($order_confirmation): ?>
                <div class="modal-body text-center p-5">
                    <i class="bi bi-check-circle-fill text-success" style="font-size:3.2rem;"></i>
                    <h3 class="mt-3">Order Placed!</h3>
                    <p class="text-muted">Thank you, <?= htmlspecialchars($order_confirmation['name']) ?>.</p>
                    <span class="badge text-bg-primary fs-6 px-3 py-2">#<?= htmlspecialchars($order_confirmation['order_number']) ?></span>
                    <p class="text-muted mt-2">Payment method: <?= htmlspecialchars($order_confirmation['payment']) ?></p>
                    <button type="button" class="btn btn-gss-primary btn-ripple mt-3" data-bs-dismiss="modal">Continue Shopping</button>
                </div>
            <?php else: ?>
                <div class="modal-header border-0">
                    <h5 class="modal-title"><i class="bi bi-bag-check me-2"></i>Guest Checkout</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <form method="post" action="index.php#shop" class="needs-validation paystack-checkout-form" id="shopCheckoutForm" novalidate>
                        <input type="hidden" name="action" value="checkout">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Parent Email</label>
                            <input type="email" class="form-control" name="parent_email" id="shopParentEmail" placeholder="Enter father or mother email" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="shopParentContact">Parent Contact</label>
                            <input type="text" class="form-control" id="shopParentContact" placeholder="Contact will appear after email lookup" readonly>
                            <div class="form-text" id="shopParentLookupMessage">Enter a registered parent email to fetch its contact.</div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Student Full Name</label>
                            <input type="text" class="form-control" name="student_name" id="shopStudentName" placeholder="Enter the student's full name" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Class</label>
                            <select class="form-select" name="class_id" id="shopStudentClass" required>
                                <option value="">Select class</option>
                                <?php foreach ($shop_classes as $shop_class): ?><option value="<?= (int) $shop_class['id'] ?>"><?= htmlspecialchars($shop_class['class_name']) ?></option><?php endforeach; ?>
                            </select>
                        </div>
                        <input type="hidden" name="student_id" id="shopStudentId">
                        <input type="hidden" name="customer_email" id="shopCustomerEmail">
                        <input type="hidden" name="phone" id="shopCustomerPhone">
                        <input type="hidden" name="address" id="shopCustomerAddress">
                        <div id="shopStudentDetails" class="student-shop-details" hidden>
                            <div><strong>Father:</strong> <span data-student-field="father_name"></span> · <span data-student-field="father_contact"></span> · <span data-student-field="father_email"></span></div>
                            <div><strong>Mother:</strong> <span data-student-field="mother_name"></span> · <span data-student-field="mother_contact"></span> · <span data-student-field="mother_email"></span></div>
                            <div><strong>Location:</strong> <span data-student-field="location"></span></div>
                            <div><strong>Profile Picture:</strong> <img src="" id="studentProfilePicture" alt="Profile Picture" style="width:56px;height:56px;object-fit:contain;background:#f8f9fa;border-radius:8px;"></div>
                            <div><strong>Student ID:</strong> <span data-student-field="admission_number"></span></div>
                            <div><strong>Class:</strong> <span data-student-field="class_name"></span></div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Delivery Note <span class="text-muted fw-normal">(who will receive it)</span> <span class="text-danger">*</span></label>
                            <textarea class="form-control" name="recipient_note" id="shopRecipientNote" rows="2" placeholder="e.g. Father will receive it" required></textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold d-block">Payment Method</label>
                            <div class="row g-2">
                                <div class="col-12">
                                    <input type="radio" class="btn-check" name="payment_method" id="pmPaystack" value="Paystack" checked required>
                                    <label class="btn btn-gss-outline w-100" for="pmPaystack"><i class="bi bi-shield-check me-1"></i>Pay with Paystack</label>
                                </div>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-gss-gold btn-ripple w-100 btn-lg">
                            <span class="btn-spinner spinner-border spinner-border-sm me-2"></span>Pay with Paystack
                        </button>
                    </form>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>
<?php if ($order_confirmation): ?>
<script>document.addEventListener('DOMContentLoaded', () => new bootstrap.Modal('#checkoutModal').show());</script>
<?php endif; ?>
<style>
.student-shop-details { margin: 1rem 0; padding: .9rem 1rem; border-left: 3px solid #0d47a1; border-radius: 6px; background: #f4f7fc; color: #526174; font-size: .86rem; line-height: 1.8; }
.student-shop-details strong { color: #174ea6; }
.cart-quantity-control { display: flex; align-items: center; gap: .35rem; max-width: 150px; }
.cart-quantity-control button { width: 30px; height: 30px; padding: 0; }
.cart-quantity-control input { width: 48px; text-align: center; padding: .25rem; }
</style>
<script src="https://js.paystack.co/v1/inline.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function () {
    const cartItemsContainer = document.getElementById('cartItemsContainer');
    const cartSummary = document.getElementById('cartSummary');
    const cartCountElements = document.querySelectorAll('#cartCount');
    let currentCartSubtotal = <?= json_encode((float) ($cartSubtotal ?? 0)) ?>;

    function escapeCartValue(value) {
        return String(value ?? '').replace(/[&<>'"]/g, function (character) {
            return {'&': '&amp;', '<': '&lt;', '>': '&gt;', "'": '&#39;', '"': '&quot;'}[character];
        });
    }

    function refreshCart(cart) {
        currentCartSubtotal = Number(cart.cart_subtotal || 0);
        cartCountElements.forEach(function (element) { element.textContent = cart.cart_count; });
        if (!cartItemsContainer) return;
        if (!cart.cart_items.length) {
            cartItemsContainer.innerHTML = '<p class="text-muted text-center mt-5">Your cart is empty.</p>';
            if (cartSummary) cartSummary.style.display = 'none';
            return;
        }
        if (cartSummary) cartSummary.style.display = '';
        cartItemsContainer.innerHTML = cart.cart_items.map(function (item) {
            return '<div class="d-flex gap-3 border-bottom pb-3 mb-3">'
                + '<img src="' + escapeCartValue(item.image_url || 'assets/images/logo.png') + '" alt="' + escapeCartValue(item.name) + '" style="width:56px;height:56px;object-fit:contain;background:#f8f9fa;border-radius:8px;">'
                + '<div class="flex-grow-1"><div class="fw-semibold small">' + escapeCartValue(item.name) + '</div>'
                + '<div class="text-primary-gss small">GH₵ ' + item.price.toFixed(2) + ' × ' + item.qty + '</div>'
                + '<div class="cart-quantity-control mt-2"><button type="button" class="btn btn-sm btn-outline-secondary cart-quantity-button" data-product-id="' + item.id + '" data-change="-1">-</button><input class="form-control form-control-sm cart-quantity-input" type="number" min="1" max="' + item.stock + '" value="' + item.qty + '" data-product-id="' + item.id + '"><button type="button" class="btn btn-sm btn-outline-secondary cart-quantity-button" data-product-id="' + item.id + '" data-change="1">+</button></div>'
                + '<button type="button" class="btn btn-link btn-sm text-danger p-0 mt-1 cart-remove-button" data-product-id="' + item.id + '">Remove</button></div></div>';
        }).join('');
        if (cartSummary) cartSummary.querySelector('span:last-child').textContent = 'GH₵ ' + Number(cart.cart_subtotal).toFixed(2);
    }
    window.refreshGssCart = refreshCart;

    function updateCart(formData) {
        formData.append('ajax', '1');
        fetch('index.php', { method: 'POST', body: formData })
            .then(function (response) { return response.json(); })
            .then(refreshCart)
            .catch(function () { window.location.reload(); });
    }

    document.addEventListener('submit', function (event) {
        const cartForm = event.target.closest('.cart-action-form');
        if (!cartForm) return;
        event.preventDefault();
        updateCart(new FormData(cartForm));
    });
    document.addEventListener('click', function (event) {
        const removeButton = event.target.closest('.cart-remove-button');
        const quantityButton = event.target.closest('.cart-quantity-button');
        if (removeButton) {
            const data = new FormData(); data.append('action', 'remove_from_cart'); data.append('product_id', removeButton.dataset.productId); updateCart(data);
        } else if (quantityButton) {
            const input = cartItemsContainer.querySelector('.cart-quantity-input[data-product-id="' + quantityButton.dataset.productId + '"]');
            const nextQuantity = Math.max(0, Number(input.value) + Number(quantityButton.dataset.change));
            const data = new FormData(); data.append('action', 'update_cart'); data.append('qty[' + quantityButton.dataset.productId + ']', nextQuantity); updateCart(data);
        }
    });
    document.addEventListener('change', function (event) {
        const input = event.target.closest('.cart-quantity-input');
        if (!input) return;
        const data = new FormData(); data.append('action', 'update_cart'); data.append('qty[' + input.dataset.productId + ']', input.value); updateCart(data);
    });

    const form = document.getElementById('shopCheckoutForm');
    const paystackOption = document.getElementById('pmPaystack');
    const parentEmail = document.getElementById('shopParentEmail');
    const parentContact = document.getElementById('shopParentContact');
    const parentLookupMessage = document.getElementById('shopParentLookupMessage');
    const studentName = document.getElementById('shopStudentName');
    const studentClass = document.getElementById('shopStudentClass');
    const studentDetails = document.getElementById('shopStudentDetails');
    const studentId = document.getElementById('shopStudentId');
    const customerEmail = document.getElementById('shopCustomerEmail');
    const customerPhone = document.getElementById('shopCustomerPhone');
    const customerAddress = document.getElementById('shopCustomerAddress');
    const recipientNote = document.getElementById('shopRecipientNote');
    let parentResolved = false;
    let parentLookupTimer = null;
    if (!form || !paystackOption) return;

    function chooseMatchedContact(student, email) {
        if (!student) return '';
        const normalizedEmail = (email || '').trim().toLowerCase();
        if (!normalizedEmail) return student.father_contact || student.mother_contact || '';
        if ((student.father_email || '').trim().toLowerCase() === normalizedEmail) return student.father_contact || '';
        if ((student.mother_email || '').trim().toLowerCase() === normalizedEmail) return student.mother_contact || '';
        return student.father_contact || student.mother_contact || '';
    }

    function lookupParent() {
        const emailValue = parentEmail.value.trim();
        if (!emailValue || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailValue)) return;
        const lookup = new FormData();
        lookup.append('action', 'lookup_shop_student');
        lookup.append('student_email', emailValue);
        fetch('index.php', { method: 'POST', body: lookup })
            .then(function (result) { return result.json(); })
            .then(function (result) {
                if (!result.success) throw new Error(result.message);
                parentResolved = true;
                customerEmail.value = result.parent.email;
                customerPhone.value = result.parent.contact || '';
                parentContact.value = result.parent.contact || 'No contact number saved';
                parentLookupMessage.textContent = result.parent.contact ? 'Contact fetched from the registered parent record.' : 'This email has no contact number saved.';
                parentLookupMessage.className = result.parent.contact ? 'form-text text-success' : 'form-text text-danger';
                studentId.value = '';
                studentDetails.hidden = true;
                if (!result.parent.contact) alert('The email was found, but no contact number is saved for it.');
            })
            .catch(function (error) {
                parentResolved = false;
                customerEmail.value = '';
                customerPhone.value = '';
                parentContact.value = '';
                parentLookupMessage.textContent = error.message || 'Parent email was not found.';
                parentLookupMessage.className = 'form-text text-danger';
                studentId.value = '';
                studentDetails.hidden = true;
                if (error.message) alert(error.message);
            });
    }

    function lookupStudent() {
        const emailValue = parentEmail.value.trim();
        const nameValue = studentName.value.trim();
        const classValue = studentClass.value;
        if (!parentResolved || !emailValue || !nameValue || !classValue) {
            studentId.value = '';
            studentDetails.hidden = true;
            return;
        }
        const lookup = new FormData();
        lookup.append('action', 'lookup_shop_student');
        if (emailValue) lookup.append('student_email', emailValue);
        if (nameValue) lookup.append('student_name', nameValue);
        if (classValue) lookup.append('class_id', classValue);
        fetch('index.php', { method: 'POST', body: lookup })
            .then(function (result) { return result.json(); })
            .then(function (result) {
                if (!result.success) throw new Error(result.message);
                const student = result.student;
                studentId.value = student.id;
                const chosenEmail = emailValue;
                const chosenPhone = chooseMatchedContact(student, chosenEmail);
                customerEmail.value = chosenEmail;
                customerPhone.value = chosenPhone;
                parentContact.value = chosenPhone || 'No contact number saved';
                customerAddress.value = student.location || '';
                parentEmail.value = chosenEmail;
                const profilePicture = document.getElementById('studentProfilePicture');
                if (profilePicture) profilePicture.src = student.profile_image || 'assets/images/logo.png';
                studentDetails.hidden = false;
                studentDetails.querySelectorAll('[data-student-field]').forEach(function (field) {
                    field.textContent = student[field.dataset.studentField] || 'Not provided';
                });
            })
            .catch(function (error) {
                studentId.value = '';
                studentDetails.hidden = true;
                if (error.message) alert(error.message);
            });
    }
    parentEmail.addEventListener('blur', lookupParent);
    parentEmail.addEventListener('input', function () {
        clearTimeout(parentLookupTimer);
        parentResolved = false;
        customerEmail.value = '';
        customerPhone.value = '';
        parentContact.value = '';
        parentLookupMessage.textContent = 'Checking parent email...';
        parentLookupMessage.className = 'form-text';
        studentId.value = '';
        studentDetails.hidden = true;
        const emailValue = parentEmail.value.trim();
        if (/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(emailValue)) {
            parentLookupTimer = setTimeout(lookupParent, 350);
        }
    });
    studentName.addEventListener('blur', lookupStudent);
    studentClass.addEventListener('change', lookupStudent);
    form.addEventListener('submit', function (event) {
        if (!paystackOption.checked) return;
        event.preventDefault();
        if (!recipientNote.value.trim()) {
            recipientNote.setCustomValidity('Please specify who will receive the order.');
            recipientNote.reportValidity();
            recipientNote.focus();
            return;
        }
        recipientNote.setCustomValidity('');
        if (!studentId.value) { alert('Enter the student name and select the correct class first.'); return; }
        if (!window.PaystackPop) { alert('Paystack is unavailable. Please try again.'); return; }
        const submitButton = form.querySelector('button[type="submit"]');
        function resetSubmitButton() {
            submitButton.disabled = false;
            submitButton.classList.remove('btn-loading');
        }
        const fields = new FormData(form);
        const config = <?= json_encode(file_exists(__DIR__ . '/../db/paystack.php') ? require __DIR__ . '/../db/paystack.php' : []) ?>;
        const amount = currentCartSubtotal;
        if (!amount || !config.public_key || !customerEmail.value || !customerPhone.value) { alert('A valid parent email and contact are required for Paystack payment.'); return; }
        submitButton.disabled = true;
        const handler = PaystackPop.setup({
            key: config.public_key,
            email: customerEmail.value,
            amount: Math.round(amount * 100),
            currency: config.currency || 'GHS',
            ref: 'shop_' + Date.now() + '_' + Math.floor(Math.random() * 100000),
            callback: function (response) {
                fields.set('action', 'verify_shop_payment');
                fields.append('reference', response.reference);
                fetch('index.php', { method: 'POST', body: fields })
                    .then(function (result) { return result.json(); })
                    .then(function (result) {
                        if (!result.success) throw new Error(result.message);
                        if (typeof window.refreshGssCart === 'function') window.refreshGssCart(result);
                        Object.keys(result.stock_updates || {}).forEach(function (productId) {
                            const card = document.querySelector('[data-product-card] form [name="product_id"][value="' + productId + '"]')?.closest('[data-product-card]');
                            const stockBadge = card?.querySelector('.stock-badge');
                            if (stockBadge) {
                                stockBadge.textContent = result.stock_updates[productId] + ' in stock';
                                stockBadge.classList.toggle('text-bg-danger', result.stock_updates[productId] <= 0);
                                stockBadge.classList.toggle('text-bg-success', result.stock_updates[productId] > 0);
                            }
                            if (card && result.stock_updates[productId] <= 0) {
                                card.querySelector('.add-to-cart-btn')?.setAttribute('disabled', 'disabled');
                                card.querySelector('.buy-now-btn')?.setAttribute('disabled', 'disabled');
                            }
                        });
                        const checkoutModal = bootstrap.Modal.getInstance(document.getElementById('checkoutModal'));
                        if (checkoutModal) checkoutModal.hide();
                        alert('Payment successful. Order: ' + result.order_number + (result.email_sent ? '' : '\n\nThe order was saved, but the email could not be sent. Please check the server email settings.'));
                    })
                        .catch(function (error) { resetSubmitButton(); alert(error.message); });
            },
                    onClose: resetSubmitButton
        });
        handler.openIframe();
    });
});
</script>

<!-- ==================== PARENT LOGIN MODAL ==================== -->
<div class="modal fade" id="parentLoginModal" tabindex="-1" aria-labelledby="parentLoginTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 bg-transparent">
            <div class="login-card-gss">
                <button type="button" class="btn-close position-absolute top-0 end-0 m-3" data-bs-dismiss="modal" aria-label="Close"></button>
                <div class="icon-badge"><i class="bi bi-person-fill"></i></div>
                <h3 class="text-center" id="parentLoginTitle">Parent Login</h3>
                <p class="text-muted text-center small mb-4">Sign in with your email or contact number.</p>

                <?php if ($login_error = $_SESSION['login_error'] ?? $_SESSION['parent_login_error'] ?? null): unset($_SESSION['login_error'], $_SESSION['parent_login_error']); ?>
                    <div class="alert alert-danger py-2 small" role="alert"><?= htmlspecialchars($login_error) ?></div>
                <?php endif; ?>

                <form method="post" action="<?= e(gss_url('login.php')) ?>">
                    <input type="hidden" name="account_type" value="parent">
                    <div class="form-floating-gss">
                        <div class="form-floating">
                            <input type="text" class="form-control" id="parentModalLoginIdentifier" name="identifier" placeholder="Email or contact number" required autocomplete="username">
                            <label for="parentModalLoginIdentifier">Email or contact number</label>
                        </div>
                    </div>
                    <div class="form-floating-gss position-relative">
                        <div class="form-floating">
                            <input type="password" class="form-control" id="parentModalLoginPassword" name="password" placeholder="First-time password: student ID" required autocomplete="current-password">
                            <label for="parentModalLoginPassword">Password</label>
                        </div>
                        <button type="button" class="password-toggle-btn" data-target="#parentModalLoginPassword" aria-label="Show password"><i class="bi bi-eye"></i></button>
                    </div>
                    <p class="small text-muted mb-3">For first-time access, use the student's ID as the password. You will create a new password during setup.</p>
                    <button type="submit" class="btn btn-gss-primary btn-ripple w-100 btn-lg">Login</button>
                </form>
            </div>
        </div>
    </div>
</div>

<?php if (isset($_SESSION['login_error']) || isset($_SESSION['parent_login_error'])): ?>
<script>document.addEventListener('DOMContentLoaded', () => new bootstrap.Modal('#parentLoginModal').show());</script>
<?php endif; ?>

<!-- ==================== STAFF LOGIN MODAL ==================== -->
<div class="modal fade" id="staffLoginModal" tabindex="-1" aria-labelledby="staffLoginTitle" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content border-0 bg-transparent">
            <div class="login-card-gss">
                <button type="button" class="btn-close position-absolute top-0 end-0 m-3" data-bs-dismiss="modal" aria-label="Close"></button>
                <div class="icon-badge"><i class="bi bi-shield-lock-fill"></i></div>
                <h3 class="text-center" id="staffLoginTitle">Staff Login</h3>
                <p class="text-muted text-center small mb-4">Use your registered staff email and password.</p>

                <form method="post" action="<?= e(gss_url('login.php')) ?>">
                    <input type="hidden" name="account_type" value="staff">
                    <div class="form-floating-gss">
                        <div class="form-floating">
                            <input type="email" class="form-control" id="staffLoginEmail" name="identifier" placeholder="Staff email" required autocomplete="username">
                            <label for="staffLoginEmail">Staff Email</label>
                        </div>
                    </div>
                    <div class="form-floating-gss position-relative">
                        <div class="form-floating">
                            <input type="password" class="form-control" id="staffLoginPassword" name="password" placeholder="Password" required autocomplete="current-password">
                            <label for="staffLoginPassword">Password</label>
                        </div>
                        <button type="button" class="password-toggle-btn" data-target="#staffLoginPassword" aria-label="Show password"><i class="bi bi-eye"></i></button>
                    </div>
                    <button type="submit" class="btn btn-gss-primary btn-ripple w-100 btn-lg">Login</button>
                </form>
            </div>
        </div>
    </div>
</div>

<?php if (isset($_SESSION['staff_login_error'])): ?>
<script>document.addEventListener('DOMContentLoaded', () => new bootstrap.Modal('#staffLoginModal').show());</script>
<?php unset($_SESSION['staff_login_error']); endif; ?>

<!-- Toasts -->
<div class="toast-container position-fixed bottom-0 end-0 p-3" id="toastContainer"></div>

<!-- Back to top -->
<button type="button" class="back-to-top" id="backToTop" aria-label="Back to top"><i class="bi bi-arrow-up"></i></button>

<!-- Bootstrap 5.3 JS bundle (includes Popper) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="<?= htmlspecialchars(gss_url('assets/js/modal-backdrop-close.js'), ENT_QUOTES, 'UTF-8') ?>" defer></script>
<script src="assets/js/premium.js"></script>
<?php if ($flash && !$order_confirmation): ?>
<script>document.addEventListener('DOMContentLoaded', () => showGssToast(<?= json_encode($flash) ?>, 'primary'));</script>
<?php endif; ?>
</body>
</html>