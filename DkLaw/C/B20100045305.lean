import DkLaw.Basic
import DkLaw.D.A20210112229

namespace DkLaw.C.B20100045305
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20210112229", "47", 0⟩, ⟨"§ 2, stk. 2", "A20210112229", "49", 0⟩, ⟨"§ 3, stk. 1", "A20210112229", "9", 0⟩, ⟨"§ 5, stk. 1", "A20210112229", "6", 0⟩, ⟨"§ 21", "A20210112229", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20210112229", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20210112229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20210112229", "40", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.B20100045305
