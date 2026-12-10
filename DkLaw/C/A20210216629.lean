import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.A20210216629
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20160171530", "18 b", 2⟩, ⟨"§ 14, stk. 2", "A20160171530", "18 b", 3⟩, ⟨"§ 14, stk. 2", "A20160171530", "18 b", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := [⟨"§ 14, stk. 2", "A20160171530 § 18 b", "missing_para"⟩, ⟨"§ 14, stk. 2", "A20160171530 § 18 b", "missing_para"⟩, ⟨"§ 14, stk. 2", "A20160171530 § 18 b", "missing_para"⟩]
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.A20210216629
