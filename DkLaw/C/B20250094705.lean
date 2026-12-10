import DkLaw.Basic
import DkLaw.D.A20260080829
import DkLaw.D.B20260033005

namespace DkLaw.C.B20250094705
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "41", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "32", 0⟩, ⟨"§ 5, stk. 1", "A20260080829", "54", 0⟩, ⟨"§ 5, stk. 1", "A20260080829", "49", 5⟩, ⟨"§ 6, stk. 4", "A20260080829", "41", 5⟩, ⟨"§ 8, stk. 3", "A20260080829", "54", 0⟩, ⟨"§ 14", "A20260080829", "87", 1⟩, ⟨"§ 15, stk. 1", "A20260080829", "41", 0⟩, ⟨"§ 16, stk. 4", "A20260080829", "47", 0⟩, ⟨"§ 16, stk. 5", "A20260080829", "47", 0⟩, ⟨"§ 16, stk. 6", "A20260080829", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "41", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "41", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "42", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "44", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "68", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "86", 9⟩, ⟨"Indledning (hjemmel)", "A20260080829", "87", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "95", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "100 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260080829", "100 b", 2⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20260033005_0 : List ExtParaRef := [⟨"§ 14", "B20260033005", "10", 0⟩]
def expectedExtFaults_B20260033005_0 : List ParaFault := []
theorem ext_verified_B20260033005_0 : checkExtParaRefsTo DkLaw.D.B20260033005.law extRefs_B20260033005_0 = expectedExtFaults_B20260033005_0 := by decide +kernel

end DkLaw.C.B20250094705
