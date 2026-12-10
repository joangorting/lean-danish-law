import DkLaw.Basic
import DkLaw.D.A20220095829

namespace DkLaw.C.B20260103705
open DkLaw

def extRefs_A20220095829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220095829", "30", 0⟩]
def expectedExtFaults_A20220095829_0 : List ParaFault := []
theorem ext_verified_A20220095829_0 : checkExtParaRefsTo DkLaw.D.A20220095829.law extRefs_A20220095829_0 = expectedExtFaults_A20220095829_0 := by decide +kernel

end DkLaw.C.B20260103705
