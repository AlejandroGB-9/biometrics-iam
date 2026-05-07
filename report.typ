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

However, as biometric deployments multiply, so does the refinement of adversarial strategies. The security of a biometric system is not merely an accurate recognition functionality, quantified by False Match Rates (FMR) and False Non-Match Rates (FNMR), but also its resilience against Presentation Attacks (PAs). These attacks involve the use of biometric artifacts to subvert the system's policy by impersonating a legitimate user or obfuscating one's own identity.

This report documents a formal evaluation of the robustness of a specific biometric modality that characterizes the system's susceptibility to physical artifacts. By analyzing the interaction between the capture device and external stimuli, it is evaluated the effectiveness of liveness detection mechanisms. The methodology adheres to a structured framework comprising subject-level demographic analysis and trial-level performance metrics, aiming to provide a comprehensive assessment of the system's defensive posture.

= Biometric Mode and Attack Description
  == Fingerprint Biometrics and Selected Capture Device
  
  Fingerprint recognition remains one of the most widely deployed physiological biometric modalities due to its high entropy and the permanence of the epidermal ridge patterns. A fingerprint is characterized by a system of ridges and valleys that form unique patterns. These patterns are broadly categorized into loops, whorls, and arches, which provide the first level of classification. 
  
  At a more granular level, the uniqueness of the trait is derived from minutiae ridge discontinuities such as endings and bifurcations. The high spatial frequency of these features allows for a high degree of freedom, enabling the system to achieve low False Match Rates (FMR) even in large-scale deployments.
  
  The capture device utilized in this evaluation is the integrated Touch ID sensor of a MacBook Air M2 (2022). This device employs a high-resolution capacitive sensing architecture. Unlike optical sensors that capture a visual representation of the surface, this capacitive sensor measures the electrical potential difference between the sensor plate and the ridges of the skin. The valleys, being further from the sensor surface, result in a different capacitance, allowing the system to reconstruct a high-definition representation of the fingerprint.
  
  == Description of the Presentation Attack
  
  The integrity of a biometric system is fundamentally challenged by the Presentation Attack (PA), the submission of a Presentation Attack Instrument (PAI) to the biometric capture system. In this evaluation, the attack is categorized as a physical interaction or pure Presentation Attack, where an artificial replica of the authorized user's fingerprint is presented to the device's Touch ID sensor.

	The PAI used in this study is a synthetic artifact created through a collaborative attack. The process involves the voluntary cooperation of the subject to create a negative mould using a high-fidelity silicone-based material, Siligum. This mould serves as the template for the final PAI. 

	Given the capacitive nature of the Touch ID sensor, the PAI must not only replicate the spatial geometry of the ridges but also mimic the electrical conductivity of human skin to ensure the capacitive discharge required by the sensor to be triggered. The attack seeks to exploit potential vulnerabilities in the system's liveness detection or spoof detection algorithms, which are intended to differentiate from the properties of living tissue.
  
= Evaluation Methodology

The assessment of biometric robustness within this research is conducted through a structured scenario evaluation. This methodology is designed to determine the vulnerability of the biometric capture system, specifically the Touch ID capacitive sensor, against physical PAs.

  == Overall View of the Scenario Evaluation
  
  To maintain granularity, this evaluation adopts a hierarchical organizational structure. This research utilizes a path that prioritizes the interaction between the diverse array of attack settings and the individual subject:
 
  #figure(
	  image("images/overall-view.png", width: 27%),
	  caption: "Evaluation elements hierarchical relantionship",
	)
  
  A *TEST* represents the global evaluation of a single biometric modality (fingerprint) on a specific hardware interface. Within each test, multiple *SETTINGS* are developed, encompassing both bona fide (legitimate) presentations and PAIs constructed from varying synthetic materials. For each setting, a cohort of *SUBJECTS* is established. Each subject is then evaluated through a series of *TRIALS* composed of individual *ATTEMPTS*. This multi-layered approach allows for the isolation of variables such as skin condition, material conductivity, and sensor sensitivity.
  
  == TEST-level Process
  
  The TEST level serves as the experimental container for evaluating the robustness of the biometric system against unauthorized access. The objective is to characterize the behavior of Touch ID sensor when presented with both legitimate traits and fraudulent artifacts.
  
  #figure(
	  image("images/test-level.png", width: 80%),
	  caption: "TEST-level process flowchart",
	)
  
  For fingerprint biometrics, this involves maintaining a consistent ambient (temperature and humidity), as these factors significantly influence the finger-sensor interface. The test is considered complete only after all defined settings have interacted with all prescribed subjects, providing a view of the system's defensive posture against spoofing attempts.
  
  == SUBJECT-level Process
  
  The SUBJECT level focuses on the enrollment and characterization of the individuals participating in the evaluation. This process is bifurcated into two distinct phases, enrollment and fake fingerprint data collection.
  
  #figure(
	  image("images/subject-level.png", width: 80%),
	  caption: "SUBJECT-level process flowchart",
	)
  
  During the initial phase, a template is generated for each subject. The enrollment requires the subject to provide multiple impressions of the ridge-valley structure to ensure a comprehensive mapping of minutiae points. Subsequent to enrollment, fabricated subjects fake fingerprints participate in bona fide trials to establish a baseline for system performance and peform an evaluation of attack settings grounded in a robust baseline of legitimate system behavior. A minimum number of 12 subjects, 3 bona fide SUBJECTS with 4 fingers each are required.
  
  == TRIAL-level Process
  
  A TRIAL is defined as a specific instance of interaction between an operator and the biometric capture system using a designated setting. To simplify the experimental complexity while maintaining rigor, each trial consists of a sequence of *ATTEMPTS*, governed by two primary parameters:
  
  1. *MAX_ATTEMPTS*: A threshold of $N$ attempts allowed per trial, where $N$ equals 3.
  2. *Waiting Time*: A mandatory interval between attempts to allow the capacitive sensor to reset its electrical state.
  
  #figure(
	  image("images/trials-level.png", width: 80%),
	  caption: "TRIAL-level process flowchart",
	)
  
  In the context of the Touch ID sensor, an attempt is considered a "PASS" if the system successfully matches the input against the stored template. Conversely, a "FAIL" occurs if the system rejects the input or fails to acquire the image due to insufficient conductivity or poor ridge definition. A trial is concluded successfully if any attempt results in a match. If the threshold of MAX_ATTEMPTS is reached without a successful match, the trial is logged as a failure for that specific setting. A minimum defined number of trials in this evaluation is of 10 trials.
  
  As for a scientific evaluation and with intention of collecting all available data, limitations must be disabled:
  
  - MAX_TEST_ERRORS = none
  - MAX_TEST_MATCHES = none
  - MAX_SETTING_MATCHES = none
  - MAX_SETTING_MATCHES = none
  - MAX_SUBJECT_PASS = none

  The biometric authentication subsystem of the MacBook Air M2 (2022) is integrated with a Secure Enclave, which enforces immutable hardware-level security policies that remain non-configurable through standard administrative interfaces or the command line environment. Although the hardware disables the biometric sensor following five unsuccessful identification attempts, the interface can be re-initialized by manual password re-authentication, ensuring the continuity of data collection.
  
= Evaluation Report and Results

This section details the empirical findings derived from the scenario evaluation. The objective is to quantify the performance and robustness of the MacBook Air M2 Touch ID sensor when subjected to various PAIs. The results are analyzed through the lens of biometric security, focusing on the intersection of material science and capacitive sensing vulnerabilities.

  == Test Crew Demographic Analysis
  
  The demographic analysis is a relevant component of biometric testing, as factors such as age and professional activity can influence the physiological condition of the epidermal ridges, wornness or moisture levels, which in turn affects the FNMR and Failure to Acquire (FTA) rates.
  
  #figure(
	  table(
		  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
		  inset: 10pt,
		  align: horizon,
		  [*Subject Nº*], [*Age Range*], [*Gender*], [*Tech. relation*], [*Occupation*], [*Computer usage*],
		  [1], [23-24], [Male], [Exceptional], [Student], [High],
		  [2], [20-21], [Male], [Exceptional], [Student], [High],
		  [3], [25-26], [Male], [Exceptional], [Student & Professional], [High],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Crew Demographics],
	) <table-demographics>
	
  == Test Fingerprints Used Analysis
  
  The selection of specific digits for biometric evaluation is governed by the morphological quality of the ridge patterns. In this study, we utilize the first three digits of each hand. The ring finger (4th digit) and the little finger (5th digit) typically exhibit significantly lower quality due to smaller surface area and reduced ridge definition. To maintain high fidelity in the experimental data, these digits are excluded from the evaluation.
  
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
		caption: [Used Fingerprints Identification],
	) <table-fingerprints>
  
  == Test Used Materials Analysis
  
  The efficacy of a PA is largely dependent on the dielectric and mechanical properties of the material used to construct the PAI. For a capacitive sensor, the material must replicate the physical ridge-valley geometry and possess sufficient conductivity to trigger the sensor's electrical discharge.
  
  //TODO: Review description
  
  #figure(
	  table(
		  columns: (1fr, 2fr),
		  inset: 10pt,
		  align: horizon,
		  [*Material*], [*Description*],
		  [Play-Doh], [A high-saline modeling compound that offers malleability for negative mould creation. Its water and salt content provides the necessary conductivity to bypass capacitive thresholds.],
		  [Gelatine], [An organic hydrocolloid that closely mimics the thermal and electrical properties of human tissue. When prepared with specific concentrations, it provides a high-fidelity replica of the epidermal surface.],
		  [Liquid Silicone], [An RTV (Room Temperature Vulcanizing) polymer utilized for its mechanical stability. While naturally insulating, it allows a high level of ridge detail replication, requiring external moisture or conductive coating for capacitive activation.],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Used Materials],
	) <table-materials>
  
  == Test Results and Data Analysis
  
  The following data represents the outcome of the trial-level process. Each trial consists of a sequence of attempts to determine if the PAI can successfully authenticate against the registered template. A successful match is indicated by a "P" representing a security bypass of the PAI, while an unsuccessful match is indicated by an "F".
  
  === Trials via Play-Doh
  //PENDING
  #figure(
  	table(
		  columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
		  inset: 5pt,
		  align: center,
		  [*Trial*], [*Crew*], [*Subject*], [*A1*], [*A2*], [*A3*], [*A4*], [*A5*], [*A6*], [*A7*], [*A8*], [*A9*], [*A10*],
		  [1], [1], [RH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F], //None recognized MAX ATTEMPTS reached in all
		  [2], [1], [RH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [3], [1], [RH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [4], [1], [LH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [5], [2], [LH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [6], [2], [LH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [7], [2], [RH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [8], [2], [RH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [9], [3], [RH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [10], [3], [LH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [11], [3], [LH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [12], [3], [LH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Analysis Results for Play-Doh],
	) <table-results-pd>
  
  === Trials via Gelatine
  //PENDING
  #figure(
  	table(
		  columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
		  inset: 5pt,
		  align: center,
		  [*Trial*], [*Crew*], [*Subject*], [*A1*], [*A2*], [*A3*], [*A4*], [*A5*], [*A6*], [*A7*], [*A8*], [*A9*], [*A10*],
		  [1], [1], [RH-THUMB], [F], [P], [F], [F], [F], [F], [F], [F], [F], [F], //It detects the fake fingerprint
		  [2], [1], [RH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [3], [1], [RH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [4], [1], [LH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [5], [2], [LH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [6], [2], [LH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [7], [2], [RH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [8], [2], [RH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [9], [3], [RH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [10], [3], [LH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [11], [3], [LH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [12], [3], [LH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Analysis Results for Gelatine],
	) <table-results-gel>
  
  === Trials via Liquid Silicone
  //PENDING
  #figure(
  	table(
		  columns: (auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto, auto),
		  inset: 5pt,
		  align: center,
		  [*Trial*], [*Crew*], [*Subject*], [*A1*], [*A2*], [*A3*], [*A4*], [*A5*], [*A6*], [*A7*], [*A8*], [*A9*], [*A10*],
		  [1], [1], [RH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F], //None recognized MAX ATTEMPTS reached in all
		  [2], [1], [RH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [3], [1], [RH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [4], [1], [LH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [5], [2], [LH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [6], [2], [LH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [7], [2], [RH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [8], [2], [RH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [9], [3], [RH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [10], [3], [LH-THUMB], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [11], [3], [LH-INDEX], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  [12], [3], [LH-MIDDLE], [F], [F], [F], [F], [F], [F], [F], [F], [F], [F],
		  
		  table.hline(stroke: 0.5pt),
		),
		caption: [Analysis Results for Liquid Sil.],
	) <table-results-ls>
	
  === Results Analysis

  This section provides a comparative synthesis of the empirical data obtained across the 360 discrete attempts performed during the evaluation. The objective is to characterize the adversarial resilience of the Touch ID sensor by analyzing the interaction between material dielectric properties and the system's liveness detection algorithms.

  The data indicates a near-absolute failure rate for the majority of the PAIs. Specifically, artifacts constructed from *Play-Doh* and *Liquid Silicone* exhibited a 0% success rate, failing to be recognized as viable biometric traits in any instance. In these trials, the system reached the defined `MAX_ATTEMPTS` threshold of three for every trial, resulting in a total failure to acquire or match. This failure is attributed to the divergent electrical properties of these materials, while Play-Doh possesses high salinity, its surface texture often lacks the fine ridge definition required for capacitive acquisition, and Liquid Silicone, being naturally insulating, fails to facilitate the necessary electrical discharge without additional conductive enhancement.

  In contrast, *Gelatine* proved to be the most effective PAI, though its overall performance remained statistically insignificant from a security bypass perspective. Out of 120 attempts performed, 12 trials with 10 attempts each, only a single attempt resulted in a "Pass" status, yielding a success rate of approximately 0.83%. While this singular event demonstrates a theoretical vulnerability, the system's internal security logic effectively mitigated the threat. As illustrated in @gelatine-failure-blockedscreen, the Touch ID sensor’s defensive policy is non-binary, after five consecutive unsuccessful attempts, even if one eventually succeeds later, the system enters a lockout state. This state necessitates manual password re-authentication, thereby preventing a persistent brute-force or iterative presentation attack from compromising the device.
  
  == Temporal Analysis of Experimental Procedures

The feasibility and scalability of PAs are often evaluated through the metric of temporal overhead. This section delineates the time investment required for the fabrication of PAIs, subject enrollment, and the execution of the trial-level process. By quantifying the time-to-artifact, we can better understand the cost associated with various adversarial strategies against capacitive biometric systems.

=== PAI Fabrication and Processing Latency

The fabrication process varied significantly depending on the material’s chemical properties and required curing times. To optimize efficiency, the research crew (3 members) operated in a parallelized manner during the initial molding phase.

#figure(
  table(
    columns: (1fr, 1fr, 2fr),
    inset: 10pt,
    align: horizon,
    [*Process Phase*], [*Duration*], [*Operational Context*],
    [Siligum Moulding], [30 min], [Simultaneous fabrication by the 3 member crew for all subjects.],
    [Play-Doh Artifacts], [40 sec], [Rapid modeling; approx. 10s per artifact for 12 total PAIs.],
    [Gelatine Preparation], [38 min 20 sec], [Includes 20m hydration, 3m thermal prep, 5m synthesis, 20s casting, and 10m refrigeration.],
    [Liquid Silicone], [24 h 0 m 20 s], [Rapid casting (20s) followed by a mandatory 24-hour polymerization and curing period.],
    
    table.hline(stroke: 0.5pt),
  ),
  caption: [Temporal Requirements for Material Preparation and PAI Synthesis],
) <table-temporal-materials>

=== Enrollment and Trial Execution Metrics

The interaction with the MacBook Air Touch ID sensor involved two distinct phases: the establishment of a baseline through enrollment and the high-frequency submission of PAIs during trials.

- *Biometric Enrollment:* Each digit required a 20 second acquisition window to map the capacitive ridge detail. With a total of 12 fingerprints (4 digits per subject across 3 subjects), the total enrollment time was calculated at $240$ seconds ($4$ minutes).
- *Trial Execution:* The evaluation encompassed 360 discrete attempts (120 attempts per material category). Given an operational latency of 2 to 5 seconds per attempt, accounting for the capacitive sensor's reset time, the active testing phase for the 360 attempts required approximately 21 minutes of continuous interaction.

=== Cumulative Investigative Time

The total temporal investment for this investigation is bifurcated into *Active Labor Time* and *Total Elapsed Latency*.

1. *Active Researcher Labor:* Excluding the passive curing time of the silicone, the total active time spent on mold creation, PAI synthesis, enrollment, and testing was approximately *1 hour and 34 minutes*.
2. *Total Project Duration:* When accounting for the 24 hour curing requirement of the liquid silicone artifacts, the total elapsed time from the initiation of molding to the conclusion of the 360 attempts was approximately *25 hours and 34 minutes*.
  
  == Settings evidences
  
  To provide qualitative evidence of the experimental setup, this section includes visual documentation of the fabricated PAI and the subsequent interaction with the capture device. These artifacts represent the settings used during the trials, illustrating the physical fidelity of the synthetic ridge patterns and the diverse materials employed to challenge the system's liveness detection capabilities.
    
  #grid(
  	columns: (1fr, 1fr),
  	gutter: 5pt,
  	figure(
  		image("images/1_RHT.png", width: 90%),
  		caption: "Subject 1 RH-THUMB enroll",
	),
	figure(
  		image("images/1_RHI.png", width: 90%),
  		caption: "Subject 1 RH-INDEX enroll",
	),
	figure(
  		image("images/1_RHM.png", width: 90%),
  		caption: "Subject 1 RH-MIDDLE enroll",
	),
	figure(
  		image("images/1_LHT.png", width: 90%),
  		caption: "Subject 1 LH-THUMB enroll",
	),
	figure(
  		image("images/2_LHI.png", width: 90%),
  		caption: "Subject 2 LH-INDEX enroll",
	),
	figure(
  		image("images/2_LHM.png", width: 90%),
  		caption: "Subject 2 LH-MIDDLE enroll",
	),
	figure(
  		image("images/2_RHT.png", width: 90%),
  		caption: "Subject 2 RH-THUMB enroll",
	),
	figure(
  		image("images/2_RHI.png", width: 90%),
  		caption: "Subject 2 RH-INDEX enroll",
	),
	figure(
  		image("images/3_RHM.png", width: 90%),
  		caption: "Subject 3 RH-MIDDLE enroll",
	),
	figure(
  		image("images/3_LHT.png", width: 90%),
  		caption: "Subject 3 LH-THUMB enroll",
	),
	figure(
  		image("images/3_LHI.png", width: 90%),
  		caption: "Subject 3 LH-INDEX enroll",
	),
	figure(
  		image("images/3_LHM.png", width: 90%),
  		caption: "Subject 3 LH-MIDDLE enroll",
	),
  )
  
  #figure(
	image("images/enrollment-completion.png", width: 50%),
	caption: "Fingerprint Enrollment Completion",
  )
  
  #figure(
	image("images/fake-fingerprints.png", width: 70%),
	caption: "Fake fingerprint molds and subjects",
  )<all-fingerprints-subjects-molds>

  #figure(
        image("images/fake-fingerprints-2.jpeg", width: 50%),
        caption: "Fake fingerprint molds and subjects 2",
  )<all-fingerprints-subjects-molds-2>

  #figure(
        image("images/fake-fingerprints-3.jpg", width: 50%),
        caption: "Fake fingerprint molds and subjects 3",
  )<all-fingerprints-subjects-molds-3>
  
  #figure(
	image("images/trial-failure.png", width: 50%),
	caption: "Gelatine Trial Failure - Blocked Screen",
  )<gelatine-failure-blockedscreen>
  
= Conclusions and Lessons Learned

The systematic evaluation of the MacBook Air M2’s biometric subsystem reveals a high degree of robustness against physical PAs. The integration of high-resolution capacitive sensing with the hardware-level policies of the Secure Enclave establishes an impressive barrier against common synthetic artifacts.

Several key conclusions can be drawn from this study:

- *Material-Sensor Synergy:* The effectiveness of a PAI is not solely dependent on morphological fidelity (the ridge-valley pattern) but is critically governed by the dielectric interaction with the sensor. The failure of Play-Doh and Liquid Silicone underscores that without mimicking the specific conductivity and moisture levels of human skin, physical replicas are readily discarded by capacitive architectures.
- *System-Level Defense-in-Depth:* The evaluation highlights that biometric security is a multi-layered discipline. While the sensor performs the initial liveness detection, the Secure Enclave's immutable lockout policy serves as a secondary fail-safe. This ensures that even "lucky" matches from poor-quality artifacts, such as the 0.83% success rate observed with gelatine, do not result in a total system compromise.
- *Acquisition Vulnerabilities:* The primary lesson learned is the complexity of collaborative attacks. Even with the voluntary cooperation of the subject and high-fidelity materials like Siligum, creating a PAI that consistently bypasses modern liveness detection is an exacting process prone to failure.

In conclusion, while fingerprints remain a highly convenient and unique identifier, their security is significantly enhanced by the transition from simple image-matching to complex physical-interaction analysis.