<?php
session_start();

require_once __DIR__ . '/db/db_connect.php';
require_once __DIR__ . '/vendor/autoload.php';

$settings = [];
try {
    $settings = $pdo->query("SELECT setting_key, setting_value FROM settings")->fetchAll(PDO::FETCH_KEY_PAIR);
} catch (Throwable $error) {
    error_log('Media settings fetch error: ' . $error->getMessage());
}

$school_name = $settings['school_name'] ?? 'NKUM A.W.M.A \'B\' Basic School';
$media_items = [];
$pdo->exec("CREATE TABLE IF NOT EXISTS media_engagements (
    media_path VARCHAR(255) PRIMARY KEY,
    likes INT UNSIGNED NOT NULL DEFAULT 0,
    comments INT UNSIGNED NOT NULL DEFAULT 0,
    shares INT UNSIGNED NOT NULL DEFAULT 0,
    downloads INT UNSIGNED NOT NULL DEFAULT 0,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
$pdo->exec("CREATE TABLE IF NOT EXISTS media_comments (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    media_key VARCHAR(255) NOT NULL,
    commenter_name VARCHAR(80) NOT NULL,
    comment_text VARCHAR(1000) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX media_comment_key (media_key, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

try {
    $table_exists = (bool) $pdo->query("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'announcements'")->fetchColumn();
    if ($table_exists) {
        $announcement_stmt = $pdo->query("SELECT subject, media, created_at FROM announcements WHERE media IS NOT NULL AND media <> '' ORDER BY created_at DESC LIMIT 50");
        foreach ($announcement_stmt->fetchAll(PDO::FETCH_ASSOC) as $announcement) {
            $files = json_decode((string) $announcement['media'], true);
            if (!is_array($files)) continue;
            foreach ($files as $file) {
                $path = ltrim((string) ($file['relative_path'] ?? ''), '/');
                $mime = (string) ($file['mime'] ?? '');
                if ($path === '' || !str_starts_with($mime, 'image/') && !str_starts_with($mime, 'video/')) continue;
                $media_items[] = [
                    'title' => trim((string) $announcement['subject']) ?: 'School media',
                    'path' => $path, 
                    'mime' => $mime,
                    'date' => (string) $announcement['created_at'],
                ];
            }
        }
    }
} catch (Throwable $error) {
    error_log('Public media fetch error: ' . $error->getMessage());
}

try {
    $table_exists = (bool) $pdo->query("SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = DATABASE() AND table_name = 'media_posts'")->fetchColumn();
    if ($table_exists) {
        $media_stmt = $pdo->query('SELECT title, media_path, media_mime, created_at FROM media_posts ORDER BY created_at DESC LIMIT 100');
        foreach ($media_stmt->fetchAll(PDO::FETCH_ASSOC) as $post) {
            $path = ltrim((string) ($post['media_path'] ?? ''), '/');
            $mime = (string) ($post['media_mime'] ?? '');
            if ($path === '' || !str_starts_with($mime, 'image/') && !str_starts_with($mime, 'video/')) continue;
            $media_items[] = [
                'title' => trim((string) $post['title']) ?: 'School media',
                'path' => $path,
                'mime' => $mime,
                'date' => (string) $post['created_at'],
            ];
        }
    }
} catch (Throwable $error) {
    error_log('Media posts fetch error: ' . $error->getMessage());
}

try {
    $engagement_rows = $pdo->query('SELECT media_path, likes, comments, shares, downloads FROM media_engagements')->fetchAll(PDO::FETCH_ASSOC);
    $engagements = [];
    foreach ($engagement_rows as $engagement) $engagements[$engagement['media_path']] = $engagement;
    foreach ($media_items as &$media_item) {
        $media_item['engagements'] = $engagements[$media_item['path']] ?? ['likes' => 0, 'comments' => 0, 'shares' => 0, 'downloads' => 0];
    }
    unset($media_item);
} catch (Throwable $error) {
    error_log('Media engagement fetch error: ' . $error->getMessage());
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && ($_POST['action'] ?? '') === 'media_reaction') {
    header('Content-Type: application/json; charset=utf-8');
    try {
        $media_path = ltrim(trim((string) ($_POST['media_path'] ?? '')), '/');
        $reaction = (string) ($_POST['reaction'] ?? '');
        $name = trim((string) ($_POST['name'] ?? ''));
        $comment = trim((string) ($_POST['comment'] ?? ''));
        if ($media_path === '' || !in_array($reaction, ['like', 'comment', 'share'], true)) throw new RuntimeException('Invalid media reaction.');
        if ($reaction === 'comment') {
            $name_length = preg_match_all('/./us', $name);
            $comment_length = preg_match_all('/./us', $comment);
            if ($name_length === false || $name_length < 1 || $name_length > 80) throw new RuntimeException('Enter a valid name for your comment.');
            if ($comment_length === false || $comment_length < 1 || $comment_length > 500) throw new RuntimeException('Enter a valid comment.');
            if (!in_array($media_path, array_column($media_items, 'path'), true)) throw new RuntimeException('Media item not found.');

            $pdo->beginTransaction();
            try {
                $pdo->prepare('INSERT INTO media_comments (media_key, commenter_name, comment_text) VALUES (?, ?, ?)')->execute([$media_path, $name, $comment]);
                $pdo->prepare('INSERT INTO media_engagements (media_path, comments) VALUES (?, 1) ON DUPLICATE KEY UPDATE comments = comments + 1')->execute([$media_path]);
                $pdo->commit();
            } catch (Throwable $error) {
                if ($pdo->inTransaction()) $pdo->rollBack();
                throw $error;
            }
        } else {
            $pdo->prepare("INSERT INTO media_engagements (media_path, {$reaction}s) VALUES (?, 1) ON DUPLICATE KEY UPDATE {$reaction}s = {$reaction}s + 1")->execute([$media_path]);
        }

        echo json_encode(['success' => true]);
    } catch (Throwable $error) {
        error_log('Media reaction update failed: ' . $error->getMessage());
        echo json_encode(['success' => false]);
    }
    exit;
}

$pageTitle = 'Media — ' . $school_name;
$pageStylesheet = 'assets/css/media-gallery.css?v=10';
require_once __DIR__ . '/includes/header.php';
?>
<main class="media-page">
    <div class="container">
        <?php if (!$media_items): ?>
            <p class="media-empty"><i class="bi bi-images d-block fs-2 mb-2"></i>School media will appear here when it is published.</p>
        <?php else: ?>
            <div class="media-search-wrap">
                <a class="media-home-link" href="index.php" aria-label="Home" title="Home"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="m3 10 9-7 9 7"></path><path d="M5 9v11h14V9"></path><path d="M9 20v-6h6v6"></path></svg></a>
                <div class="media-search-controls">
                    <input class="media-search" id="mediaSearch" type="search" placeholder="Search media titles" aria-label="Search media titles" hidden>
                    <button class="media-search-toggle" id="mediaSearchToggle" type="button" aria-label="Search media" aria-controls="mediaSearch" aria-expanded="false" title="Search media">
                        <svg class="media-search-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="10.8" cy="10.8" r="6.8"></circle><path d="m16 16 5 5"></path></svg>
                        <svg class="media-search-close-icon" viewBox="0 0 24 24" aria-hidden="true"><path d="m6 6 12 12M18 6 6 18"></path></svg>
                    </button>
                </div>
            </div>
            <section class="media-feed" id="mediaFeed" aria-label="School media gallery" tabindex="0">
                <?php foreach ($media_items as $item): ?>
                    <article class="media-slide<?= str_starts_with($item['mime'], 'video/') ? ' media-slide-video' : '' ?>" data-media-key="<?= htmlspecialchars($item['path'], ENT_QUOTES, 'UTF-8') ?>" data-likes="<?= (int) $item['engagements']['likes'] ?>" data-comments="<?= (int) $item['engagements']['comments'] ?>" data-shares="<?= (int) $item['engagements']['shares'] ?>" data-downloads="<?= (int) $item['engagements']['downloads'] ?>">
                        <?php if (str_starts_with($item['mime'], 'video/')): ?>
                            <video loop preload="metadata" playsinline><source src="<?= htmlspecialchars($item['path'], ENT_QUOTES, 'UTF-8') ?>" type="<?= htmlspecialchars($item['mime'], ENT_QUOTES, 'UTF-8') ?>"></video>
                            <div class="media-playback" aria-label="Video playback">
                                <span class="media-playback-current">0:00</span>
                                <input class="media-progress" type="range" min="0" max="0" step="0.1" value="0" aria-label="Video progress" disabled>
                                <span class="media-playback-duration">0:00</span>
                            </div>
                        <?php else: ?>
                            <img src="<?= htmlspecialchars($item['path'], ENT_QUOTES, 'UTF-8') ?>" alt="<?= htmlspecialchars($item['title'], ENT_QUOTES, 'UTF-8') ?>" loading="lazy">
                        <?php endif; ?>
                        <div class="media-slide-copy"><h2><?= htmlspecialchars($item['title'], ENT_QUOTES, 'UTF-8') ?></h2><time datetime="<?= htmlspecialchars($item['date'], ENT_QUOTES, 'UTF-8') ?>"><?= htmlspecialchars(date('d M Y', strtotime($item['date'])), ENT_QUOTES, 'UTF-8') ?></time></div>
                        <div class="media-actions" aria-label="Media actions">
                            <button class="media-action" type="button" data-action="like" title="Like" aria-label="Like"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M20.8 8.6c0 5.5-8.8 10.4-8.8 10.4S3.2 14.1 3.2 8.6A4.6 4.6 0 0 1 12 6.3a4.6 4.6 0 0 1 8.8 2.3Z"></path></svg><span>0</span></button>
                            <button class="media-action" type="button" data-action="comment" title="Comment" aria-label="Comment"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M20 11.5a7.5 7.5 0 0 1-8 7.5 8.7 8.7 0 0 1-3.2-.6L4 20l1.5-3.6A7.1 7.1 0 0 1 4 11.5 7.5 7.5 0 0 1 12 4a7.5 7.5 0 0 1 8 7.5Z"></path></svg><span>0</span></button>
                            <button class="media-action" type="button" data-action="share" title="Share" aria-label="Share"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="m21 3-7.2 18-3.6-7.2L3 10.2 21 3Z"></path><path d="m10.2 13.8 4.5-4.5"></path></svg><span>0</span></button>
                            <button class="media-action" type="button" data-action="download" title="Download" aria-label="Download"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3v12"></path><path d="m7 10 5 5 5-5M5 21h14"></path></svg><span>0</span></button>
                        </div>
                    </article>
                <?php endforeach; ?>
            </section>
        <?php endif; ?>
    </div>
</main>
<div class="media-comment-modal" id="mediaCommentModal" hidden>
    <section class="media-comment-dialog" role="dialog" aria-modal="true" aria-labelledby="mediaCommentTitle">
        <header class="media-comment-header"><h2 id="mediaCommentTitle">Comments</h2><button class="media-comment-close" id="mediaCommentClose" type="button" aria-label="Close comments">&times;</button></header>
        <div class="media-comment-list" id="mediaCommentList"></div>
        <form class="media-comment-form" id="mediaCommentForm">
            <input id="mediaCommentName" name="name" type="text" maxlength="80" placeholder="Your name" aria-label="Your name" required>
            <textarea id="mediaCommentText" name="comment" maxlength="500" placeholder="Write a comment" aria-label="Write a comment" required></textarea>
            <button type="submit">Add comment</button>
        </form>
    </section>
</div>
<script>
(function () {
    const menuButton = document.querySelector('.media-nav .navbar-toggler');
    const navigation = document.getElementById('mediaNavigation');
    if (!menuButton || !navigation) return;
    menuButton.addEventListener('click', () => {
        const isOpen = navigation.classList.toggle('show');
        menuButton.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
        menuButton.setAttribute('aria-label', isOpen ? 'Close menu' : 'Open menu');
    });
    navigation.querySelectorAll('a').forEach((link) => link.addEventListener('click', () => {
        navigation.classList.remove('show');
        menuButton.setAttribute('aria-expanded', 'false');
        menuButton.setAttribute('aria-label', 'Open menu');
    }));
})();
</script>
<?php if ($media_items): ?><script>
(function () {
    const feed = document.getElementById('mediaFeed');
    const slides = [...feed.querySelectorAll('.media-slide')];
    const videos = [...feed.querySelectorAll('video')];
    const searchInput = document.getElementById('mediaSearch');
    const searchToggle = document.getElementById('mediaSearchToggle');
    const formatMediaTime = (seconds) => {
        if (!Number.isFinite(seconds) || seconds < 0) return '0:00';
        const wholeSeconds = Math.floor(seconds);
        return `${Math.floor(wholeSeconds / 60)}:${String(wholeSeconds % 60).padStart(2, '0')}`;
    };
    const setupVideoProgress = (video) => {
        const playback = video.closest('.media-slide')?.querySelector('.media-playback');
        const progress = playback?.querySelector('.media-progress');
        const currentTime = playback?.querySelector('.media-playback-current');
        const durationTime = playback?.querySelector('.media-playback-duration');
        if (!playback || !progress || !currentTime || !durationTime) return;

        const updateProgress = () => {
            const duration = Number.isFinite(video.duration) ? video.duration : 0;
            const current = Number.isFinite(video.currentTime) ? video.currentTime : 0;
            progress.max = String(duration);
            progress.value = String(Math.min(current, duration));
            progress.disabled = duration <= 0;
            currentTime.textContent = formatMediaTime(current);
            durationTime.textContent = formatMediaTime(duration);
            progress.setAttribute('aria-valuetext', `${formatMediaTime(current)} of ${formatMediaTime(duration)}`);
        };

        video.addEventListener('loadedmetadata', updateProgress);
        video.addEventListener('durationchange', updateProgress);
        video.addEventListener('timeupdate', updateProgress);
        video.addEventListener('seeked', updateProgress);
        progress.addEventListener('input', () => {
            video.currentTime = Number(progress.value);
            updateProgress();
        });
        playback.addEventListener('touchstart', (event) => event.stopPropagation(), { passive: true });
        playback.addEventListener('touchend', (event) => event.stopPropagation(), { passive: true });
        playback.addEventListener('pointerdown', (event) => event.stopPropagation());
        updateProgress();
    };
    videos.forEach(setupVideoProgress);
    let userEnabledSound = false;
    let activeSlide = null;
    const setSearchOpen = (isOpen) => {
        searchInput.hidden = !isOpen;
        searchToggle.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
        searchToggle.setAttribute('aria-label', isOpen ? 'Close search' : 'Search media');
        searchToggle.title = isOpen ? 'Close search' : 'Search media';
        if (isOpen) {
            searchInput.focus();
        } else {
            searchInput.value = '';
            searchInput.dispatchEvent(new Event('input', { bubbles: true }));
        }
    };
    searchToggle.addEventListener('click', () => setSearchOpen(searchInput.hidden));
    searchInput.addEventListener('keydown', (event) => {
        if (event.key === 'Escape') {
            setSearchOpen(false);
            searchToggle.focus();
        }
    });
    searchInput.addEventListener('input', () => {
        const query = searchInput.value.trim().toLowerCase();
        slides.forEach((slide) => {
            const title = slide.querySelector('h2')?.textContent.toLowerCase() || '';
            const matches = title.includes(query);
            slide.hidden = !matches;
            if (!matches) slide.querySelector('video')?.pause();
        });
        feed.scrollTop = 0;
        activeSlide = null;
    });
    const mediaStorageKey = 'grace-school-media-actions';
    let mediaActions = {};
    try {
        mediaActions = JSON.parse(localStorage.getItem(mediaStorageKey) || '{}');
    } catch (error) {
        mediaActions = {};
    }
    const saveMediaActions = () => localStorage.setItem(mediaStorageKey, JSON.stringify(mediaActions));
    const saveMediaReaction = (reaction, slide, details = {}) => {
        const data = new URLSearchParams({
            action: 'media_reaction',
            media_path: slide.dataset.mediaKey,
            reaction,
            name: details.name || '',
            comment: details.comment || ''
        });
        return fetch('media.php', { method: 'POST', body: data }).then(async (response) => {
            const result = await response.json();
            if (!response.ok || !result.success) throw new Error('Media reaction could not be saved.');
            return result;
        });
    };
    const getVisibleSlides = () => slides.filter((slide) => !slide.hidden);
    const commentModal = document.getElementById('mediaCommentModal');
    const commentList = document.getElementById('mediaCommentList');
    const commentForm = document.getElementById('mediaCommentForm');
    const commentName = document.getElementById('mediaCommentName');
    const commentText = document.getElementById('mediaCommentText');
    let activeCommentSlide = null;
    const getComments = (slide) => {
        const comments = mediaActions[slide.dataset.mediaKey]?.comments;
        return Array.isArray(comments) ? comments : [];
    };
    const renderComments = (slide) => {
        commentList.replaceChildren();
        const comments = getComments(slide);
        if (!comments.length) {
            commentList.innerHTML = '<p class="media-comment-empty">No comments yet.</p>';
            return;
        }
        comments.forEach((comment) => {
            const item = document.createElement('article');
            item.className = 'media-comment';
            const name = document.createElement('strong');
            name.textContent = comment.name;
            const text = document.createElement('p');
            text.textContent = comment.comment;
            item.append(name, text);
            commentList.appendChild(item);
        });
    };
    const openComments = (slide) => {
        activeCommentSlide = slide;
        renderComments(slide);
        commentModal.hidden = false;
        commentName.focus();
    };
    const closeComments = () => {
        commentModal.hidden = true;
        activeCommentSlide = null;
    };
    document.getElementById('mediaCommentClose').addEventListener('click', closeComments);
    commentModal.addEventListener('click', (event) => {
        if (event.target === commentModal) closeComments();
    });
    document.addEventListener('keydown', (event) => {
        if (event.key === 'Escape' && !commentModal.hidden) closeComments();
    });
    commentForm.addEventListener('submit', async (event) => {
        event.preventDefault();
        if (!activeCommentSlide) return;
        const slide = activeCommentSlide;
        const key = slide.dataset.mediaKey;
        const state = mediaActions[key] || { liked: false, comments: [], shares: 0, downloads: 0 };
        if (!Array.isArray(state.comments)) state.comments = [];
        const comment = commentText.value.trim();
        const name = commentName.value.trim();
        const submitButton = commentForm.querySelector('button[type="submit"]');
        submitButton.disabled = true;
        try {
            await saveMediaReaction('comment', slide, { name, comment });
            state.comments.unshift({ name, comment });
            mediaActions[key] = state;
            saveMediaActions();
            renderComments(slide);
            commentForm.reset();
            slide.dataset.comments = String(Number(slide.dataset.comments || 0) + 1);
            slide.querySelector('[data-action="comment"] span').textContent = slide.dataset.comments;
        } catch (error) {
            window.alert('Your comment could not be saved. Please try again.');
        } finally {
            submitButton.disabled = false;
        }
    });
    const setupMediaActions = (slide) => {
        const key = slide.dataset.mediaKey;
        const savedState = mediaActions[key] || {};
        const state = {
            liked: false,
            comments: Array.isArray(savedState.comments) ? savedState.comments : [],
            shares: Number(slide.dataset.shares || 0),
            downloads: Number(savedState.downloads || slide.dataset.downloads || 0),
            likes: Number(slide.dataset.likes || 0),
        };
        const buttons = [...slide.querySelectorAll('.media-action')];
        const likeButton = slide.querySelector('[data-action="like"]');
        const media = slide.querySelector('img, video');
        let clickTimer = null;
        let lastMediaClick = 0;
        const showLikeHeart = (event) => {
            const heart = document.createElement('span');
            const slideBounds = slide.getBoundingClientRect();
            heart.className = 'media-heart-burst';
            heart.textContent = '❤️';
            heart.style.left = `${event.clientX - slideBounds.left}px`;
            heart.style.top = `${event.clientY - slideBounds.top}px`;
            heart.setAttribute('aria-hidden', 'true');
            slide.appendChild(heart);
            heart.addEventListener('animationend', () => heart.remove(), { once: true });
        };
        media?.addEventListener('click', (event) => {
            const now = Date.now();
            if (now - lastMediaClick < 350) {
                window.clearTimeout(clickTimer);
                lastMediaClick = 0;
                if (!state.liked) likeButton?.click();
                showLikeHeart(event);
                return;
            }
            lastMediaClick = now;
            if (!(media instanceof HTMLVideoElement)) return;
            window.clearTimeout(clickTimer);
            clickTimer = window.setTimeout(() => {
                if (media.paused) {
                    media.play().catch(() => {});
                } else {
                    media.pause();
                }
            }, 220);
        });
        const renderActions = () => {
            buttons.forEach((button) => {
                const action = button.dataset.action;
                const count = button.querySelector('span');
                const active = action === 'like' ? state.liked : false;
                button.classList.toggle('active', active);
                button.setAttribute('aria-pressed', active ? 'true' : 'false');
                if (action === 'like') count.textContent = String(state.likes);
                if (action === 'comment') count.textContent = String(Number(slide.dataset.comments || 0));
                if (action === 'share') count.textContent = String(state.shares);
                if (action === 'download') count.textContent = String(state.downloads);
            });
        };
        buttons.forEach((button) => button.addEventListener('click', async () => {
            const action = button.dataset.action;
            if (action === 'like') {
                state.liked = !state.liked;
                state.likes = Math.max(0, state.likes + (state.liked ? 1 : -1));
                if (state.liked) saveMediaReaction('like', slide).catch(() => window.alert('Unable to record your like.'));
            }
            if (action === 'download') {
                const media = slide.querySelector('img, video');
                const source = media?.currentSrc || media?.querySelector('source')?.src;
                if (!source) return;
                const downloadLink = document.createElement('a');
                downloadLink.href = source;
                downloadLink.download = source.split('/').pop().split('?')[0] || 'school-media';
                document.body.appendChild(downloadLink);
                downloadLink.click();
                downloadLink.remove();
                state.downloads += 1;
                slide.dataset.downloads = String(state.downloads);
                mediaActions[key] = state;
                saveMediaActions();
                renderActions();
                return;
            }
            if (action === 'comment') {
                openComments(slide);
                return;
            }
            if (action === 'share') {
                try {
                    if (navigator.share) {
                        await navigator.share({ title: slide.querySelector('h2')?.textContent || 'School media', url: window.location.href });
                    } else {
                        await navigator.clipboard.writeText(window.location.href);
                        window.alert('Link copied');
                    }
                    state.shares += 1;
                    slide.dataset.shares = String(state.shares);
                    saveMediaReaction('share', slide).catch(() => window.alert('The share could not be recorded.'));
                } catch (error) {
                    if (error.name !== 'AbortError') window.alert('Unable to share this media');
                }
                return;
            }
            mediaActions[key] = state;
            saveMediaActions();
            renderActions();
        }));
        renderActions();
    };
    slides.forEach(setupMediaActions);
    for (let index = slides.length - 1; index > 0; index -= 1) {
        const randomIndex = Math.floor(Math.random() * (index + 1));
        [slides[index], slides[randomIndex]] = [slides[randomIndex], slides[index]];
    }
    const slideFragment = document.createDocumentFragment();
    slides.forEach((slide) => slideFragment.appendChild(slide));
    feed.appendChild(slideFragment);

    videos.forEach((video) => video.addEventListener('play', () => {
        videos.forEach((otherVideo) => {
            if (otherVideo !== video) otherVideo.pause();
        });
    }));
    const playVisibleVideo = (slide, withSound = false) => {
        const video = slide.querySelector('video');
        videos.forEach((otherVideo) => {
            if (otherVideo !== video) otherVideo.pause();
        });
        if (activeSlide !== slide) {
            activeSlide = slide;
            if (video) video.currentTime = 0;
        }
        if (!video) return;
        if (withSound) userEnabledSound = true;
        video.muted = !userEnabledSound;
        video.play().catch(() => {});
    };
    const restartFeed = () => window.location.reload();
    const getCurrentSlideIndex = () => {
        const visibleSlides = getVisibleSlides();
        return visibleSlides.reduce((closestIndex, slide, index) => {
        const closestDistance = Math.abs(visibleSlides[closestIndex].offsetTop - feed.scrollTop);
        const slideDistance = Math.abs(slide.offsetTop - feed.scrollTop);
        return slideDistance < closestDistance ? index : closestIndex;
        }, 0);
    };
    const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry) => {
            if (!entry.isIntersecting || entry.intersectionRatio < 0.7) return;
            playVisibleVideo(entry.target, userEnabledSound);
        });
    }, { root: feed, threshold: [0.7] });
    slides.forEach((slide) => observer.observe(slide));
    document.addEventListener('keydown', (event) => {
        if (!['ArrowDown', 'ArrowRight', 'ArrowUp', 'ArrowLeft'].includes(event.key)) return;
        if (event.target.matches('input, textarea, select, video')) return;
        event.preventDefault();
        const current = getCurrentSlideIndex();
        const direction = event.key === 'ArrowDown' || event.key === 'ArrowRight' ? 1 : -1;
        const visibleSlides = getVisibleSlides();
        if (!visibleSlides.length) return;
        if (direction === 1 && current === visibleSlides.length - 1) return restartFeed();
        const nextSlide = visibleSlides[Math.max(0, Math.min(visibleSlides.length - 1, current + direction))];
        nextSlide?.scrollIntoView({ behavior: 'smooth', block: 'start' });
        if (nextSlide) playVisibleVideo(nextSlide, true);
    });
    let touchStartY = null;
    feed.addEventListener('touchstart', (event) => {
        touchStartY = event.changedTouches[0]?.clientY ?? null;
    }, { passive: true });
    feed.addEventListener('touchend', (event) => {
        const touchEndY = event.changedTouches[0]?.clientY ?? touchStartY;
        const current = getCurrentSlideIndex();
        const direction = touchStartY !== null && touchEndY !== null && Math.abs(touchStartY - touchEndY) > 24
            ? (touchStartY > touchEndY ? 1 : -1)
            : 0;
        const visibleSlides = getVisibleSlides();
        if (!visibleSlides.length) return;
        if (direction === 1 && current === visibleSlides.length - 1) return restartFeed();
        const targetIndex = Math.max(0, Math.min(visibleSlides.length - 1, current + direction));
        const targetSlide = visibleSlides[targetIndex];
        targetSlide?.scrollIntoView({ behavior: 'smooth', block: 'start' });
        if (targetSlide) playVisibleVideo(targetSlide, true);
        touchStartY = null;
    }, { passive: true });
    feed.addEventListener('wheel', (event) => {
        const current = getCurrentSlideIndex();
        const visibleSlides = getVisibleSlides();
        if (!visibleSlides.length) return;
        if (event.deltaY > 0 && current === visibleSlides.length - 1) return restartFeed();
        playVisibleVideo(visibleSlides[Math.max(0, Math.min(visibleSlides.length - 1, current))], true);
    }, { passive: true });
})();
</script><?php endif; ?>
