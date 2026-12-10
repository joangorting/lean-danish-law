import DkLaw.Basic
import DkLaw.D.A20260090229
import DkLaw.D.B20250138505

namespace DkLaw.C.B20250138405
open DkLaw

def extRefs_A20260090229_0 : List ExtParaRef := [⟨"§ 3", "A20260090229", "3", 0⟩, ⟨"§ 9, stk. 1", "A20260090229", "4", 1⟩, ⟨"§ 10, stk. 1", "A20260090229", "5", 1⟩, ⟨"§ 99", "A20260090229", "25", 0⟩]
def expectedExtFaults_A20260090229_0 : List ParaFault := []
theorem ext_verified_A20260090229_0 : checkExtParaRefsTo DkLaw.D.A20260090229.law extRefs_A20260090229_0 = expectedExtFaults_A20260090229_0 := by decide +kernel

def extRefs_B20250138505_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "B20250138505", "7", 0⟩]
def expectedExtFaults_B20250138505_0 : List ParaFault := []
theorem ext_verified_B20250138505_0 : checkExtParaRefsTo DkLaw.D.B20250138505.law extRefs_B20250138505_0 = expectedExtFaults_B20250138505_0 := by decide +kernel

end DkLaw.C.B20250138405
