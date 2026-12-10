import DkLaw.Basic
import DkLaw.D.A20230034629

namespace DkLaw.C.B20200027905
open DkLaw

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20230034629", "12", 0⟩, ⟨"§ 10, stk. 2", "A20230034629", "14", 0⟩, ⟨"§ 10, stk. 2", "A20230034629", "24", 4⟩, ⟨"§ 10, stk. 2", "A20230034629", "24", 5⟩, ⟨"§ 10, stk. 2", "A20230034629", "27", 1⟩, ⟨"§ 10, stk. 2", "A20230034629", "32", 0⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

end DkLaw.C.B20200027905
