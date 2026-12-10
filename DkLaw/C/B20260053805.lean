import DkLaw.Basic
import DkLaw.D.A20260064229
import DkLaw.D.A20260079329

namespace DkLaw.C.B20260053805
open DkLaw

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20260064229", "87", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260079329", "13", 15⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20260053805
