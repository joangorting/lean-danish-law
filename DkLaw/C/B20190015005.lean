import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260080829

namespace DkLaw.C.B20190015005
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 13, stk. 5", "A20250129429", "152", 0⟩, ⟨"§ 13, stk. 5", "A20250129429", "152 c", 0⟩, ⟨"§ 13, stk. 5", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20260080829", "84", 0⟩, ⟨"§ 23", "A20260080829", "101", 0⟩, ⟨"§ 23", "A20260080829", "102", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "90 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "91", 3⟩, ⟨"Indledning (hjemmel)", "A20260080829", "91", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "91", 11⟩, ⟨"Indledning (hjemmel)", "A20260080829", "100 a", 3⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20190015005
