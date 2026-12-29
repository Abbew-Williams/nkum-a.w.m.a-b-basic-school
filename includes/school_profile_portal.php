<?php
$profile_school_name = 'NKUM AMA B BASIC SCHOOL';
$portal_base_url = rtrim(gss_url(), '/');
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Discover the vision, mission, values and learning community of NKUM AMA B BASIC SCHOOL in Agona Nkum, Ghana.">
    <title>School Profile · <?= htmlspecialchars($profile_school_name, ENT_QUOTES, 'UTF-8') ?></title>
    <link rel="icon" type="image/png" href="<?= htmlspecialchars(gss_url('assets/images/favicon.png'), ENT_QUOTES, 'UTF-8') ?>">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="<?= htmlspecialchars(gss_url('assets/css/school-portal.css?v=10'), ENT_QUOTES, 'UTF-8') ?>">
</head>
<body>
    <a class="skip-link" href="#main">Skip to content</a>
    <div class="school-topline">
        <div class="school-container">
            <span><i class="bi bi-geo-alt-fill" aria-hidden="true"></i> Agona Nkum, Central Region, Ghana</span>
            <span>Excellence in Learning, Character in Living.</span>
        </div>
    </div>

    <header class="school-header" id="top">
        <nav class="school-container school-nav" aria-label="Main navigation">
            <a class="school-brand" href="#top">
                <img src="<?= htmlspecialchars(gss_url('assets/images/favicon.png'), ENT_QUOTES, 'UTF-8') ?>" alt="">
                <span><?= htmlspecialchars($profile_school_name, ENT_QUOTES, 'UTF-8') ?><small>Agona Nkum, Ghana</small></span>
            </a>
            <div class="school-nav-links">
                <a class="school-sign-in" href="<?= htmlspecialchars(gss_url('index.php?view=login'), ENT_QUOTES, 'UTF-8') ?>">Sign in</a>
            </div>
        </nav>
    </header>

    <main id="main">
        <section class="school-hero" aria-labelledby="school-hero-title">
            <img class="school-hero-image" src="<?= htmlspecialchars(gss_url('assets/images/potal/pic%202.png'), ENT_QUOTES, 'UTF-8') ?>" alt="Learners and teachers gathered in the school compound">
            <div class="school-hero-shade"></div>
            <div class="school-container school-hero-content">
                <span class="school-eyebrow"><i class="bi bi-mortarboard-fill" aria-hidden="true"></i> A community for learning and growth</span>
                <h1 id="school-hero-title">A bright future<br>begins <em>together.</em></h1>
                <p>Welcome to <?= htmlspecialchars($profile_school_name, ENT_QUOTES, 'UTF-8') ?>, where every learner is encouraged to grow in knowledge, character and confidence.</p>
                <div class="school-hero-actions">
                    <a class="school-button school-button-ghost" href="<?= htmlspecialchars($portal_base_url . '/media.php', ENT_QUOTES, 'UTF-8') ?>">Visit our media <i class="bi bi-images" aria-hidden="true"></i></a>
                    <a class="school-button school-button-light" href="https://oceandigital.store/agent/shop/AG080664/" target="_blank" rel="noopener noreferrer" aria-label="Buy data (opens in a new tab)">Buy Data <i class="bi bi-wifi" aria-hidden="true"></i></a>
                </div>
            </div>
            <div class="school-hero-motto">
                <span>Our motto</span>
                <strong>Excellence in Learning,<br>Character in Living.</strong>
            </div>
        </section>

        <section class="school-intro school-section" id="profile">
            <div class="school-container school-intro-grid">
                <div>
                    <span class="school-kicker">Welcome to our school</span>
                    <h2>Learning with purpose.<br>Growing with character.</h2>
                </div>
                <div class="school-intro-copy">
                    <p>At <?= htmlspecialchars($profile_school_name, ENT_QUOTES, 'UTF-8') ?>, we believe every child can succeed when supported by quality education, guidance, encouragement and a caring learning environment.</p>
                    <p>Our school community works together to help learners achieve their potential and become responsible, confident contributors to society.</p>
                    <div class="school-address"><i class="bi bi-pin-map-fill" aria-hidden="true"></i><span>P.O. Box 240<br>Agona Swedru, Central Region, Ghana</span></div>
                </div>
            </div>
        </section>

        <section class="school-statements school-section" id="vision">
            <div class="school-container">
                <div class="school-section-heading">
                    <span class="school-kicker">Our direction</span>
                    <h2>What guides us</h2>
                    <p>A shared purpose shapes the way we teach, learn and care for one another.</p>
                </div>
                <div class="school-statement-grid">
                    <article class="school-statement-card school-vision-card">
                        <div class="school-card-icon"><i class="bi bi-binoculars-fill" aria-hidden="true"></i></div>
                        <span class="school-card-label">Our vision</span>
                        <h3>Preparing learners for a meaningful future</h3>
                        <p>To become a leading basic school that nurtures academically excellent, morally upright, creative, confident, and responsible learners who are prepared to contribute meaningfully to society.</p>
                    </article>
                    <article class="school-statement-card school-mission-card">
                        <div class="school-card-icon"><i class="bi bi-compass-fill" aria-hidden="true"></i></div>
                        <span class="school-card-label">Our mission</span>
                        <h3>Quality education for every learner</h3>
                        <p>To provide quality, inclusive, and learner-centred education through effective teaching and learning, discipline, innovation, creativity, character development, and the promotion of learners' physical, emotional, social, and academic well-being.</p>
                    </article>
                </div>
            </div>
        </section>

        <section class="school-values school-section" id="values">
            <div class="school-container">
                <div class="school-section-heading">
                    <span class="school-kicker">The way we learn and live</span>
                    <h2>Our core values</h2>
                    <p>These values guide our choices, relationships and shared growth.</p>
                </div>
                <div class="school-values-grid">
                    <article class="school-value-card">
                        <i class="bi bi-award-fill" aria-hidden="true"></i>
                        <h3>Academic Excellence</h3>
                        <p>Striving for the highest standards in teaching and learning.</p>
                    </article>
                    <article class="school-value-card">
                        <i class="bi bi-shield-check" aria-hidden="true"></i>
                        <h3>Discipline</h3>
                        <p>Promoting self-control, responsibility, punctuality, and respect.</p>
                    </article>
                    <article class="school-value-card">
                        <i class="bi bi-heart-fill" aria-hidden="true"></i>
                        <h3>Integrity</h3>
                        <p>Upholding honesty, fairness, and strong moral principles.</p>
                    </article>
                    <article class="school-value-card">
                        <i class="bi bi-lightbulb-fill" aria-hidden="true"></i>
                        <h3>Creativity &amp; Innovation</h3>
                        <p>Encouraging critical thinking, problem-solving, and innovative ideas.</p>
                    </article>
                    <article class="school-value-card">
                        <i class="bi bi-people-fill" aria-hidden="true"></i>
                        <h3>Respect</h3>
                        <p>Valuing learners, teachers, parents, school authorities, and the wider community.</p>
                    </article>
                    <article class="school-value-card">
                        <i class="bi bi-flower1" aria-hidden="true"></i>
                        <h3>Well-being</h3>
                        <p>Promoting the physical, emotional, social, and psychological well-being of every learner.</p>
                    </article>
                    <article class="school-value-card">
                        <i class="bi bi-person-arms-up" aria-hidden="true"></i>
                        <h3>Teamwork</h3>
                        <p>Fostering collaboration among staff, learners, parents, stakeholders, and the community.</p>
                    </article>
                </div>
            </div>
        </section>

        <section class="school-commitment school-section" id="commitment">
            <div class="school-container school-commitment-grid">
                <div class="school-commitment-photo">
                    <img src="<?= htmlspecialchars(gss_url('assets/images/potal/pic%204.png'), ENT_QUOTES, 'UTF-8') ?>" alt="Teacher leading a classroom lesson with learners">
                    <span><i class="bi bi-book-half" aria-hidden="true"></i> Learning through curiosity and care</span>
                </div>
                <div class="school-commitment-copy">
                    <span class="school-kicker">Our commitment</span>
                    <h2>Every learner matters.<br>Every possibility counts.</h2>
                    <p>At <?= htmlspecialchars($profile_school_name, ENT_QUOTES, 'UTF-8') ?>, we are committed to raising academic performance, nurturing character, promoting creativity and innovation, and prioritising the well-being of every learner.</p>
                    <p>We believe that every child has the potential to succeed when provided with quality education, guidance, encouragement, discipline, and a supportive learning environment.</p>
                </div>
            </div>
        </section>

        <section class="school-gallery school-section" aria-labelledby="school-gallery-title">
            <div class="school-container">
                <div class="school-section-heading school-gallery-heading">
                    <div>
                        <span class="school-kicker">A glimpse of school life</span>
                        <h2 id="school-gallery-title">Growing together</h2>
                    </div>
                </div>
                <div class="school-gallery-grid">
                    <figure class="school-gallery-large">
                        <img src="<?= htmlspecialchars(gss_url('assets/images/potal/pic%203.png'), ENT_QUOTES, 'UTF-8') ?>" alt="Learners standing together outside a classroom" loading="lazy">
                        <figcaption>Confidence grows in a supportive community.</figcaption>
                    </figure>
                    <figure>
                        <img src="<?= htmlspecialchars(gss_url('assets/images/potal/pic%205.png'), ENT_QUOTES, 'UTF-8') ?>" alt="School community gathered for an event" loading="lazy">
                        <figcaption>Celebrating our school community.</figcaption>
                    </figure>
                    <figure>
                        <img src="<?= htmlspecialchars(gss_url('assets/images/potal/pic%206.png'), ENT_QUOTES, 'UTF-8') ?>" alt="School staff sharing a moment together" loading="lazy">
                        <figcaption>Working together for our learners.</figcaption>
                    </figure>
                </div>
            </div>
        </section>

        <section class="school-videos school-section" aria-labelledby="school-videos-title">
            <div class="school-container">
                <div class="school-section-heading">
                    <span class="school-kicker">Stories from our community</span>
                    <h2 id="school-videos-title">School life in motion</h2>
                    <p>Watch moments that reflect our learning community and care for every learner.</p>
                </div>
                <div class="school-video-grid">
                    <article class="school-video-card">
                        <video controls preload="metadata" playsinline aria-label="Learning across languages video">
                            <source src="<?= htmlspecialchars(gss_url('assets/images/potal/familybackground.mp4'), ENT_QUOTES, 'UTF-8') ?>" type="video/mp4">
                            Your browser does not support HTML video.
                        </video>
                        <h3>Learning across languages</h3>
                        <p>Learners may speak different languages at home. Our teachers help make lessons clear so every child can understand, learn and communicate.</p>
                    </article>
                    <article class="school-video-card">
                        <video controls preload="metadata" playsinline aria-label="Inclusive learning video">
                            <source src="<?= htmlspecialchars(gss_url('assets/images/potal/disabled.mp4'), ENT_QUOTES, 'UTF-8') ?>" type="video/mp4">
                            Your browser does not support HTML video.
                        </video>
                        <h3>Inclusive learning</h3>
                        <p>Every learner deserves respect, understanding and the opportunity to participate in learning.</p>
                    </article>
                    <article class="school-video-card">
                        <video controls preload="metadata" playsinline aria-label="Communication and learning video">
                            <source src="<?= htmlspecialchars(gss_url('assets/images/potal/unbletospeackwell.mp4'), ENT_QUOTES, 'UTF-8') ?>" type="video/mp4">
                            Your browser does not support HTML video.
                        </video>
                        <h3>Communication and learning</h3>
                        <p>Some learners understand the language but stammer when speaking. Patient listening and encouragement help them express themselves and participate in class.</p>
                    </article>
                </div>
            </div>
        </section>

    </main>

    <footer class="school-footer">
        <div class="school-container school-footer-inner">
            <a class="school-brand school-footer-brand" href="#top">
                <img src="<?= htmlspecialchars(gss_url('assets/images/favicon.png'), ENT_QUOTES, 'UTF-8') ?>" alt="">
                <span><?= htmlspecialchars($profile_school_name, ENT_QUOTES, 'UTF-8') ?><small>Excellence in Learning, Character in Living.</small></span>
            </a>
            <div class="school-footer-address">
                <span>P.O. Box 240, Agona Swedru, Central Region, Ghana</span>
            </div>
            <div class="school-footer-contact" aria-label="School contact details">
                <a href="tel:<?= htmlspecialchars($school_phone_link, ENT_QUOTES, 'UTF-8') ?>">
                    <i class="bi bi-telephone-fill" aria-hidden="true"></i>
                    <span><?= htmlspecialchars($school_phone, ENT_QUOTES, 'UTF-8') ?></span>
                </a>
                <a href="mailto:<?= htmlspecialchars($school_email, ENT_QUOTES, 'UTF-8') ?>">
                    <i class="bi bi-envelope-fill" aria-hidden="true"></i>
                    <span><?= htmlspecialchars($school_email, ENT_QUOTES, 'UTF-8') ?></span>
                </a>
            </div>
            <small class="school-copyright">&copy; <?= date('Y') ?> <?= htmlspecialchars($profile_school_name, ENT_QUOTES, 'UTF-8') ?></small>
        </div>
    </footer>
</body>
</html>
