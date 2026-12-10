import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.A20170001929
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 11 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 11 a, stk. 1", "A20160171530", "3", 5⟩, ⟨"§ 11 a, stk. 1", "A20160171530", "3", 6⟩, ⟨"§ 11 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 11 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 11 a, stk. 2", "A20160171530", "21", 4⟩, ⟨"§ 13 a, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 13 a, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 13 a, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 13 a, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := [⟨"§ 11 a, stk. 1", "A20160171530 § 3, stk. 5", "stk_out_of_range"⟩, ⟨"§ 11 a, stk. 1", "A20160171530 § 3, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.A20170001929
