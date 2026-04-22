#import "report-template.typ": report

#show: report.with(
  title: "Biometrics Work Assignment",
  subject: "Identification and Authentication",
  authors: (
    "Andrés Dos Santos - 100542779",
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

In the current era of ubiquitous digitization, the paradigm of identity management has shifted from traditional knowledge-based and token-based systems toward biometric solutions. Biometrics, defined as the automated recognition of individuals based on their physiological and behavioral characteristics, offers a robust framework for establishing a singular link between a digital identity and a physical person. This technological evolution is driven by the search for increased security, non-repudiation, and enhanced user convenience in critical infrastructure and mobile ecosystems.

However, as biometric deployments proliferate, so does the sophistication of adversarial strategies. The security of a biometric system is not merely a function of its recognition accuracy—quantified by False Match Rates (FMR) and False Non-Match Rates (FNMR)—but also its resilience against Presentation Attacks (PAs). These attacks involve the use of biometric artifacts to subvert the system's intended policy by impersonating a legitimate user or obfuscating one's own identity.

This report documents a formal evaluation of the robustness of a specific biometric modality. Following the international standards for scenario evaluation, this study characterizes the system's susceptibility to physical artifacts. By analyzing the interaction between the capture device and external stimuli, we evaluate the effectiveness of Liveness Detection (LD) mechanisms. The methodology adheres to a structured framework comprising subject-level demographic analysis and trial-level performance metrics, aiming to provide a comprehensive assessment of the system's defensive posture within an academic framework.

//This document presents an evaluation of the robustness of a fingerprint-based biometric system against Presentation Attacks (PAs). As part of the Master in Cybersecurity, this assignment involves assessing how physical or digital artifacts can bypass capture systems.

//Fingerprint biometrics was selected due to its historical significance and high technical performance, characterized by very high universality, unicity, and stability. The evaluation focuses on "pure" Presentation Attacks, where a physical artifact—such as a silicon mould—is used to impersonate a legitimate user.

//The primary goal of this study is to determine the system's susceptibility to such attacks by following a rigorous evaluation methodology, including subject-level and trial-level processes, to identify potential vulnerabilities in the capture device's liveness detection capabilities.

= Biometric Mode and Attack Description
  == Fingerprint Biometrics and Selected Capture Device
  
  Fingerprint recognition remains one of the most widely deployed physiological biometric modalities due to its high entropy and the permanence of the epidermal ridge patterns. From a morphological perspective, a fingerprint is characterized by a system of ridges and valleys that form unique patterns. Following the taxonomy established by Galton, these patterns are broadly categorized into loops, whorls, and arches, which provide the first level of classification (Class Level). 

	At a more granular level (Point Level), the uniqueness of the trait is derived from minutiae—local ridge discontinuities such as endings and bifurcations. The high spatial frequency of these features allows for a high degree of freedom, enabling the system to achieve low False Match Rates (FMR) even in large-scale deployments.

	The capture device utilized in this evaluation is the integrated Touch ID sensor of a MacBook Air M1 (2020). Technically, this device employs a high-resolution capacitive sensing architecture. Unlike optical sensors that capture a visual representation of the surface, this capacitive sensor measures the electrical potential difference between the sensor plate and the ridges of the skin. The valleys, being further from the sensor surface, result in a different capacitance, allowing the system to reconstruct a high-definition mathematical representation of the fingerprint. This device is further reinforced by a "Secure Enclave" coprocessor, which performs the matching and template storage in an isolated hardware environment to ensure end-to-end security and privacy.
  
  == Description of the Presentation Attack
  
  The integrity of a biometric system is fundamentally challenged by the Presentation Attack (PA), defined as the submission of a Presentation Attack Instrument (PAI) to the biometric capture system. In this evaluation, the attack is categorized as a "Physical Interaction" or "Pure Presentation Attack," where an artificial replica of the authorized user’s fingerprint is presented to the MacBook's Touch ID sensor.

	The PAI used in this study is a synthetic artifact created through a "Collaborative Attack" (or "Known-Subject Attack"). The process involves the voluntary cooperation of the subject to create a negative mould using a high-fidelity silicone-based material (e.g., Siligum). This mould serves as the template for the final PAI, which is cast using conductive materials. 

	Given the capacitive nature of the M1 Touch ID sensor, the PAI must not only replicate the spatial geometry of the ridges but also mimic the electrical conductivity of human skin. Therefore, the artifact is treated with a thin layer of graphite or high-moisture gelatin to ensure the capacitive discharge required by the sensor is triggered. The attack seeks to exploit potential vulnerabilities in the system’s Liveness Detection (LD) or Spoof Detection algorithms, which are intended to differentiate between the complex dielectric properties of living tissue and the static properties of synthetic polymers.
  
= Evaluation Methodology

The assessment of biometric robustness within this research framework is conducted through a structured "Scenario Evaluation." This methodology is designed to empirically determine the vulnerability of the biometric capture system—specifically the MacBook Air M1 capacitive sensor—against physical Presentation Attacks (PAs). By adhering to standardized evaluation protocols, we ensure that the metrics derived (such as APCER and BPCER) are both reproducible and statistically significant within the context of fingerprint-based identity management.

  == Overall View of the Scenario Evaluation
  
  To maintain high granularity and capture the stochastic nature of biometric interactions, this evaluation adopts a hierarchical organizational structure. Departing from linear models, this research utilizes an alternative path that prioritizes the interaction between the individual subject and the diverse array of attack settings. The hierarchy is defined as follows:
  
  *TESTS* $arrow.r$ *SUBJECTS* $arrow.r$ *SETTINGS* $arrow.r$ *TRIALS* $arrow.r$ *ATTEMPTS*
  
  In this paradigm, a *TEST* represents the global evaluation of a single biometric modality (fingerprint) on a specific hardware interface. Within each test, a cohort of *SUBJECTS* is established. For each subject, multiple *SETTINGS* are developed—encompassing both "Bona Fide" (legitimate) presentations and "Presentation Attack Instruments" (PAIs) constructed from varying synthetic materials. Each setting is then evaluated through a series of *TRIALS*, which are composed of individual *ATTEMPTS*. This multi-layered approach allows for the isolation of variables such as skin condition, material conductivity, and sensor sensitivity.
  
  == TEST-level Process
  
  The TEST level serves as the experimental container for evaluating the robustness of the biometric system against unauthorized access. The objective is to characterize the behavior of the MacBook Air M1’s Touch ID when presented with both legitimate traits and fraudulent artifacts.
  
  //image
  
  At this level, the environmental conditions are standardized to minimize external noise. For fingerprint biometrics, this involves maintaining a consistent ambient temperature and humidity, as these factors significantly influence the dielectric properties of the finger-sensor interface. The test is considered complete only after all defined subjects have interacted with all prescribed attack settings, providing a holistic view of the system’s defensive posture against spoofing attempts.
  
  == SETTINGS-level Configured
  
  
  
  == SUBJECT-level Process
  
  The SUBJECT level focuses on the enrollment and characterization of the individuals participating in the evaluation. This process is bifurcated into two distinct phases: Enrollment and Bona Fide data collection.
  
  //image
  
  During the initial phase, a high-quality "Template" is generated for each subject. Given the capacitive nature of the target device, enrollment requires the subject to provide multiple impressions of the ridge-valley structure to ensure a comprehensive mapping of minutiae points. Subsequent to enrollment, subjects participate in "Bona Fide" trials to establish a baseline for system performance. This level is critical for understanding "Intra-class variability"—how the same subject's fingerprint may vary across different trials due to pressure, contact angle, or moisture—ensuring that the subsequent evaluation of attack settings is grounded in a robust baseline of legitimate system behavior.
  
  == TRIAL-level Process
  
  A TRIAL is defined as a specific instance of interaction between an operator (subject or attacker) and the biometric capture system using a designated setting. To simplify the experimental complexity while maintaining rigor, each trial consists of a sequence of *ATTEMPTS*, governed by two primary parameters:
  
  1. *MAX_ATTEMPTS*: A threshold of $N$ attempts (typically 5) allowed per trial.
  2. *Waiting Time*: A mandatory interval between attempts to allow the capacitive sensor to reset its electrical state.
  
  In the context of the MacBook Air M1, an attempt is considered a "PASS" if the system successfully matches the input (either the real finger or the PAI) against the stored template. Conversely, a "FAIL" occurs if the system rejects the input or fails to acquire the image due to insufficient conductivity or poor ridge definition. A trial is concluded successfully if any attempt results in a match. If the threshold of MAX_ATTEMPTS is reached without a successful match, the trial is logged as a failure, contributing to the calculation of the Attack Presentation Classification Error Rate (APCER) for that specific setting.
  
= Evaluation Report and Results
  == Test Crew Demographic Analysis
  == Test Results and Data Analysis
  == Photographs and Videos of Settings
= Conclusions and Lessons Learned
