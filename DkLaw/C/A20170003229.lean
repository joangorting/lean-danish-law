import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.A20170003229
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 8 b, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 8 b, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 8 b, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 8 b, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.A20170003229
