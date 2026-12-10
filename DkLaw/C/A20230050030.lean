import DkLaw.Basic
import DkLaw.D.A20260079329

namespace DkLaw.C.A20230050030
open DkLaw

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "22", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "25 a", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "27", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "68", 0⟩, ⟨"§ 1, stk. 1", "A20260079329", "69 j", 0⟩, ⟨"§ 7, stk. 2", "A20260079329", "91", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 1, stk. 1", "A20260079329 § 27", "repealed_para"⟩, ⟨"§ 1, stk. 1", "A20260079329 § 68", "missing_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.A20230050030
