import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.A20170003429
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 19, stk. 7", "A20160171530", "3", 1⟩, ⟨"§ 19, stk. 8", "A20160171530", "21", 2⟩, ⟨"§ 19, stk. 8", "A20160171530", "21", 3⟩, ⟨"§ 19, stk. 8", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.A20170003429
