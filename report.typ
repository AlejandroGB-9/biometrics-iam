#import "report-template.typ": report

#show: report.with(
  title: "Biometrics Work Assignment",
  subject: "Identification and Authentication",
  authors: (
    "Andrés Dos Santos - xxxxxxxxx",
    "Alejandro García - 100451059",
  ),
)

#show link: set text(fill: blue)

#set table(
  align: (x, y) => if y == 0 { center } else { left },
  inset: (x: 8pt, y: 4pt),
  stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
)

#outline(title: [Index], indent: auto)

#pagebreak()

= Introduction

This report presents an evaluation of the robustness of a fingerprint-based biometric system against Presentation Attacks (PAs). As part of the Master in Cybersecurity, this assignment involves assessing how physical or digital artifacts can bypass capture systems.

Fingerprint biometrics was selected due to its historical significance and high technical performance, characterized by very high universality, unicity, and stability. The evaluation focuses on "pure" Presentation Attacks, where a physical artifact—such as a silicon mould—is used to impersonate a legitimate user.

The primary goal of this study is to determine the system's susceptibility to such attacks by following a rigorous evaluation methodology, including subject-level and trial-level processes, to identify potential vulnerabilities in the capture device's liveness detection capabilities.

= Biometric Mode and Attack Description
  == Fingerprint Biometrics and Selected Capture Device
  == Description of the Presentation Attack
= Evaluation Methodology
  == Overall View of the Scenario Evaluation
  == TEST-level Process
  == SUBJECT-level Process
  == TRIAL-level Process
= Evaluation Report and Results
  == Test Crew Demographic Analysis
  == Test Results and Data Analysis
  == Photographs and Videos of Settings
= Conclusions and Lessons Learned

