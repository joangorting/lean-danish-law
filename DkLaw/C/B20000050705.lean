import DkLaw.Basic
import DkLaw.D.A20190013229
import DkLaw.D.A20250122229

namespace DkLaw.C.B20000050705
open DkLaw

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190013229", "4", 5⟩, ⟨"§ 6, stk. 2", "A20190013229", "4", 5⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := []
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250122229", "45", 2⟩, ⟨"§ 6, stk. 2", "A20250122229", "45", 2⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

end DkLaw.C.B20000050705
