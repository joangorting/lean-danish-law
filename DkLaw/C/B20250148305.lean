import DkLaw.Basic
import DkLaw.D.A20260064429
import DkLaw.D.A20260066729

namespace DkLaw.C.B20250148305
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260064429", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260064429", "7", 1⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := []
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260066729", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "7", 1⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20250148305
