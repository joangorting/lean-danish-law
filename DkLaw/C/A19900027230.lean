import DkLaw.Basic
import DkLaw.D.A20160019329
import DkLaw.D.A20250129829

namespace DkLaw.C.A19900027230
open DkLaw

def extRefs_A20160019329_0 : List ExtParaRef := [⟨"§ 30, stk. 3", "A20160019329", "38", 1⟩]
def expectedExtFaults_A20160019329_0 : List ParaFault := [⟨"§ 30, stk. 3", "A20160019329 § 38", "repealed_para"⟩]
theorem ext_verified_A20160019329_0 : checkExtParaRefsTo DkLaw.D.A20160019329.law extRefs_A20160019329_0 = expectedExtFaults_A20160019329_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 15, stk. 3", "A20250129829", "171", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19900027230
