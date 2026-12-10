import DkLaw.Basic
import DkLaw.D.A20230038629
import DkLaw.D.B20250127205

namespace DkLaw.C.A20190084529
open DkLaw

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20230038629", "19", 0⟩, ⟨"§ 9 l, stk. 7", "A20230038629", "19", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_B20250127205_0 : List ExtParaRef := [⟨"§ 9 f, stk. 8", "B20250127205", "3", 0⟩, ⟨"§ 9 f, stk. 8", "B20250127205", "5", 1⟩]
def expectedExtFaults_B20250127205_0 : List ParaFault := []
theorem ext_verified_B20250127205_0 : checkExtParaRefsTo DkLaw.D.B20250127205.law extRefs_B20250127205_0 = expectedExtFaults_B20250127205_0 := by decide +kernel

end DkLaw.C.A20190084529
