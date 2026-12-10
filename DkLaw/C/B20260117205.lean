import DkLaw.Basic
import DkLaw.D.A20250077430

namespace DkLaw.C.B20260117205
open DkLaw

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"§ 3", "A20250077430", "2", 0⟩, ⟨"§ 29", "A20250077430", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20250077430", "14", 4⟩, ⟨"Indledning (hjemmel)", "A20250077430", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20250077430", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20250077430", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20250077430", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20250077430", "36", 4⟩, ⟨"Indledning (hjemmel)", "A20250077430", "36", 6⟩, ⟨"Indledning (hjemmel)", "A20250077430", "38", 5⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := []
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

end DkLaw.C.B20260117205
