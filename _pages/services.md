---
layout: page
permalink: /services/
title: Services
description: Editorial and peer-review service by Mohammad-Javad Bayazi across AI, healthcare, engineering, and finance, plus research and community contributions.
nav: true
nav_order: 5
---

<!-- # Teaching -->

<!-- This section is for listing the courses you have taught. You can add links to materials if necessary. -->

<!-- - **Course 1:** Brief description of the course, university, and semester. -->
<!-- - **Course 2:** Brief description of the course, university, and semester. -->

## Reviewing Services

My reviewing expertise spans foundational AI research, engineering applications, medicine and healthcare, and finance, reflecting my commitment to advancing AI across diverse sectors.

For an up-to-date and verified list of my reviewing activities, please visit my [ORCID profile > Peer review section](https://orcid.org/0000-0002-3251-8491).

### Core Machine Learning & AI

- **[International Conference on Learning Representations (ICLR)](https://iclr.cc/):** Reviewed papers on deep learning. <!--and robustness.-->
- **[Transactions on Machine Learning Research](https://jmlr.org/tmlr/):** Reviewed papers on representation learning and robustness.
- **[Workshops at Conference on Neural Information Processing Systems (NeurIPS)](https://neurips.cc/):** Reviewed works focused on Artificial Intelligence, [Creativity & Generative AI](https://creativity-ai.github.io/), [Causality and Large Models](https://calm-workshop-2024.github.io/team/#reviewers) and [Time Series Analysis](https://neurips-time-series-workshop.github.io/).

### Medicine & Healthcare

- **[Artificial Intelligence in Medicine](https://www.sciencedirect.com/journal/artificial-intelligence-in-medicine):** Reviewed papers focused on application of Artificial Intelligence in Medicine.
- **[npj Digital Medicine](https://www.nature.com/npjdigitalmed/):** Reviewed papers focused on digital technologies (e.g. machine learning) in medicine and healthcare. [Impact Factor: 15.357, 5-year Journal Impact Factor: 17.0 (2024)](https://www.nature.com/npjdigitalmed/journal-impact)
- **[Scientific Reports Journal](https://www.nature.com/srep/):** Reviewed papers focused on Neuroscience, psychology and Artificial Intelligence.
- **[NeuroImage Journal](https://www.sciencedirect.com/journal/neuroimage):** Reviewed papers focused on cognitive psychology and Artificial Intelligence.
- **[Cognitive Computation Journal](https://link.springer.com/journal/12559):** Reviewed papers focused on cognitive psychology and Artificial Intelligence.

### Engineering & Applied AI

- **[Engineering Applications of Artificial Intelligence](https://www.sciencedirect.com/journal/engineering-applications-of-artificial-intelligence):** Reviewed works focused on application of Artificial Intelligence.

### Finance

- **[Workshop at International Conference on Learning Representations (ICLR)](https://neurips.cc/):** Reviewed works focused on Artificial Intelligence and Finance for the [ICLR 2025 Workshop Advances in Financial AI](https://sites.google.com/view/financialaiiclr25/home) workshop.

### Editorial Service

- **Springer Nature:** Invited to serve as a Reviewing Editor (November 2026).

## Review Certificates

Below is a collection of certificates I've received for my reviewing activities. Each certificate recognizes my contribution to the peer review process for various academic journals and conferences in the fields of artificial intelligence, machine learning, and their applications in finance, engineering, medicine and healthcare.

<div class="certificate-gallery">
  <div class="row mt-3">
    {% assign certificate_files = site.static_files | where_exp: "file", "file.path contains '/assets/pdf/rev_cert/'" | sort: "name" %} {% for
    certificate in certificate_files %}
    <div class="col-sm-6 col-md-4 mb-3">
      <div class="card h-100">
        <div class="card-body">
          <h5 class="card-title">{{ certificate.basename | replace: '_', ' ' }}</h5>
          <p class="card-text mt-2">
            <a href="{{ site.baseurl }}{{ certificate.path }}" target="_blank" rel="noopener noreferrer" class="btn btn-sm custom-btn-purple">
              <i class="fas fa-file-pdf"></i> View Certificate
            </a>
          </p>
        </div>
      </div>
    </div>
    {% endfor %}
  </div>
</div>

## Reviewer Training

Completed these Springer Nature Editorial Academy courses on November 30, 2026:

- **Beginning Your Peer Reviewer Journey**
- **Evaluating a Manuscript and Constructing Your Reviewer Report**

<div class="certificate-gallery">
  <div class="row mt-3">
    {% assign certificate_files = site.static_files | where_exp: "file", "file.path contains '/assets/pdf/reviewer_training/'" | sort: "name" %} {%
    for certificate in certificate_files %}
    <div class="col-sm-6 col-md-4 mb-3">
      <div class="card h-100">
        <div class="card-body">
          <h5 class="card-title">{{ certificate.basename | replace: '_', ' ' }}</h5>
          <p class="card-text mt-2">
            <a href="{{ site.baseurl }}{{ certificate.path }}" target="_blank" rel="noopener noreferrer" class="btn btn-sm custom-btn-purple">
              <i class="fas fa-file-pdf"></i> View Certificate
            </a>
          </p>
        </div>
      </div>
    </div>
    {% endfor %}
  </div>
</div>

<style>
  .certificate-gallery .card {
    transition:
      transform 0.3s ease,
      box-shadow 0.3s ease;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    border-color: rgba(var(--global-divider-color), 0.3);
    background-color: var(--global-card-bg-color);
  }
  .certificate-gallery .card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
  }
  .certificate-gallery .card-title {
    color: var(--global-text-color);
  }
  .certificate-gallery .card-text {
    color: var(--global-text-color-light);
  }
  .certificate-gallery .custom-btn-purple {
    background-color: #b509ac;
    border-color: #b509ac;
    color: white;
  }
  .certificate-gallery .custom-btn-purple:hover {
    background-color: #9c0893;
    border-color: #9c0893;
    color: white;
  }
  html[data-theme="dark"] .certificate-gallery .card {
    border-color: var(--global-divider-color);
  }
</style>

<!-- Legacy certificate links (kept for reference)
- **<a href="/home/assets/pdf/ٍEAAI_Certificate_EAAI_Recognised.pdf" style="text-decoration: underline;">Engineering Applications of Artificial Intelligence</a>**
- **<a href="/home/assets/pdf/AIIM_Reviewer_Certificate.pdf" style="text-decoration: underline;">Artificial Intelligence in Medicine</a>**
- **<a href="/home/assets/pdf/NPJDM_Reviewer_Certificate.pdf" style="text-decoration: underline;">npj Digital Medicine</a>**
- **<a href="/home/assets/pdf/NI_Reviewer_Certificate.pdf" style="text-decoration: underline;">NeuroImage</a>**
- **<a href="/home/assets/pdf/CC_Reviewer_Certificate.pdf" style="text-decoration: underline;">Springer Nature Cognitive Computation</a>**
- **<a href="/home/assets/pdf/SR_Reviewer_Certificate.pdf" style="text-decoration: underline;">Nature Scientific Reports</a>**
-->

<!-- # Other Professional Contributions -->

<!-- You can use this section to mention committee memberships or other service-related activities. -->

<!-- - **Committee 1:** Brief description of your role. -->
<!-- - **Conference Organization:** Brief description of the event and your involvement. -->
