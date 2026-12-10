import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A19860060829
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5", "A20250129429", "74", 0⟩, ⟨"§ 11, stk. 2", "A20250129429", "30", 0⟩, ⟨"§ 11, stk. 3", "A20250129429", "45", 0⟩, ⟨"§ 18, stk. 4", "A20250129429", "35", 0⟩, ⟨"§ 20, stk. 2", "A20250129429", "39", 0⟩, ⟨"§ 20, stk. 2", "A20250129429", "54", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := [⟨"§ 5", "A20250129429 § 74", "repealed_para"⟩, ⟨"§ 11, stk. 2", "A20250129429 § 30", "repealed_para"⟩, ⟨"§ 11, stk. 3", "A20250129429 § 45", "repealed_para"⟩, ⟨"§ 18, stk. 4", "A20250129429 § 35", "repealed_para"⟩]
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 17, stk. 3", "A20250129829", "499 a", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 17, stk. 3", "A20250129829 § 499 a", "missing_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19860060829
