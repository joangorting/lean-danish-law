import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20240032729
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "7", 0⟩, ⟨"§ 4, stk. 2", "A20210112229", "5", 0⟩, ⟨"§ 4, stk. 2", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 17 c, stk. 2", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20240032729
