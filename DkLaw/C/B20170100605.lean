import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.B20170100605
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20160171530", "7", 2⟩, ⟨"§ 1, stk. 2", "A20160171530", "13", 0⟩, ⟨"§ 1, stk. 2", "A20160171530", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20160171530", "1", 0⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.B20170100605
