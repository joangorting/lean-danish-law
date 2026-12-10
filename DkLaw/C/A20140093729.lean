import DkLaw.Basic
import DkLaw.D.A20170023129
import DkLaw.D.A20170128729

namespace DkLaw.C.A20140093729
open DkLaw

def extRefs_A20170023129_0 : List ExtParaRef := [⟨"§ 2, stk. 6", "A20170023129", "2", 0⟩, ⟨"§ 2 a, stk. 1", "A20170023129", "16", 0⟩, ⟨"§ 2 a, stk. 2", "A20170023129", "22", 0⟩]
def expectedExtFaults_A20170023129_0 : List ParaFault := []
theorem ext_verified_A20170023129_0 : checkExtParaRefsTo DkLaw.D.A20170023129.law extRefs_A20170023129_0 = expectedExtFaults_A20170023129_0 := by decide +kernel

def extRefs_A20170128729_0 : List ExtParaRef := [⟨"§ 2 a, stk. 2", "A20170128729", "19", 0⟩]
def expectedExtFaults_A20170128729_0 : List ParaFault := []
theorem ext_verified_A20170128729_0 : checkExtParaRefsTo DkLaw.D.A20170128729.law extRefs_A20170128729_0 = expectedExtFaults_A20170128729_0 := by decide +kernel

end DkLaw.C.A20140093729
