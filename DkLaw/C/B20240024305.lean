import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.B20250167105

namespace DkLaw.C.B20240024305
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260038129", "25", 1⟩, ⟨"§ 2, stk. 1", "A20260038129", "4", 1⟩, ⟨"§ 2, stk. 1", "A20260038129", "4", 2⟩, ⟨"§ 2, stk. 1", "A20260038129", "13", 1⟩, ⟨"§ 2, stk. 1", "A20260038129", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20260038129", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20260038129", "68", 0⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_B20250167105_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20250167105", "38", 0⟩]
def expectedExtFaults_B20250167105_0 : List ParaFault := []
theorem ext_verified_B20250167105_0 : checkExtParaRefsTo DkLaw.D.B20250167105.law extRefs_B20250167105_0 = expectedExtFaults_B20250167105_0 := by decide +kernel

end DkLaw.C.B20240024305
