import DkLaw.Basic
import DkLaw.D.A20230109229
import DkLaw.D.A20260094029

namespace DkLaw.C.B20230091805
open DkLaw

def extRefs_A20230109229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20230109229", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230109229", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20230109229", "23 b", 0⟩]
def expectedExtFaults_A20230109229_0 : List ParaFault := []
theorem ext_verified_A20230109229_0 : checkExtParaRefsTo DkLaw.D.A20230109229.law extRefs_A20230109229_0 = expectedExtFaults_A20230109229_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260094029", "11", 0⟩, ⟨"§ 2, stk. 1", "A20260094029", "10", 0⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

end DkLaw.C.B20230091805
