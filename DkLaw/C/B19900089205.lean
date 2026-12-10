import DkLaw.Basic
import DkLaw.D.A20230109329
import DkLaw.D.A20260001329

namespace DkLaw.C.B19900089205
open DkLaw

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 1", "A20230109329", "22 a", 0⟩, ⟨"§ 2, stk. 1", "A20230109329", "22 a", 4⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := [⟨"§ 1", "A20230109329 § 22 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20230109329 § 22 a", "missing_para"⟩]
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B19900089205
