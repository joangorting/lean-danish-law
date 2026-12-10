import DkLaw.Basic
import DkLaw.D.A20240011629
import DkLaw.D.A20260001329

namespace DkLaw.C.B20030062505
open DkLaw

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 8", "A20240011629", "9", 9⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260001329", "16 a", 2⟩, ⟨"§ 1, stk. 1", "A20260001329", "16 a", 3⟩, ⟨"§ 3", "A20260001329", "16 a", 6⟩, ⟨"§ 3", "A20260001329", "16", 10⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20030062505
