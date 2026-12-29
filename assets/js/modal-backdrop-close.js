(function () {
    'use strict';

    if (window.gssModalBackdropCloseInstalled) return;
    window.gssModalBackdropCloseInstalled = true;

    const overlaySelector = '[class*="modal"], [class*="viewer"], [class*="overlay"], dialog';
    const closeButtonSelector = 'button.btn-close, button[class*="close" i], button[aria-label*="close" i]';
    const registeredOverlays = new WeakSet();

    function isOverlayRoot(element) {
        if (element.tagName === 'DIALOG') return true;

        const className = typeof element.className === 'string' ? element.className : '';
        return /modal|viewer|overlay/i.test(className) && window.getComputedStyle(element).position === 'fixed';
    }

    function closeControlsIn(overlay) {
        overlay.querySelectorAll(closeButtonSelector).forEach(function (button) {
            if (button.hasAttribute('data-modal-close-visible')) return;
            button.hidden = true;
            button.style.setProperty('display', 'none', 'important');
            button.setAttribute('aria-hidden', 'true');
            button.setAttribute('tabindex', '-1');
        });
    }

    function registerOverlay(overlay) {
        closeControlsIn(overlay);
        if (!isOverlayRoot(overlay) || registeredOverlays.has(overlay)) return;

        registeredOverlays.add(overlay);
        overlay.addEventListener('click', function (event) {
            const target = event.target;
            const backdrop = target instanceof Element && target.closest('[class*="backdrop"], [data-modal-backdrop]');
            if (target !== overlay && (!backdrop || !overlay.contains(backdrop))) return;

            const closeButton = overlay.querySelector(closeButtonSelector);
            if (closeButton) {
                closeButton.click();
            } else if (overlay.tagName === 'DIALOG' && overlay.open) {
                overlay.close();
            } else if (overlay.classList.contains('modal') && window.bootstrap && window.bootstrap.Modal) {
                window.bootstrap.Modal.getOrCreateInstance(overlay).hide();
            }
        });
    }

    function scanOverlays(root) {
        if (root instanceof Element) {
            let ancestor = root.parentElement;
            while (ancestor && ancestor !== document.body) {
                if (isOverlayRoot(ancestor)) {
                    closeControlsIn(ancestor);
                    break;
                }
                ancestor = ancestor.parentElement;
            }
            if (root.matches(overlaySelector)) registerOverlay(root);
        }
        if (root.querySelectorAll) {
            root.querySelectorAll(overlaySelector).forEach(registerOverlay);
        }
    }

    scanOverlays(document);
    new MutationObserver(function (records) {
        records.forEach(function (record) {
            record.addedNodes.forEach(function (node) {
                if (node instanceof Element) scanOverlays(node);
            });
        });
    }).observe(document.documentElement, { childList: true, subtree: true });
})();
