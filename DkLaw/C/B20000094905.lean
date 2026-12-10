import DkLaw.Basic
import DkLaw.D.A20240115029
import DkLaw.D.A20260001329

namespace DkLaw.C.B20000094905
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240115029", "11 a", 4⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20000094905
