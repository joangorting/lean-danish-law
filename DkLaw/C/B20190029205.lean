import DkLaw.Basic
import DkLaw.D.A20190077229

namespace DkLaw.C.B20190029205
open DkLaw

def extRefs_A20190077229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190077229", "11", 1⟩, ⟨"§ 1, stk. 2", "A20190077229", "11", 2⟩, ⟨"§ 2, stk. 1", "A20190077229", "18", 0⟩, ⟨"§ 2, stk. 1", "A20190077229", "11", 1⟩, ⟨"§ 2, stk. 2", "A20190077229", "18", 0⟩, ⟨"§ 2, stk. 2", "A20190077229", "11", 2⟩, ⟨"§ 6, stk. 3", "A20190077229", "36", 2⟩, ⟨"§ 6, stk. 4", "A20190077229", "27", 0⟩, ⟨"§ 6, stk. 4", "A20190077229", "27 a", 0⟩, ⟨"§ 6, stk. 4", "A20190077229", "27 b", 0⟩, ⟨"Indledning (hjemmel)", "A20190077229", "33", 1⟩]
def expectedExtFaults_A20190077229_0 : List ParaFault := []
theorem ext_verified_A20190077229_0 : checkExtParaRefsTo DkLaw.D.A20190077229.law extRefs_A20190077229_0 = expectedExtFaults_A20190077229_0 := by decide +kernel

end DkLaw.C.B20190029205
