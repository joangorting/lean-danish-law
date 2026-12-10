import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.A20250101729
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 29 t, stk. 2", "A20160171530", "3", 1⟩, ⟨"§ 29 t, stk. 3", "A20160171530", "3", 1⟩, ⟨"§ 29 v, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 29 v, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 29 v, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.A20250101729
