import DkLaw.Basic
import DkLaw.D.A20250150029
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A19900025130
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250150029", "15", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := [⟨"§ 3, stk. 2", "A20250150029 § 15", "repealed_para"⟩]
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260084929", "5", 5⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := [⟨"§ 3, stk. 3", "A20260084929 § 5, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260098429", "13", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A19900025130
