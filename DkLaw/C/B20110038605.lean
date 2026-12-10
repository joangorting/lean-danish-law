import DkLaw.Basic
import DkLaw.D.A20170001329

namespace DkLaw.C.B20110038605
open DkLaw

def extRefs_A20170001329_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20170001329", "16", 0⟩, ⟨"§ 15, stk. 4", "A20170001329", "6", 1⟩, ⟨"§ 21, stk. 1", "A20170001329", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20170001329", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20170001329", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20170001329", "21", 0⟩]
def expectedExtFaults_A20170001329_0 : List ParaFault := []
theorem ext_verified_A20170001329_0 : checkExtParaRefsTo DkLaw.D.A20170001329.law extRefs_A20170001329_0 = expectedExtFaults_A20170001329_0 := by decide +kernel

end DkLaw.C.B20110038605
