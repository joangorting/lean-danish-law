import DkLaw.Basic
import DkLaw.D.A20240126829

namespace DkLaw.C.B20200082605
open DkLaw

def extRefs_A20240126829_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20240126829", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20240126829", "39", 2⟩, ⟨"Indledning (hjemmel)", "A20240126829", "39", 5⟩, ⟨"Indledning (hjemmel)", "A20240126829", "40", 2⟩, ⟨"Indledning (hjemmel)", "A20240126829", "40", 5⟩]
def expectedExtFaults_A20240126829_0 : List ParaFault := []
theorem ext_verified_A20240126829_0 : checkExtParaRefsTo DkLaw.D.A20240126829.law extRefs_A20240126829_0 = expectedExtFaults_A20240126829_0 := by decide +kernel

end DkLaw.C.B20200082605
