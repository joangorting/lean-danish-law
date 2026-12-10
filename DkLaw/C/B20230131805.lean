import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.A20260095329

namespace DkLaw.C.B20230131805
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 1", "A20260038129", "65", 1⟩, ⟨"§ 1", "A20260038129", "65", 2⟩, ⟨"§ 7, stk. 1", "A20260038129", "63", 0⟩, ⟨"§ 7, stk. 3", "A20260038129", "63", 0⟩, ⟨"§ 25, stk. 2", "A20260038129", "65", 1⟩, ⟨"§ 26", "A20260038129", "65", 4⟩, ⟨"Indledning (hjemmel)", "A20260038129", "64", 6⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "46 j", 2⟩, ⟨"§ 8, stk. 7", "A20260095329", "46 j", 0⟩, ⟨"§ 20, stk. 2", "A20260095329", "46 j", 0⟩, ⟨"§ 25, stk. 5", "A20260095329", "46 j", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20230131805
