import DkLaw.Basic
import DkLaw.D.A20170001329
import DkLaw.D.A20240006229

namespace DkLaw.C.B20230067105
open DkLaw

def extRefs_A20170001329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170001329", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20170001329", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20170001329", "15", 0⟩]
def expectedExtFaults_A20170001329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20170001329 § 15, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20170001329_0 : checkExtParaRefsTo DkLaw.D.A20170001329.law extRefs_A20170001329_0 = expectedExtFaults_A20170001329_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20230067105
