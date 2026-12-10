import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20240165330
import DkLaw.D.A20250125429

namespace DkLaw.C.B20260118305
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 1", "A20240165130", "18", 0⟩, ⟨"§ 2, stk. 1", "A20240165130", "27", 2⟩, ⟨"§ 2, stk. 1", "A20240165130", "47", 0⟩, ⟨"§ 2, stk. 1", "A20240165130", "10", 0⟩, ⟨"§ 2, stk. 2", "A20240165130", "27", 3⟩, ⟨"§ 4, stk. 1", "A20240165130", "10", 0⟩, ⟨"§ 5, stk. 1", "A20240165130", "10", 0⟩, ⟨"§ 5, stk. 2", "A20240165130", "10", 0⟩, ⟨"§ 7, stk. 1", "A20240165130", "18", 1⟩, ⟨"§ 7, stk. 2", "A20240165130", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20240165130", "27", 5⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20240165330_0 : List ExtParaRef := [⟨"§ 13", "A20240165330", "7", 1⟩, ⟨"§ 13", "A20240165330", "7", 2⟩, ⟨"§ 13", "A20240165330", "7", 3⟩, ⟨"§ 13", "A20240165330", "7", 4⟩, ⟨"§ 13", "A20240165330", "9", 1⟩]
def expectedExtFaults_A20240165330_0 : List ParaFault := []
theorem ext_verified_A20240165330_0 : checkExtParaRefsTo DkLaw.D.A20240165330.law extRefs_A20240165330_0 = expectedExtFaults_A20240165330_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250125429", "5", 0⟩, ⟨"§ 8, stk. 2", "A20250125429", "5", 0⟩, ⟨"§ 9, stk. 2", "A20250125429", "93", 0⟩, ⟨"§ 9, stk. 2", "A20250125429", "95", 0⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

end DkLaw.C.B20260118305
