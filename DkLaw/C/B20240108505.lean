import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20260064229

namespace DkLaw.C.B20240108505
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260064229", "28", 0⟩, ⟨"§ 6, stk. 2", "A20260064229", "206", 0⟩, ⟨"§ 6, stk. 2", "A20260064229", "43", 1⟩, ⟨"§ 6, stk. 2", "A20260064229", "43", 3⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20240108505
