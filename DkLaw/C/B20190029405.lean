import DkLaw.Basic
import DkLaw.D.A20240028929
import DkLaw.D.A20250129829

namespace DkLaw.C.B20190029405
open DkLaw

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240028929", "22", 0⟩, ⟨"§ 4, stk. 2", "A20240028929", "23", 0⟩, ⟨"§ 20, stk. 2", "A20240028929", "22", 0⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20250129829", "41", 0⟩, ⟨"§ 20, stk. 1", "A20250129829", "41 h", 0⟩, ⟨"§ 20, stk. 1", "A20250129829", "255 a", 0⟩, ⟨"§ 20, stk. 1", "A20250129829", "729 a", 0⟩, ⟨"§ 20, stk. 1", "A20250129829", "729 d", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "25", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20190029405
