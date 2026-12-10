import DkLaw.Basic
import DkLaw.D.A20240116229
import DkLaw.D.A20250129829

namespace DkLaw.C.B20160013705
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240116229", "110", 1⟩, ⟨"§ 6", "A20240116229", "148", 0⟩, ⟨"§ 7, stk. 1", "A20240116229", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20240116229", "126", 4⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2", "A20250129829", "127", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20160013705
