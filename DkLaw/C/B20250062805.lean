import DkLaw.Basic
import DkLaw.D.A20240115029
import DkLaw.D.A20240165130

namespace DkLaw.C.B20250062805
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 1", "A20240115029", "11 b", 0⟩, ⟨"§ 2, stk. 2", "A20240115029", "11 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240115029", "11 b", 5⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 1", "A20240165130", "19", 1⟩, ⟨"§ 1", "A20240165130", "19", 2⟩, ⟨"§ 1", "A20240165130", "19", 6⟩, ⟨"§ 1", "A20240165130", "19", 7⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

end DkLaw.C.B20250062805
