import DkLaw.Basic
import DkLaw.D.A20120010129

namespace DkLaw.C.B20060175305
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20120010129", "3", 0⟩, ⟨"§ 8, stk. 1", "A20120010129", "9", 0⟩, ⟨"§ 8, stk. 1", "A20120010129", "15", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

end DkLaw.C.B20060175305
