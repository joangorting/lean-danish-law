import DkLaw.Basic
import DkLaw.D.A20250103129
import DkLaw.D.A20260080529

namespace DkLaw.C.B20220079405
open DkLaw

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 1", "A20250103129", "38", 0⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 1", "A20260080529", "16", 2⟩, ⟨"§ 1", "A20260080529", "96 b", 0⟩, ⟨"§ 1", "A20260080529", "12", 2⟩, ⟨"§ 1", "A20260080529", "12", 3⟩, ⟨"§ 1", "A20260080529", "12", 4⟩, ⟨"§ 1", "A20260080529", "13", 3⟩, ⟨"§ 1", "A20260080529", "11 a", 0⟩, ⟨"§ 1", "A20260080529", "13", 5⟩, ⟨"§ 1", "A20260080529", "12 a", 1⟩, ⟨"§ 2, stk. 1", "A20260080529", "17", 2⟩, ⟨"§ 2, stk. 2", "A20260080529", "17", 2⟩, ⟨"§ 2, stk. 3", "A20260080529", "17", 2⟩, ⟨"§ 6, stk. 1", "A20260080529", "17", 3⟩, ⟨"§ 6, stk. 2", "A20260080529", "17", 3⟩, ⟨"§ 7", "A20260080529", "17", 3⟩, ⟨"§ 10, stk. 1", "A20260080529", "17", 4⟩, ⟨"§ 11, stk. 3", "A20260080529", "12 a", 6⟩, ⟨"§ 13, stk. 1", "A20260080529", "17", 8⟩, ⟨"Indledning (hjemmel)", "A20260080529", "17", 7⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20220079405
