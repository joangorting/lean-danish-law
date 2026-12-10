import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046329

namespace DkLaw.C.B20200069105
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260043229", "70 a", 1⟩, ⟨"§ 4, stk. 1", "A20260043229", "70 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "70 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260046329", "25 a", 1⟩, ⟨"§ 4, stk. 1", "A20260046329", "25 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260046329", "25 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260046329", "152", 7⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

end DkLaw.C.B20200069105
