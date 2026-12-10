import DkLaw.Basic
import DkLaw.D.A20260090229
import DkLaw.D.B20250138505

namespace DkLaw.C.B20250138805
open DkLaw

def extRefs_A20260090229_0 : List ExtParaRef := [⟨"§ 34", "A20260090229", "25", 0⟩]
def expectedExtFaults_A20260090229_0 : List ParaFault := []
theorem ext_verified_A20260090229_0 : checkExtParaRefsTo DkLaw.D.A20260090229.law extRefs_A20260090229_0 = expectedExtFaults_A20260090229_0 := by decide +kernel

def extRefs_B20250138505_0 : List ExtParaRef := [⟨"§ 4", "B20250138505", "11", 0⟩, ⟨"§ 24, stk. 2", "B20250138505", "48", 0⟩, ⟨"§ 24, stk. 2", "B20250138505", "51", 0⟩]
def expectedExtFaults_B20250138505_0 : List ParaFault := []
theorem ext_verified_B20250138505_0 : checkExtParaRefsTo DkLaw.D.B20250138505.law extRefs_B20250138505_0 = expectedExtFaults_B20250138505_0 := by decide +kernel

end DkLaw.C.B20250138805
