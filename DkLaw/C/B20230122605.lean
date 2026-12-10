import DkLaw.Basic
import DkLaw.D.A20260080829

namespace DkLaw.C.B20230122605
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260080829", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20260080829", "77", 9⟩, ⟨"Indledning (hjemmel)", "A20260080829", "77", 11⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20230122605
