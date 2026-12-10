import DkLaw.Basic
import DkLaw.D.A20210006329
import DkLaw.D.A20260001329

namespace DkLaw.C.B20250099805
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20210006329", "15", 0⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260001329", "42", 1⟩, ⟨"§ 7, stk. 1", "A20260001329", "42", 2⟩, ⟨"Indledning (hjemmel)", "A20260001329", "37", 2⟩, ⟨"Indledning (hjemmel)", "A20260001329", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20260001329", "40", 4⟩, ⟨"Indledning (hjemmel)", "A20260001329", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20260001329", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260001329", "57", 1⟩, ⟨"Indledning (hjemmel)", "A20260001329", "57", 2⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20250099805
