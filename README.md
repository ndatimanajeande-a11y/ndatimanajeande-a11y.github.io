# Ndatimana Jean de Dieu — Personal Portfolio

Official portfolio website for **Ndatimana Jean de Dieu**, a Computer Science student and emerging technology builder based in Rwanda.

## Live website

- Homepage: https://ndatimanajeande-a11y.github.io/
- Projects: https://ndatimanajeande-a11y.github.io/projects.html
- Articles: https://ndatimanajeande-a11y.github.io/blog.html

## Website features

- Responsive portfolio layout for desktop and mobile
- Project and article pages
- Search-engine metadata, canonical URLs, structured data and XML sitemap
- Accessible navigation, skip links and keyboard focus styles
- Read-aloud and browser-supported voice input
- Optional language translation and theme controls
- Reduced-motion support and subtle page animations
- Custom branded 404 page

## Featured project prototype

- Ripple Rwanda logistics concept: https://ndatimanajeande-a11y.github.io/ripple-rwanda/
- This is a front-end demonstration only. Booking, QR-style visuals, tracking and partner enquiries are not connected to a live backend.

## Publishing

This repository is configured as a GitHub Pages user site. Changes committed to the default branch are published at the homepage URL above. The sitemap is available at:

https://ndatimanajeande-a11y.github.io/sitemap.xml

## Clean-water project video

The Projects page includes a video player that expects a file named `clean-water-project.mp4` in the repository root. Add that MP4 to the root of this repository for the player to display the video. The video is a separate media asset and is not embedded in the HTML file.

## Content accuracy

Project descriptions distinguish early research and author-reported impact from independently verified results. The water-filtration research is preliminary and is not a certification of drinking-water safety.


## GlobalPath student opportunity platform

- Live platform: https://ndatimanajeande-a11y.github.io/globalpath/
- About: https://ndatimanajeande-a11y.github.io/globalpath/about.html
- Privacy notice: https://ndatimanajeande-a11y.github.io/globalpath/privacy.html
- Terms of use: https://ndatimanajeande-a11y.github.io/globalpath/terms.html

GlobalPath is a free, static opportunity-discovery directory for students worldwide. It links to external scholarship databases, university resources, internships, research participation and work platforms. The profile matcher ranks the existing directory entries by simple text-based relevance; its scores are not admissions or hiring probabilities.

### Hosting and deployment

GlobalPath lives in the `globalpath/` folder of this GitHub Pages repository. It is published automatically with the rest of this user-site repository when changes are committed to the `main` branch. No build command, package manager, database or paid hosting plan is required.

To publish from a fresh copy of this repository, open **Settings → Pages** in GitHub and select **Deploy from a branch**, branch **main**, folder **/(root)**. Keep the GlobalPath files in `/globalpath`; its public URL will be `https://ndatimanajeande-a11y.github.io/globalpath/`.

### Current technical scope

- Static HTML, CSS and JavaScript; no build step or server required.
- Student profile, saved opportunities and tracker statuses are stored in browser local storage only.
- No online account, cloud synchronization, live vacancy feed, email alerts, payment processing or application submission.
- Directory records and deadlines must be reviewed and updated manually. Always verify the official provider page before applying.
- Privacy and terms pages describe the current prototype and must be updated before adding accounts, analytics, forms or server-side storage.
