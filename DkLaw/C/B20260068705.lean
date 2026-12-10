import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260068705
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240114929", "13 d", 0⟩, ⟨"§ 4, stk. 2", "A20240114929", "48", 0⟩, ⟨"§ 4, stk. 2", "A20240114929", "52 b", 1⟩, ⟨"§ 5, stk. 1", "A20240114929", "48", 0⟩, ⟨"§ 5, stk. 1", "A20240114929", "52 b", 1⟩, ⟨"§ 7, stk. 1", "A20240114929", "13 d", 0⟩, ⟨"§ 7, stk. 6", "A20240114929", "11 a", 1⟩, ⟨"§ 16, stk. 1", "A20240114929", "13 d", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260084229", "24", 0⟩, ⟨"§ 2, stk. 2", "A20260084229", "26 a", 0⟩, ⟨"§ 7, stk. 1", "A20260084229", "24", 0⟩, ⟨"§ 7, stk. 1", "A20260084229", "26 a", 0⟩, ⟨"§ 15, stk. 3", "A20260084229", "24", 0⟩, ⟨"§ 15, stk. 3", "A20260084229", "26 a", 0⟩, ⟨"§ 16, stk. 1", "A20260084229", "24", 0⟩, ⟨"§ 16, stk. 1", "A20260084229", "26 a", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260068705
