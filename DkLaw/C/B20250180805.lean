import DkLaw.Basic
import DkLaw.D.A20170038030
import DkLaw.D.A20240092729

namespace DkLaw.C.B20250180805
open DkLaw

def extRefs_A20170038030_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20170038030", "6", 0⟩, ⟨"§ 1, stk. 1", "A20170038030", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20170038030", "7 a", 0⟩]
def expectedExtFaults_A20170038030_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20170038030 § 7 a", "missing_para"⟩]
theorem ext_verified_A20170038030_0 : checkExtParaRefsTo DkLaw.D.A20170038030.law extRefs_A20170038030_0 = expectedExtFaults_A20170038030_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240092729", "71 b", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20250180805
