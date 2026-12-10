import DkLaw.Basic
import DkLaw.D.A20160171530

namespace DkLaw.C.A20230069229
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 53", "A20160171530", "3", 1⟩, ⟨"§ 53", "A20160171530", "45", 0⟩, ⟨"§ 53", "A20160171530", "46 c", 0⟩, ⟨"§ 53", "A20160171530", "46 a", 0⟩, ⟨"§ 53", "A20160171530", "46 e", 0⟩, ⟨"§ 56, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 56, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 56, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := [⟨"§ 53", "A20160171530 § 46 c", "missing_para"⟩, ⟨"§ 53", "A20160171530 § 46 a", "missing_para"⟩, ⟨"§ 53", "A20160171530 § 46 e", "missing_para"⟩]
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

end DkLaw.C.A20230069229
