import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20250125429
import DkLaw.D.A20260064129

namespace DkLaw.C.B20250058005
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 2", "A20240165130", "10", 0⟩, ⟨"§ 2", "A20240165130", "14", 0⟩, ⟨"§ 26, stk. 3", "A20240165130", "10", 0⟩, ⟨"§ 26, stk. 3", "A20240165130", "14", 0⟩, ⟨"§ 26, stk. 4", "A20240165130", "10", 0⟩, ⟨"§ 26, stk. 4", "A20240165130", "14", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 23, stk. 2", "A20250125429", "93", 0⟩, ⟨"§ 23, stk. 2", "A20250125429", "95", 0⟩, ⟨"§ 24, stk. 2", "A20250125429", "93", 0⟩, ⟨"§ 24, stk. 2", "A20250125429", "95", 0⟩, ⟨"§ 26, stk. 3", "A20250125429", "9", 0⟩, ⟨"§ 26, stk. 4", "A20250125429", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20250125429", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20250125429", "99", 0⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2", "A20260064129", "83", 0⟩, ⟨"§ 2", "A20260064129", "83 b", 0⟩, ⟨"§ 2", "A20260064129", "87", 0⟩, ⟨"§ 2", "A20260064129", "83 a", 0⟩, ⟨"§ 2", "A20260064129", "85", 0⟩, ⟨"§ 2", "A20260064129", "86", 0⟩, ⟨"§ 2", "A20260064129", "97", 0⟩, ⟨"§ 2", "A20260064129", "98", 0⟩, ⟨"§ 2", "A20260064129", "102", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20250058005
