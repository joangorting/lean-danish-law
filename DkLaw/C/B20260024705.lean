import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20260024705
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20240100829", "4 a", 1⟩, ⟨"§ 17, stk. 2", "A20240100829", "4 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240100829", "70 g", 3⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240100829 § 70 g", "missing_para"⟩]
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20260024705
