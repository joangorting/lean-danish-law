import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20250125429

namespace DkLaw.C.B20250059505
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 1", "A20240165130", "19", 1⟩, ⟨"§ 1", "A20240165130", "19", 2⟩, ⟨"§ 1", "A20240165130", "19", 6⟩, ⟨"§ 3", "A20240165130", "10", 0⟩, ⟨"§ 3", "A20240165130", "13", 0⟩, ⟨"§ 5", "A20240165130", "19", 1⟩, ⟨"§ 5", "A20240165130", "19", 2⟩, ⟨"§ 7", "A20240165130", "10", 0⟩, ⟨"§ 8", "A20240165130", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20240165130", "19", 7⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 1", "A20250125429", "32", 2⟩, ⟨"§ 1", "A20250125429", "32", 5⟩, ⟨"§ 4", "A20250125429", "32", 2⟩, ⟨"§ 6", "A20250125429", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20250125429", "32", 7⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

end DkLaw.C.B20250059505
