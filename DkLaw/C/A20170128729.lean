import DkLaw.Basic
import DkLaw.D.A20170023129
import DkLaw.D.A20250129829

namespace DkLaw.C.A20170128729
open DkLaw

def extRefs_A20170023129_0 : List ExtParaRef := [⟨"§ 13", "A20170023129", "16", 0⟩]
def expectedExtFaults_A20170023129_0 : List ParaFault := []
theorem ext_verified_A20170023129_0 : checkExtParaRefsTo DkLaw.D.A20170023129.law extRefs_A20170023129_0 = expectedExtFaults_A20170023129_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3 a, stk. 2", "A20250129829", "170", 0⟩, ⟨"§ 3 b", "A20250129829", "784", 2⟩, ⟨"§ 3 c, stk. 2", "A20250129829", "746", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20170128729
