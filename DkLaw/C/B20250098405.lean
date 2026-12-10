import DkLaw.Basic
import DkLaw.D.A20260036429
import DkLaw.D.A20260038129
import DkLaw.D.A20260044029

namespace DkLaw.C.B20250098405
open DkLaw

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260036429", "21", 0⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 13", "A20260038129", "19", 2⟩, ⟨"§ 13", "A20260038129", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20260038129", "49", 3⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 1", "A20260044029", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20260044029", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20260044029", "38", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

end DkLaw.C.B20250098405
