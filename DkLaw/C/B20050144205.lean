import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20260098429

namespace DkLaw.C.B20050144205
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240046029", "2", 1⟩, ⟨"§ 2, stk. 1", "A20240046029", "2", 1⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "2", 1⟩, ⟨"§ 1, stk. 1", "A20260098429", "29", 1⟩, ⟨"§ 2, stk. 1", "A20260098429", "2", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260098429 § 29", "repealed_para"⟩]
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20050144205
