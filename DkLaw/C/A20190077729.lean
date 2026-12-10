import DkLaw.Basic
import DkLaw.D.A20230107829
import DkLaw.D.A20250129829

namespace DkLaw.C.A20190077729
open DkLaw

def extRefs_A20230107829_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20230107829", "18 a", 0⟩]
def expectedExtFaults_A20230107829_0 : List ParaFault := []
theorem ext_verified_A20230107829_0 : checkExtParaRefsTo DkLaw.D.A20230107829.law extRefs_A20230107829_0 = expectedExtFaults_A20230107829_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250129829", "325", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20190077729
