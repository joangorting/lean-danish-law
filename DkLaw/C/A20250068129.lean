import DkLaw.Basic
import DkLaw.D.A20200135029
import DkLaw.D.A20240115029
import DkLaw.D.A20250129429

namespace DkLaw.C.A20250068129
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 50, stk. 2", "A20200135029", "6", 0⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 51 a, stk. 1", "A20240115029", "12 a", 0⟩, ⟨"§ 51 a, stk. 6", "A20240115029", "12", 4⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "152 a", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "152 d", 0⟩, ⟨"§ 7, stk. 2", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A20250068129
