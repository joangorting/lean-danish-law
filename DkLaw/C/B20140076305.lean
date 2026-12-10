import DkLaw.Basic
import DkLaw.D.A20170023129
import DkLaw.D.A20250129829

namespace DkLaw.C.B20140076305
open DkLaw

def extRefs_A20170023129_0 : List ExtParaRef := [⟨"§ 6", "A20170023129", "5", 0⟩, ⟨"§ 8, stk. 3", "A20170023129", "4", 0⟩, ⟨"§ 12", "A20170023129", "9", 1⟩, ⟨"§ 13", "A20170023129", "4", 0⟩]
def expectedExtFaults_A20170023129_0 : List ParaFault := []
theorem ext_verified_A20170023129_0 : checkExtParaRefsTo DkLaw.D.A20170023129.law extRefs_A20170023129_0 = expectedExtFaults_A20170023129_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20250129829", "783", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20140076305
