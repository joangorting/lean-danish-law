import DkLaw.Basic
import DkLaw.D.A20260079329

namespace DkLaw.C.B20190146805
open DkLaw

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "69 t", 0⟩, ⟨"§ 1, stk. 2", "A20260079329", "69 t", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "69 u", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20190146805
