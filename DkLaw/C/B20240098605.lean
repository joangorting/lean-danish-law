import DkLaw.Basic
import DkLaw.D.A20190077229

namespace DkLaw.C.B20240098605
open DkLaw

def extRefs_A20190077229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20190077229", "1", 0⟩, ⟨"§ 2, stk. 1", "A20190077229", "3 a", 0⟩, ⟨"§ 3, stk. 1", "A20190077229", "2", 1⟩, ⟨"§ 3, stk. 1", "A20190077229", "3 b", 1⟩, ⟨"§ 3, stk. 1", "A20190077229", "33 a", 1⟩, ⟨"§ 3, stk. 1", "A20190077229", "33 a", 3⟩, ⟨"§ 3, stk. 1", "A20190077229", "33 a", 4⟩, ⟨"§ 4, stk. 1", "A20190077229", "2", 2⟩, ⟨"§ 4, stk. 1", "A20190077229", "3 b", 2⟩, ⟨"§ 4, stk. 1", "A20190077229", "11", 0⟩, ⟨"§ 5, stk. 1", "A20190077229", "3", 0⟩, ⟨"§ 5, stk. 1", "A20190077229", "3 c", 0⟩, ⟨"§ 6, stk. 1", "A20190077229", "1 a", 0⟩, ⟨"§ 11", "A20190077229", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20190077229", "33", 0⟩]
def expectedExtFaults_A20190077229_0 : List ParaFault := []
theorem ext_verified_A20190077229_0 : checkExtParaRefsTo DkLaw.D.A20190077229.law extRefs_A20190077229_0 = expectedExtFaults_A20190077229_0 := by decide +kernel

end DkLaw.C.B20240098605
