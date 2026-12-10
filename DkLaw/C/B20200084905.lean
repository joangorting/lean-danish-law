import DkLaw.Basic
import DkLaw.D.B20230180705

namespace DkLaw.C.B20200084905
open DkLaw

def extRefs_B20230180705_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "B20230180705", "4", 1⟩, ⟨"§ 10", "B20230180705", "12", 2⟩]
def expectedExtFaults_B20230180705_0 : List ParaFault := []
theorem ext_verified_B20230180705_0 : checkExtParaRefsTo DkLaw.D.B20230180705.law extRefs_B20230180705_0 = expectedExtFaults_B20230180705_0 := by decide +kernel

end DkLaw.C.B20200084905
