import DkLaw.Basic
import DkLaw.D.A20240069129
import DkLaw.D.A20260073029

namespace DkLaw.C.B20240042405
open DkLaw

def extRefs_A20240069129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240069129", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20240069129", "9 j", 2⟩, ⟨"Indledning (hjemmel)", "A20240069129", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20240069129", "14", 2⟩]
def expectedExtFaults_A20240069129_0 : List ParaFault := []
theorem ext_verified_A20240069129_0 : checkExtParaRefsTo DkLaw.D.A20240069129.law extRefs_A20240069129_0 = expectedExtFaults_A20240069129_0 := by decide +kernel

def extRefs_A20260073029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260073029", "18", 0⟩, ⟨"§ 5, stk. 1", "A20260073029", "21", 0⟩]
def expectedExtFaults_A20260073029_0 : List ParaFault := []
theorem ext_verified_A20260073029_0 : checkExtParaRefsTo DkLaw.D.A20260073029.law extRefs_A20260073029_0 = expectedExtFaults_A20260073029_0 := by decide +kernel

end DkLaw.C.B20240042405
