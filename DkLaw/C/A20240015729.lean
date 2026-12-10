import DkLaw.Basic
import DkLaw.D.A20240015129
import DkLaw.D.A20240115029

namespace DkLaw.C.A20240015729
open DkLaw

def extRefs_A20240015129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240015129", "14", 3⟩, ⟨"§ 2, stk. 2", "A20240015129", "14", 4⟩]
def expectedExtFaults_A20240015129_0 : List ParaFault := []
theorem ext_verified_A20240015129_0 : checkExtParaRefsTo DkLaw.D.A20240015129.law extRefs_A20240015129_0 = expectedExtFaults_A20240015129_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 8, stk. 7", "A20240115029", "13", 0⟩, ⟨"§ 8, stk. 7", "A20240115029", "13", 5⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.A20240015729
