import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260043329
import DkLaw.D.B20260058905

namespace DkLaw.C.B20170128805
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20250129429", "78", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043329", "1", 1⟩, ⟨"§ 1, stk. 1", "A20260043329", "58", 1⟩, ⟨"§ 2, stk. 1", "A20260043329", "2", 0⟩, ⟨"§ 3, stk. 1", "A20260043329", "2", 0⟩, ⟨"§ 3, stk. 2", "A20260043329", "2", 0⟩, ⟨"§ 5", "A20260043329", "1", 1⟩, ⟨"§ 8, stk. 1", "A20260043329", "58", 1⟩, ⟨"§ 8, stk. 1", "A20260043329", "58", 2⟩, ⟨"§ 8, stk. 1", "A20260043329", "58", 3⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

def extRefs_B20260058905_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "B20260058905", "22", 1⟩]
def expectedExtFaults_B20260058905_0 : List ParaFault := []
theorem ext_verified_B20260058905_0 : checkExtParaRefsTo DkLaw.D.B20260058905.law extRefs_B20260058905_0 = expectedExtFaults_B20260058905_0 := by decide +kernel

end DkLaw.C.B20170128805
