import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20250106529

namespace DkLaw.C.A20220001029
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 10 a, stk. 3", "A20160171530", "3", 1⟩, ⟨"§ 10 a, stk. 4", "A20160171530", "21", 2⟩, ⟨"§ 10 a, stk. 4", "A20160171530", "21", 3⟩, ⟨"§ 10 a, stk. 4", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20250106529_0 : List ExtParaRef := [⟨"§ 5", "A20250106529", "59 a", 0⟩]
def expectedExtFaults_A20250106529_0 : List ParaFault := []
theorem ext_verified_A20250106529_0 : checkExtParaRefsTo DkLaw.D.A20250106529.law extRefs_A20250106529_0 = expectedExtFaults_A20250106529_0 := by decide +kernel

end DkLaw.C.A20220001029
