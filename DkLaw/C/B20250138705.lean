import DkLaw.Basic
import DkLaw.D.A20260090229
import DkLaw.D.B20250138605

namespace DkLaw.C.B20250138705
open DkLaw

def extRefs_A20260090229_0 : List ExtParaRef := [⟨"§ 10", "A20260090229", "25", 0⟩]
def expectedExtFaults_A20260090229_0 : List ParaFault := []
theorem ext_verified_A20260090229_0 : checkExtParaRefsTo DkLaw.D.A20260090229.law extRefs_A20260090229_0 = expectedExtFaults_A20260090229_0 := by decide +kernel

def extRefs_B20250138605_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "B20250138605", "7", 0⟩, ⟨"§ 8, stk. 3", "B20250138605", "8", 0⟩]
def expectedExtFaults_B20250138605_0 : List ParaFault := []
theorem ext_verified_B20250138605_0 : checkExtParaRefsTo DkLaw.D.B20250138605.law extRefs_B20250138605_0 = expectedExtFaults_B20250138605_0 := by decide +kernel

end DkLaw.C.B20250138705
