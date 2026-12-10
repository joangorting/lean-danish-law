import DkLaw.Basic
import DkLaw.D.A20250077430

namespace DkLaw.C.B20200126805
open DkLaw

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250077430", "1 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "1 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "1 c", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "12 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "12 b", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "12 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 3⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250077430 § 1 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250077430 § 1 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250077430 § 1 c", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250077430 § 12 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250077430 § 12 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20250077430 § 12 c", "missing_para"⟩]
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

end DkLaw.C.B20200126805
