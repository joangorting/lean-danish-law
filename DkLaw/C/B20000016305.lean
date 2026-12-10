import DkLaw.Basic
import DkLaw.D.A20240115029
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.B20000016305
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240115029", "2", 2⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046529", "1", 0⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260054429", "83", 0⟩, ⟨"§ 7, stk. 1", "A20260054429", "77", 0⟩, ⟨"§ 8", "A20260054429", "87", 0⟩, ⟨"§ 8", "A20260054429", "88", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20000016305
