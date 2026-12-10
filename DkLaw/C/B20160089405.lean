import DkLaw.Basic
import DkLaw.D.A20230069229
import DkLaw.D.A20250024529

namespace DkLaw.C.B20160089405
open DkLaw

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230069229", "2", 1⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20230069229 § 2", "missing_para"⟩]
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250024529", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20250024529", "18", 3⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.B20160089405
