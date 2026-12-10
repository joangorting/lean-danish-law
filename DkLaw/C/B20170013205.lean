import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.B20170013205
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20160171530", "18", 1⟩, ⟨"§ 3, stk. 2", "A20160171530", "24", 7⟩, ⟨"Indledning (hjemmel)", "A20160171530", "18", 3⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.B20170013205
