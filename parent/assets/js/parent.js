document.addEventListener('play', function (event) {
    if (event.target.tagName !== 'VIDEO') return;
    document.querySelectorAll('video').forEach(function (video) {
        if (video !== event.target) video.pause();
    });
}, true);

document.addEventListener('DOMContentLoaded', function () {
    const mediaItems = document.querySelectorAll('.gallery-media');
    if (!mediaItems.length) return;

    const modal = document.createElement('div');
    modal.className = 'media-viewer-modal';
    modal.setAttribute('role', 'dialog');
    modal.setAttribute('aria-modal', 'true');
    modal.innerHTML = '<button class="media-viewer-close" type="button" aria-label="Close media viewer"><i class="bi bi-x-lg"></i></button><div class="media-viewer-content"></div>';
    document.body.append(modal);
    const content = modal.querySelector('.media-viewer-content');

    function closeViewer() {
        modal.classList.remove('is-open');
        delete modal.dataset.mediaType;
        content.replaceChildren();
    }

    function openViewer(media) {
        content.replaceChildren();
        modal.dataset.mediaType = media.tagName === 'IMG' ? 'image' : 'video';
        const enlarged = media.cloneNode(true);
        enlarged.removeAttribute('style');
        enlarged.className = 'media-viewer-media';
        if (enlarged.tagName === 'VIDEO') {
            enlarged.controls = true;
            enlarged.autoplay = true;
            enlarged.setAttribute('playsinline', '');
        }
        content.append(enlarged);
        modal.classList.add('is-open');
        if (enlarged.tagName === 'VIDEO') {
            const playback = enlarged.play();
            if (playback && typeof playback.catch === 'function') {
                playback.catch(function () {
                    const error = document.createElement('p');
                    error.className = 'media-viewer-error';
                    error.setAttribute('role', 'alert');
                    error.textContent = 'The browser could not start video playback automatically.';
                    content.append(error);
                });
            }
        }
    }

    mediaItems.forEach(function (media) {
        media.classList.add('media-viewer-trigger');
        media.addEventListener('click', function (event) {
            if (media.tagName === 'VIDEO') {
                const bounds = media.getBoundingClientRect();
                const controlsHeight = Math.min(64, bounds.height * 0.3);
                if (event.clientY >= bounds.bottom - controlsHeight) return;
                media.pause();
            }
            openViewer(media);
        });
    });

    modal.querySelector('.media-viewer-close').addEventListener('click', closeViewer);
    modal.addEventListener('click', closeViewer);
    document.addEventListener('keydown', function (event) {
        if (event.key === 'Escape') closeViewer();
    });
});
