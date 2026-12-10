import DkLaw.Basic
import DkLaw.D.A20260080829
import DkLaw.D.B20250083705

namespace DkLaw.C.B20230117605
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "57 a", 0⟩, ⟨"§ 1, stk. 1", "A20260080829", "57 b", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "57 a", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "57 b", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "63", 2⟩, ⟨"§ 1, stk. 2", "A20260080829", "63", 3⟩, ⟨"§ 5, stk. 2", "A20260080829", "53", 2⟩, ⟨"§ 7, stk. 3", "A20260080829", "86", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "57 a", 8⟩, ⟨"Indledning (hjemmel)", "A20260080829", "57 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20260080829", "63", 5⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20250083705_0 : List ExtParaRef := [⟨"§ 20, stk. 5", "B20250083705", "8", 3⟩]
def expectedExtFaults_B20250083705_0 : List ParaFault := []
theorem ext_verified_B20250083705_0 : checkExtParaRefsTo DkLaw.D.B20250083705.law extRefs_B20250083705_0 = expectedExtFaults_B20250083705_0 := by decide +kernel

end DkLaw.C.B20230117605
