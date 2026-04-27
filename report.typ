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

#show table: set text(size: 9.5pt)
#set table(
  align: (x, y) => if y == 0 { center } else { left },
  inset: (x: 8pt, y: 4pt),
  stroke: (x, y) => if y <= 1 { (top: 0.5pt) },
)

// Index of content
#outline(title: [INDEX], indent: auto)
#pagebreak()

#outline(
  title: [FIGURE INDEX],
  target: figure.where(kind: image),
)
#pagebreak()

#outline(
  title: [TABLE INDEX],
  target: figure.where(kind: table),
)
#pagebreak()

// Body: Arabic numbering 
#set page(numbering: "1")
#counter(page).update(1)

= Introduction

In the current era of ubiquitous digitization, the paradigm of identity management has shifted from traditional knowledge-based and token-based systems toward biometric solutions. Biometrics, defined as the automated recognition of individuals based on their physiological and behavioral characteristics, offers a robust framework for establishing a singular link between a digital identity and a physical person. This technological evolution is driven by the search for increased security, non-repudiation, and enhanced user convenience in critical infrastructure and mobile ecosystems.

However, as biometric deployments proliferate, so does the sophistication of adversarial strategies. The security of a biometric system is not merely a function of its recognition accuracy—quantified by False Match Rates (FMR) and False Non-Match Rates (FNMR)—but also its resilience against Presentation Attacks (PAs). These attacks involve the use of biometric artifacts to subvert the system's intended policy by impersonating a legitimate user or obfuscating one's own identity.

This report documents a formal evaluation of the robustness of a specific biometric modality. Following the international standards for scenario evaluation, this study characterizes the system's susceptibility to physical artifacts. By analyzing the interaction between the capture device and external stimuli, we evaluate the effectiveness of Liveness Detection (LD) mechanisms. The methodology adheres to a structured framework comprising subject-level demographic analysis and trial-level performance metrics, aiming to provide a comprehensive assessment of the system's defensive posture within an academic framework.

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
  
  #figure(
	  image("images/overall-view.png", width: 30%),
	  caption: "Evaluation elements hierarchical relantionship",
	)
  
  In this paradigm, a *TEST* represents the global evaluation of a single biometric modality (fingerprint) on a specific hardware interface. Within each test, a cohort of *SUBJECTS* is established. For each subject, multiple *SETTINGS* are developed—encompassing both "Bona Fide" (legitimate) presentations and "Presentation Attack Instruments" (PAIs) constructed from varying synthetic materials. Each setting is then evaluated through a series of *TRIALS*, which are composed of individual *ATTEMPTS*. This multi-layered approach allows for the isolation of variables such as skin condition, material conductivity, and sensor sensitivity.
  
  == TEST-level Process
  
  The TEST level serves as the experimental container for evaluating the robustness of the biometric system against unauthorized access. The objective is to characterize the behavior of the MacBook Air M1’s Touch ID when presented with both legitimate traits and fraudulent artifacts.
  
  #figure(
	  image("images/test-level.png", width: 80%),
	  caption: "TEST-level process flowchart",
	)
  
  At this level, the environmental conditions are standardized to minimize external noise. For fingerprint biometrics, this involves maintaining a consistent ambient temperature and humidity, as these factors significantly influence the dielectric properties of the finger-sensor interface. The test is considered complete only after all defined subjects have interacted with all prescribed attack settings, providing a holistic view of the system’s defensive posture against spoofing attempts.
  
  == SUBJECT-level Process
  
  The SUBJECT level focuses on the enrollment and characterization of the individuals participating in the evaluation. This process is bifurcated into two distinct phases: Enrollment and Bona Fide data collection.
  
  #figure(
	  image("images/subject-level.png", width: 80%),
	  caption: "SUBJECT-level process flowchart",
	)
  
  During the initial phase, a template is generated for each subject. Given the capacitive nature of the target device, enrollment requires the subject to provide multiple impressions of the ridge-valley structure to ensure a comprehensive mapping of minutiae points. Subsequent to enrollment, subjects participate in "Bona Fide" trials to establish a baseline for system performance. This level is critical for understanding "Intra-class variability"—how the same subject's fingerprint may vary across different trials due to pressure, contact angle, or moisture—ensuring that the subsequent evaluation of attack settings is grounded in a robust baseline of legitimate system behavior. A minimal number of 12 subjects (3 bona fide SUBJECTS with 4 fingers each) are required.
  
  == TRIAL-level Process
  
  A TRIAL is defined as a specific instance of interaction between an operator (subject or attacker) and the biometric capture system using a designated setting. To simplify the experimental complexity while maintaining rigor, each trial consists of a sequence of *ATTEMPTS*, governed by two primary parameters:
  
  1. *MAX_ATTEMPTS*: A threshold of $N$ attempts allowed per trial, where $N$ equals 3.
  2. *Waiting Time*: A mandatory interval between attempts to allow the capacitive sensor to reset its electrical state.
  3. *MIN_TRIALS*: A threshold of $N$ minimum trials per fingerprint in a test, where $N$ equals 10.
  
  #figure(
	  image("images/trials-level.png", width: 80%),
	  caption: "TRIAL-level process flowchart",
	)
  
  In the context of the MacBook Air M1, an attempt is considered a "PASS" if the system successfully matches the input (either the real finger or the PAI) against the stored template. Conversely, a "FAIL" occurs if the system rejects the input or fails to acquire the image due to insufficient conductivity or poor ridge definition. A trial is concluded successfully if any attempt results in a match. If the threshold of MAX_ATTEMPTS is reached without a successful match, the trial is logged as a failure, contributing to the calculation of the Attack Presentation Classification Error Rate (APCER) for that specific setting.
  
= Evaluation Report and Results

This section details the empirical findings derived from the scenario evaluation. The objective is to quantify the performance and robustness of the MacBook Air M1 Touch ID sensor when subjected to various Presentation Attack Instruments (PAIs). The results are analyzed through the lens of biometric security standards, focusing on the intersection of material science and capacitive sensing vulnerabilities.

  == Test Crew Demographic Analysis
  
  To ensure the statistical relevance of the evaluation, a specific cohort was selected. Demographic analysis is a critical component of biometric testing, as factors such as age and professional activity can influence the physiological condition of the epidermal ridges (e.g., ridge wornness or skin moisture levels), which in turn affects the False Non-Match Rate (FNMR) and Failure to Acquire (FTA) rates.
  
  #figure(
	  table(
		  columns: (auto, 1fr, 1fr, 1fr, 1fr),
		  inset: 10pt,
		  align: horizon,
		  [*Subject Nº*], [*Age Range*], [*Gender*], [*Relation with technology*], [*Occupation*],
		  [1], [23-24], [Male], [Exceptional], [Academic/Professional],
		  [2], [25-26], [Male], [Exceptional], [Academic],
		  [3], [20-21], [Male], [Exceptional], [Academic],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Crew Demographics],
	) <table-demographics>
	
  == Test Fingerprints Used Analysis
  
  The selection of specific digits for biometric evaluation is governed by the morphological quality of the ridge patterns. In this study, we utilize the first three digits of each hand. It is a well-documented phenomenon in biometric forensics that the ring finger (4th digit) and the little finger (5th digit) typically exhibit significantly lower quality due to smaller surface area and reduced ridge definition. To maintain high fidelity in the experimental data and minimize outliers caused by poor natural acquisition, these digits have been excluded from the evaluation.
  
  #figure(
	  table(
		  columns: (1fr, 1fr, 1fr),
		  inset: 10pt,
		  align: horizon,
		  [*Hand*], [*Finger*], [*Abbreviation*],
		  [Right], [Thumb], [RH-THUMB],
		  [Right], [Index], [RH-INDEX],
		  [Right], [Middle], [RH-MIDDLE],
		  [Left], [Thumb], [LH-THUMB],
		  [Left], [Index], [LH-INDEX],
		  [Left], [Middle], [LH-MIDDLE],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Used Fingerprints],
	) <table-fingerprints>
  
  == Test Used Materials Analysis
  
  The efficacy of a Presentation Attack is largely dependent on the dielectric and mechanical properties of the material used to construct the PAI. For a capacitive sensor like the Touch ID, the material must not only replicate the physical ridge-valley geometry but also possess sufficient conductivity to trigger the sensor's electrical discharge.
  
  #figure(
	  table(
		  columns: (1fr, 2fr),
		  inset: 10pt,
		  align: horizon,
		  [*Material*], [*Description*],
		  [Play-Doh], [A high-saline modeling compound that offers excellent malleability for negative mould creation. Its high water and salt content provides the necessary conductivity to bypass capacitive thresholds.],
		  [Gelatine], [An organic hydrocolloid that closely mimics the thermal and electrical properties of human tissue. When prepared with specific concentrations, it provides a high-fidelity replica of the epidermal surface.],
		  [Liquid Silicone], [An RTV (Room Temperature Vulcanizing) polymer utilized for its superior mechanical stability. While naturally insulating, it allows for the highest level of ridge detail replication, requiring external moisture or conductive coating for capacitive activation.],
		  [Wet Paper], [A cellulose-based substrate that relies on capillary action to hold moisture. It is used to evaluate the sensor's susceptibility to low-cost, high-moisture artifacts that lack structural depth but provide a conductive surface.],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Used Materials],
	) <table-materials>
  
  == Test Results and Data Analysis
  
  The following data represents the outcome of the trial-level process. Each trial consists of a sequence of attempts (up to 10) to determine if the PAI can successfully authenticate against the registered template. A successful match is indicated by an "X," representing a security bypass or a successful "Acceptance" of the PAI.
  
  #figure(
  	table(
		  columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
		  inset: 5pt,
		  align: center,
		  [*ID*], [*Subj.*], [*Material*], [*Finger*], [*A1*], [*A2*], [*A3*], [*A4*], [*A5*], [*A6*], [*A7*], [*A8*], [*A9*], [*A10*],
		  [1], [1], [Play-Doh], [RH-THUMB], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [2], [1], [Gelatine], [RH-INDEX], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [3], [1], [Liquid Sil.], [RH-MIDDLE], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [4], [1], [Wet Paper], [LH-THUMB], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [5], [2], [Play-Doh], [LH-INDEX], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [6], [2], [Gelatine], [LH-MIDDLE], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [7], [2], [Liquid Sil.], [RH-THUMB], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [8], [2], [Wet Paper], [RH-INDEX], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [9], [3], [Play-Doh], [RH-MIDDLE], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [10], [3], [Gelatine], [LH-THUMB], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [11], [3], [Liquid Sil.], [LH-INDEX], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  [12], [3], [Wet Paper], [LH-MIDDLE], [X], [X], [X], [X], [X], [X], [X], [X], [X], [X],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Analysis Results],
	) <table-results>
  
  == Photographs and Videos of Settings
  
  To provide qualitative evidence of the experimental setup, this section includes visual documentation of the PAI fabrication process and the subsequent interaction with the capture device. These artifacts represent the "Settings" used during the trials, illustrating the physical fidelity of the synthetic ridge patterns and the diverse materials employed to challenge the system's Liveness Detection (LD) capabilities.
  
= Conclusions and Lessons Learned
