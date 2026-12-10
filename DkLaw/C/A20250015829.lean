import DkLaw.Basic
import DkLaw.D.A20120010129

namespace DkLaw.C.A20250015829
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20120010129", "17", 2⟩, ⟨"§ 9, stk. 2", "A20120010129", "17", 3⟩, ⟨"§ 9, stk. 2", "A20120010129", "18", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

end DkLaw.C.A20250015829
