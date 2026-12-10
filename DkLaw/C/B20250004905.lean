import DkLaw.Basic
import DkLaw.D.A20250122829
import DkLaw.D.B20180130205

namespace DkLaw.C.B20250004905
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250122829", "26", 1⟩, ⟨"§ 1, stk. 1", "A20250122829", "26", 2⟩, ⟨"§ 3", "A20250122829", "27", 0⟩, ⟨"§ 4", "A20250122829", "26", 1⟩, ⟨"§ 4", "A20250122829", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "26", 1⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_B20180130205_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20180130205", "1", 1⟩, ⟨"§ 2, stk. 1", "B20180130205", "2", 1⟩, ⟨"§ 2, stk. 1", "B20180130205", "2", 3⟩, ⟨"§ 2, stk. 1", "B20180130205", "3", 0⟩]
def expectedExtFaults_B20180130205_0 : List ParaFault := []
theorem ext_verified_B20180130205_0 : checkExtParaRefsTo DkLaw.D.B20180130205.law extRefs_B20180130205_0 = expectedExtFaults_B20180130205_0 := by decide +kernel

end DkLaw.C.B20250004905
