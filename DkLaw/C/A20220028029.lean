import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20220028029
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240001229", "15", 0⟩, ⟨"§ 2", "A20240001229", "21", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250129829", "834", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20220028029
