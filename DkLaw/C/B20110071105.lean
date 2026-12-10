import DkLaw.Basic
import DkLaw.D.A20190069229
import DkLaw.D.A20250129429

namespace DkLaw.C.B20110071105
open DkLaw

def extRefs_A20190069229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190069229", "31", 2⟩, ⟨"§ 4", "A20190069229", "31", 0⟩, ⟨"§ 14, stk. 4", "A20190069229", "31", 5⟩, ⟨"§ 15, stk. 1", "A20190069229", "31", 2⟩, ⟨"§ 15, stk. 1", "A20190069229", "31", 5⟩, ⟨"Indledning (hjemmel)", "A20190069229", "31", 6⟩, ⟨"Indledning (hjemmel)", "A20190069229", "37", 5⟩]
def expectedExtFaults_A20190069229_0 : List ParaFault := []
theorem ext_verified_A20190069229_0 : checkExtParaRefsTo DkLaw.D.A20190069229.law extRefs_A20190069229_0 = expectedExtFaults_A20190069229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 15, stk. 2", "A20250129429", "152 c", 0⟩, ⟨"§ 15, stk. 2", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20110071105
