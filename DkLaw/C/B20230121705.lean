import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260080829

namespace DkLaw.C.B20230121705
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240028029", "31", 1⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 12", "A20260080829", "91", 1⟩, ⟨"§ 12", "A20260080829", "84", 0⟩, ⟨"§ 15", "A20260080829", "101", 0⟩, ⟨"§ 15", "A20260080829", "102", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "88", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "91", 11⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20230121705
