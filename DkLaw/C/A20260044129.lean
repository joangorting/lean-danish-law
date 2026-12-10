import DkLaw.Basic
import DkLaw.D.A20260011829
import DkLaw.D.A20260044829
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260044129
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260011829", "124 d", 2⟩, ⟨"§ 5, stk. 1", "A20260011829", "124 d", 3⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20260011829 § 124 d", "repealed_para"⟩, ⟨"§ 5, stk. 1", "A20260011829 § 124 d", "repealed_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260044829_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260044829", "10", 1⟩]
def expectedExtFaults_A20260044829_0 : List ParaFault := []
theorem ext_verified_A20260044829_0 : checkExtParaRefsTo DkLaw.D.A20260044829.law extRefs_A20260044829_0 = expectedExtFaults_A20260044829_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260087029", "22", 7⟩, ⟨"§ 3, stk. 2", "A20260087029", "33", 8⟩, ⟨"§ 3, stk. 2", "A20260087029", "9 a", 0⟩, ⟨"§ 3 b", "A20260087029", "26", 0⟩, ⟨"§ 4 a", "A20260087029", "24 b", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260044129
