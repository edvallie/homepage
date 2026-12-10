// Dalton Valliere — resume
// Build:  typst compile dalton_valliere_resume.typ          (writes dalton_valliere_resume.pdf)
// Live:   typst watch dalton_valliere_resume.typ            (rebuilds on every save)

// ---------- Settings ----------
#let accent = rgb("#1F3A5F")
#let rule-color = rgb("#B8C0CC")
#let muted = rgb("#444444")

#set document(title: "Dalton Valliere — Resume", author: "Dalton Valliere")
#set page(paper: "us-letter", margin: (x: 0.62in, y: 0.54in))
#set text(
  // First installed font wins. Install Source Sans 3 for the canvas look.
  font: ("Source Sans 3", "Source Sans Pro", "Calibri", "Carlito", "Arial"),
  size: 9.75pt,
  fill: rgb("#1A1A1A"),
)
#set par(leading: 0.5em, justify: false)
#set list(indent: 2pt, body-indent: 6pt, spacing: 0.42em, marker: [•])

// ---------- Helpers ----------
#let section(title) = {
  v(8pt)
  text(size: 9.4pt, weight: "bold", tracking: 0.12em, fill: accent, upper(title))
  v(-6pt)
  line(length: 100%, stroke: 0.75pt + rule-color)
  v(1pt)
}

// One job: company, title, dates, then a list of bullets.
#let job(company, title, dates, ..bullets) = block(breakable: true, below: 11pt)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 12pt,
    text(size: 10.1pt)[*#company* — #title],
    align(right, text(size: 9.4pt, fill: muted, dates)),
  )
  #v(-3pt)
  #list(..bullets.pos())
]

// ---------- Header ----------
#grid(
  columns: (1fr, auto),
  align: (left + bottom, right + bottom),
  [
    #text(size: 24pt, weight: "bold")[Dalton Valliere] \
    #v(-4pt)
    #text(size: 11.25pt, weight: "semibold", fill: accent)[Senior Software Engineer · Full-Stack]
  ],
  text(size: 9.4pt, fill: rgb("#333333"))[
    Kalamazoo, MI \
    #link("mailto:jobs@daltonvalliere.com")[jobs\@daltonvalliere.com] · (248) 787-0771 \
    linkedin.com/in/daltonvalliere · github.com/edvallie
  ],
)
#v(-2pt)
#line(length: 100%, stroke: 1.5pt + accent)

#text(size: 10.1pt)[Full-stack developer who takes products from design through development and into production support. Builds data-heavy SaaS in PHP/Symfony and TypeScript/Node.js, with a focus on event-driven architecture on AWS.]

// ---------- Skills ----------
#section("Skills")
#grid(
  columns: (69pt, 1fr),
  column-gutter: 9pt,
  row-gutter: 0.55em,
  [*Languages*], [PHP, TypeScript, JavaScript, Python, SQL, Bash, Perl, sed/awk],
  [*Front-End*], [React, Bootstrap, jQuery, HTML5, CSS/SCSS, Twig],
  [*Back-End*], [Symfony MVC, Laravel, AWS Lambda, Node.js, REST APIs],
  [*Data*], [PostgreSQL, MySQL/MariaDB, MongoDB],
  [*Cloud / Infra*], [AWS (EC2, ELB/Auto-Scaling, S3, RDS, Lambda, CDK, CloudFormation, CloudFront, CloudWatch, Route 53, SQS, SNS, CodeDeploy), Docker/Compose, Apache/nginx/Tomcat, Ubuntu/CentOS/Amazon Linux],
  [*Tooling*], [Git/GitLab, Claude Code (agent files, skills, governance tests), Jira, Asana, OpenVPN, MediaWiki],
)

// ---------- Experience ----------
#section("Professional Experience")

#job("Firebrand Technologies", "Senior Software Engineer", "April 2023 – December 2026",
  [Lead Flywheel engineer – Firebrand's Backlist marketing platform for publishers (Symfony/PHP, Twig, PostgreSQL, AWS/CloudFormation)],
  [Core Ember engineer – Firebrand's next-generation product metadata system (TypeScript/Node.js, React, MongoDB, AWS Lambda/CDK)],
  [Helped set up the AI tools and guardrails for shipping quality code: agent files, skills and governance tests],
)

#job("Labroots Inc", "Senior Full Stack Developer", "November 2021 – April 2023",
  [Managed all aspects of AWS infrastructure],
  [Automated code deployment and release],
  [Symfony web development],
  [Built out pixel-perfect sites from Adobe XD mockups],
)

#job("Title-Check LLC", "Full Stack Developer", "March 2013 – November 2021",
  [Converted web services to a fully scalable AWS platform],
  [Re-wrote primary commerce website from scratch in Symfony2 MVC],
  [Designed and developed in-house escrow management system],
  [Object-oriented PHP web development and document generation],
  [RESTful API development],
  [Set up documentation platform and started initiative to document all regular IT and development processes],
  [Designed and developed in-house document retrieval API],
  [Managed networking infrastructure (DNS, DHCP, routing, VPN)],
  [Designed normalized database schemas to support custom applications],
  [Migrated servers into a KVM-based virtualized environment],
)

#job("Kaufman Financial Group", "Helpdesk Technician", "January 2012 – March 2013",
  [Created and managed MDT imaging process],
  [Supported more than 1,000 users in a Citrix environment],
)

#job("Western Michigan University – CS Department", "Systems Administrator", "Dec 2006 – Sep 2008, Sep 2010 – May 2011",
  [Provided programming support for CS students],
  [Used Bash scripting to automate backup and logging processes],
  [Managed MSDN software distribution for Computer Science faculty and students],
  [Hosted and maintained distribution mirrors for Ubuntu, MSDN, Gentoo, Knoppix, Sabayon, Cygwin, CentOS and Blastwave],
)

#job("Kellogg Company", "IT Intern – CRM Team", "June 2009 – September 2010",
  [Development inside a customized SAP CRM module with ABAP],
  [Oracle database management with TOAD],
  [Responsible for development of Access DuPage website, part of a community intern project],
  [Participated in testing systems for Program GO!, a full-scale implementation of the SAP HR module],
  [Project manager for the 2010 Kellogg's summer IT internship project],
)

#job("Western Michigan University – EUP", "LAN Specialist", "August 2008 – June 2009",
  [Supported Western Michigan University faculty with laptop swap-out initiative],
  [Deployed and maintained Debian-based servers],
)

// ---------- Education ----------
#section("Education")
*Western Michigan University*, Haworth College of Business \
Major: Computer Information Systems · Minor: General Business

// ---------- Volunteer ----------
#section("Volunteer & Other Activities")
- President, Computer Club at Western Michigan University
- Member, Business Technology Network at Western Michigan University
- Member, Kalamazoo Area Runners
- Member, Kalamazoo Institute of Arts
- Founder and team leader of the Collegiate Cyber Defense Competition Team at Western Michigan University
- Volunteered at Friendship Village Retirement Community teaching computer skills
- Organized and managed large-scale LAN parties on behalf of the Computer Club
