import DkLaw.Basic
import DkLaw.D.A20260090229
import DkLaw.D.B20250138405

namespace DkLaw.C.B20250138505
open DkLaw

def extRefs_A20260090229_0 : List ExtParaRef := [⟨"§ 107", "A20260090229", "25", 0⟩]
def expectedExtFaults_A20260090229_0 : List ParaFault := []
theorem ext_verified_A20260090229_0 : checkExtParaRefsTo DkLaw.D.A20260090229.law extRefs_A20260090229_0 = expectedExtFaults_A20260090229_0 := by decide +kernel

def extRefs_B20250138405_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "B20250138405", "1", 5⟩, ⟨"§ 50", "B20250138405", "44", 0⟩, ⟨"§ 51", "B20250138405", "45", 0⟩]
def expectedExtFaults_B20250138405_0 : List ParaFault := []
theorem ext_verified_B20250138405_0 : checkExtParaRefsTo DkLaw.D.B20250138405.law extRefs_B20250138405_0 = expectedExtFaults_B20250138405_0 := by decide +kernel

end DkLaw.C.B20250138505
