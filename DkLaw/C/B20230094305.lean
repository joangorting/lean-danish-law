import DkLaw.Basic
import DkLaw.D.A20220140030
import DkLaw.D.A20260046529

namespace DkLaw.C.B20230094305
open DkLaw

def extRefs_A20220140030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220140030", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20220140030", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20220140030", "3", 6⟩, ⟨"Indledning (hjemmel)", "A20220140030", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20220140030", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20220140030", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20220140030", "16", 5⟩, ⟨"Indledning (hjemmel)", "A20220140030", "17", 0⟩]
def expectedExtFaults_A20220140030_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20220140030 § 3, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20220140030_0 : checkExtParaRefsTo DkLaw.D.A20220140030.law extRefs_A20220140030_0 = expectedExtFaults_A20220140030_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2", "A20260046529", "20", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20230094305
