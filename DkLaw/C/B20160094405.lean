import DkLaw.Basic
import DkLaw.D.A20230069229

namespace DkLaw.C.B20160094405
open DkLaw

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"§ 1", "A20230069229", "46 a", 0⟩, ⟨"§ 2, stk. 1", "A20230069229", "46 a", 1⟩, ⟨"§ 2, stk. 1", "A20230069229", "46 a", 2⟩, ⟨"§ 2, stk. 1", "A20230069229", "46 a", 3⟩, ⟨"§ 7, stk. 1", "A20230069229", "37 a", 0⟩, ⟨"§ 7, stk. 1", "A20230069229", "46 b", 0⟩, ⟨"§ 7, stk. 1", "A20230069229", "46 c", 0⟩, ⟨"§ 7, stk. 1", "A20230069229", "46 d", 1⟩, ⟨"§ 7, stk. 1", "A20230069229", "46 d", 3⟩, ⟨"§ 7, stk. 2", "A20230069229", "37 a", 0⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := []
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

end DkLaw.C.B20160094405
