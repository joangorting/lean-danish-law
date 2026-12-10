import DkLaw.Basic
import DkLaw.D.A20220022129

namespace DkLaw.C.B20200031305
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"§ 1", "A20220022129", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20220022129", "21", 1⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20200031305
