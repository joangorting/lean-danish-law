import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20260080829

namespace DkLaw.C.B20250083705
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240165130", "10", 1⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1", "A20260080829", "55", 1⟩, ⟨"§ 1", "A20260080829", "55", 2⟩, ⟨"§ 1", "A20260080829", "56 b", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "53", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "55", 1⟩, ⟨"§ 3, stk. 2", "A20260080829", "54", 0⟩, ⟨"§ 3, stk. 2", "A20260080829", "55", 1⟩, ⟨"§ 3, stk. 3", "A20260080829", "56", 0⟩, ⟨"§ 3, stk. 3", "A20260080829", "55", 2⟩, ⟨"§ 7, stk. 2", "A20260080829", "55", 4⟩, ⟨"§ 8, stk. 1", "A20260080829", "53", 2⟩, ⟨"§ 8, stk. 1", "A20260080829", "53", 8⟩, ⟨"§ 8, stk. 1", "A20260080829", "62", 3⟩, ⟨"§ 8, stk. 3", "A20260080829", "57 b", 2⟩, ⟨"§ 10, stk. 1", "A20260080829", "62", 3⟩, ⟨"§ 12, stk. 3", "A20260080829", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20260080829", "55", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "56 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "57 b", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260080829", "95", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20250083705
