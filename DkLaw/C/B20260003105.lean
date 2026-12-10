import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240165130

namespace DkLaw.C.B20260003105
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20210128429", "3", 0⟩, ⟨"§ 4, stk. 2", "A20210128429", "7", 0⟩, ⟨"§ 4, stk. 2", "A20210128429", "8 a", 1⟩, ⟨"§ 4, stk. 2", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240165130", "6", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "10", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "13", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "14", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "16", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "17", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "33", 5⟩, ⟨"§ 2, stk. 1", "A20240165130", "13", 0⟩, ⟨"§ 2, stk. 1", "A20240165130", "18", 0⟩, ⟨"§ 3, stk. 1", "A20240165130", "14", 0⟩, ⟨"§ 3, stk. 2", "A20240165130", "14", 0⟩, ⟨"§ 4, stk. 1", "A20240165130", "16", 0⟩, ⟨"§ 4, stk. 1", "A20240165130", "17", 0⟩, ⟨"§ 5, stk. 1", "A20240165130", "16", 0⟩, ⟨"§ 5, stk. 1", "A20240165130", "17", 0⟩, ⟨"§ 5, stk. 4", "A20240165130", "10", 0⟩, ⟨"§ 5, stk. 4", "A20240165130", "13", 0⟩, ⟨"§ 5, stk. 4", "A20240165130", "14", 0⟩, ⟨"§ 5, stk. 4", "A20240165130", "16", 0⟩, ⟨"§ 5, stk. 4", "A20240165130", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20240165130", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20240165130", "33", 5⟩, ⟨"Indledning (hjemmel)", "A20240165130", "33", 6⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

end DkLaw.C.B20260003105
