import DkLaw.Basic
import DkLaw.D.A20250003229
import DkLaw.D.B20240048405

namespace DkLaw.C.B20250133105
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "34", 2⟩, ⟨"Indledning (hjemmel)", "A20250003229", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "36", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "37", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "30", 3⟩, ⟨"Indledning (hjemmel)", "A20250003229", "30", 4⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250003229 § 30, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250003229 § 30, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

def extRefs_B20240048405_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "B20240048405", "1", 1⟩, ⟨"§ 5, stk. 3", "B20240048405", "1", 1⟩]
def expectedExtFaults_B20240048405_0 : List ParaFault := []
theorem ext_verified_B20240048405_0 : checkExtParaRefsTo DkLaw.D.B20240048405.law extRefs_B20240048405_0 = expectedExtFaults_B20240048405_0 := by decide +kernel

end DkLaw.C.B20250133105
