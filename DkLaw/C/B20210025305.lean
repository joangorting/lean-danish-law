import DkLaw.Basic
import DkLaw.D.A20170023129
import DkLaw.D.A20250045729

namespace DkLaw.C.B20210025305
open DkLaw

def extRefs_A20170023129_0 : List ExtParaRef := [⟨"§ 8", "A20170023129", "5", 0⟩, ⟨"§ 10, stk. 3", "A20170023129", "4", 0⟩, ⟨"§ 14", "A20170023129", "9", 1⟩, ⟨"§ 15", "A20170023129", "4", 0⟩]
def expectedExtFaults_A20170023129_0 : List ParaFault := []
theorem ext_verified_A20170023129_0 : checkExtParaRefsTo DkLaw.D.A20170023129.law extRefs_A20170023129_0 = expectedExtFaults_A20170023129_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20250045729", "815", 2⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

end DkLaw.C.B20210025305
