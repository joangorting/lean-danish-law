import DkLaw.Basic
import DkLaw.D.A20190093529
import DkLaw.D.A20260067529

namespace DkLaw.C.A19800038429
open DkLaw

def extRefs_A20190093529_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20190093529", "3", 0⟩, ⟨"§ 7, stk. 1", "A20190093529", "4", 0⟩]
def expectedExtFaults_A20190093529_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20190093529 § 4", "repealed_para"⟩]
theorem ext_verified_A20190093529_0 : checkExtParaRefsTo DkLaw.D.A20190093529.law extRefs_A20190093529_0 = expectedExtFaults_A20190093529_0 := by decide +kernel

def extRefs_A20260067529_0 : List ExtParaRef := [⟨"§ 4", "A20260067529", "27", 4⟩]
def expectedExtFaults_A20260067529_0 : List ParaFault := []
theorem ext_verified_A20260067529_0 : checkExtParaRefsTo DkLaw.D.A20260067529.law extRefs_A20260067529_0 = expectedExtFaults_A20260067529_0 := by decide +kernel

end DkLaw.C.A19800038429
