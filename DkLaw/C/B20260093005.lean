import DkLaw.Basic
import DkLaw.D.A20210180729

namespace DkLaw.C.B20260093005
open DkLaw

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20210180729", "54 a", 2⟩, ⟨"§ 9, stk. 2", "A20210180729", "11", 2⟩, ⟨"§ 11, stk. 1", "A20210180729", "39", 1⟩, ⟨"§ 11, stk. 3", "A20210180729", "39", 1⟩, ⟨"§ 26", "A20210180729", "54 a", 1⟩, ⟨"§ 26", "A20210180729", "54 a", 2⟩, ⟨"§ 27", "A20210180729", "45", 0⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

end DkLaw.C.B20260093005
