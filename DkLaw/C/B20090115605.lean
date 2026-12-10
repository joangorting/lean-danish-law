import DkLaw.Basic
import DkLaw.D.B20240078705

namespace DkLaw.C.B20090115605
open DkLaw

def extRefs_B20240078705_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "B20240078705", "18", 0⟩, ⟨"§ 16, stk. 1", "B20240078705", "21", 0⟩, ⟨"§ 16, stk. 1", "B20240078705", "25", 0⟩, ⟨"§ 16, stk. 1", "B20240078705", "27", 0⟩]
def expectedExtFaults_B20240078705_0 : List ParaFault := []
theorem ext_verified_B20240078705_0 : checkExtParaRefsTo DkLaw.D.B20240078705.law extRefs_B20240078705_0 = expectedExtFaults_B20240078705_0 := by decide +kernel

end DkLaw.C.B20090115605
