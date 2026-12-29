document.addEventListener('DOMContentLoaded', () => {
    const sidebar = document.getElementById('academicSidebar');
    const toggle = document.getElementById('academicMobileToggle');
    const backdrop = document.getElementById('academicSidebarBackdrop');
    if (sidebar && toggle) {
        const closeMenu = () => { sidebar.classList.remove('open'); if (backdrop) backdrop.classList.remove('open'); document.body.classList.remove('academic-menu-open'); toggle.setAttribute('aria-expanded', 'false'); };
        const openMenu = () => { sidebar.classList.add('open'); if (backdrop) backdrop.classList.add('open'); document.body.classList.add('academic-menu-open'); toggle.setAttribute('aria-expanded', 'true'); };
        toggle.setAttribute('aria-expanded', 'false');
        toggle.setAttribute('aria-controls', 'academicSidebar');
        toggle.addEventListener('click', () => sidebar.classList.contains('open') ? closeMenu() : openMenu());
        if (backdrop) backdrop.addEventListener('click', closeMenu);
        sidebar.querySelectorAll('a').forEach((link) => link.addEventListener('click', closeMenu));
        document.addEventListener('keydown', (event) => { if (event.key === 'Escape') closeMenu(); });
    }
    document.querySelectorAll('.timetable-card img').forEach((image) => {
        image.title = 'Click to view timetable';
        image.style.cursor = 'pointer';
        image.addEventListener('click', () => window.open(image.src, '_blank', 'noopener'));
    });
});
