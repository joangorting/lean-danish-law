import DkLaw.Basic
import DkLaw.D.A20260080829
import DkLaw.D.B20260003905

namespace DkLaw.C.B20160098705
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20260080829", "63", 5⟩, ⟨"§ 2, stk. 5", "A20260080829", "78", 6⟩, ⟨"§ 3, stk. 1", "A20260080829", "65 a", 4⟩, ⟨"§ 3, stk. 1", "A20260080829", "65 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "85 e", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "87", 7⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20260003905_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20260003905", "2", 3⟩, ⟨"§ 4, stk. 2", "B20260003905", "6", 0⟩, ⟨"§ 4, stk. 2", "B20260003905", "7", 0⟩]
def expectedExtFaults_B20260003905_0 : List ParaFault := []
theorem ext_verified_B20260003905_0 : checkExtParaRefsTo DkLaw.D.B20260003905.law extRefs_B20260003905_0 = expectedExtFaults_B20260003905_0 := by decide +kernel

end DkLaw.C.B20160098705
