(function () {
    const sidebar = document.querySelector('[data-dashboard-url]');
    if (!sidebar) return;

    const dashboardUrl = new URL(sidebar.dataset.dashboardUrl, window.location.href);
    if (dashboardUrl.origin !== window.location.origin) return;

    const pendingKey = 'gss.sidebarNavigation.' + dashboardUrl.pathname;
    const scrollTopKey = 'gss.sidebarScrollTop.' + dashboardUrl.pathname;
    const scrollTargetKey = 'gss.sidebarScrollTarget.' + dashboardUrl.pathname;

    function findScrollContainer() {
        const candidates = [
            sidebar.querySelector('.sidebar-menu'),
            sidebar.querySelector('nav'),
            sidebar
        ].filter(Boolean);

        return candidates.find(function (element) {
            const overflowY = window.getComputedStyle(element).overflowY;
            return (overflowY === 'auto' || overflowY === 'scroll')
                && element.scrollHeight > element.clientHeight;
        }) || sidebar;
    }

    if (window.location.pathname === dashboardUrl.pathname && window.location.search === dashboardUrl.search) {
        const pendingUrl = window.sessionStorage.getItem(pendingKey);
        if (pendingUrl) {
            window.sessionStorage.removeItem(pendingKey);
            const targetUrl = new URL(pendingUrl, window.location.href);
            if (targetUrl.origin === window.location.origin) {
                window.location.assign(targetUrl.href);
                return;
            }
        }
    }

    const savedScrollTop = window.sessionStorage.getItem(scrollTopKey);
    if (savedScrollTop !== null) {
        const savedTarget = window.sessionStorage.getItem(scrollTargetKey);
        window.sessionStorage.removeItem(scrollTopKey);
        window.sessionStorage.removeItem(scrollTargetKey);
        if (savedTarget === window.location.pathname + window.location.search) {
            const scrollTop = Number(savedScrollTop);
            if (Number.isFinite(scrollTop) && scrollTop >= 0) {
                window.requestAnimationFrame(function () {
                    findScrollContainer().scrollTop = scrollTop;
                });
            }
        }
    }

    document.addEventListener('click', function (event) {
        if (event.defaultPrevented || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
        if (!(event.target instanceof Element)) return;

        const link = event.target.closest('a[href]');
        if (!link || link.hasAttribute('download') || (link.target && link.target !== '_self')) return;

        const targetUrl = new URL(link.href, window.location.href);
        if (targetUrl.origin !== window.location.origin) return;
        if (targetUrl.pathname === window.location.pathname
            && targetUrl.search === window.location.search
            && targetUrl.hash !== window.location.hash) return;

        event.preventDefault();
        window.sessionStorage.setItem(pendingKey, targetUrl.href);
        window.sessionStorage.setItem(scrollTopKey, String(findScrollContainer().scrollTop));
        window.sessionStorage.setItem(scrollTargetKey, targetUrl.pathname + targetUrl.search);
        if (window.location.pathname === dashboardUrl.pathname && window.location.search === dashboardUrl.search) {
            window.location.reload();
        } else {
            window.location.replace(dashboardUrl.href);
        }
    });
})();
