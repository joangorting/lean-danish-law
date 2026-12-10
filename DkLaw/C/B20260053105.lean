import DkLaw.Basic
import DkLaw.D.A20250150029
import DkLaw.D.A20260080729
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260053105
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 5, stk. 6", "A20250150029", "12", 3⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260080729", "2", 2⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1", "A20260080829", "74 a", 1⟩, ⟨"§ 3, stk. 1", "A20260080829", "74 a", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "75", 1⟩, ⟨"§ 3, stk. 3", "A20260080829", "74", 0⟩, ⟨"§ 5, stk. 2", "A20260080829", "74 m", 2⟩, ⟨"§ 5, stk. 5", "A20260080829", "74 e", 3⟩, ⟨"§ 5, stk. 6", "A20260080829", "53", 12⟩, ⟨"§ 5, stk. 9", "A20260080829", "74 m", 9⟩, ⟨"§ 5, stk. 19", "A20260080829", "74 m", 6⟩, ⟨"§ 5, stk. 19", "A20260080829", "74 m", 1⟩, ⟨"§ 5, stk. 19", "A20260080829", "74 m", 2⟩, ⟨"§ 6, stk. 1", "A20260080829", "74 m", 12⟩, ⟨"§ 6, stk. 1", "A20260080829", "74 m", 13⟩, ⟨"§ 7, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 7, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 7, stk. 1", "A20260080829", "74 l", 0⟩, ⟨"§ 7, stk. 2", "A20260080829", "75", 0⟩, ⟨"§ 7, stk. 2", "A20260080829", "75", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 l", 9⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 m", 15⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 p", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "75", 8⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260080829 § 74 l, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260053105
