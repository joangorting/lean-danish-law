import DkLaw.Basic
import DkLaw.D.B20210119705

namespace DkLaw.C.B20210119605
open DkLaw

def extRefs_B20210119705_0 : List ExtParaRef := [⟨"§ 2", "B20210119705", "6", 1⟩, ⟨"§ 3, stk. 1", "B20210119705", "4", 0⟩, ⟨"§ 4, stk. 1", "B20210119705", "6", 1⟩, ⟨"§ 4, stk. 3", "B20210119705", "6", 1⟩]
def expectedExtFaults_B20210119705_0 : List ParaFault := []
theorem ext_verified_B20210119705_0 : checkExtParaRefsTo DkLaw.D.B20210119705.law extRefs_B20210119705_0 = expectedExtFaults_B20210119705_0 := by decide +kernel

end DkLaw.C.B20210119605
