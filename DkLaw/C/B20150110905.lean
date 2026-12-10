import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20250125029

namespace DkLaw.C.B20150110905
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240100829", "71", 1⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250125029", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20250125029", "17", 0⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

end DkLaw.C.B20150110905
