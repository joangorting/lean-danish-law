import DkLaw.Basic
import DkLaw.D.A20250105929
import DkLaw.D.A20250129829

namespace DkLaw.C.B20190163405
open DkLaw

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 31", "A20250105929", "60", 0⟩, ⟨"§ 31", "A20250105929", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "46 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250105929", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250105929", "59", 2⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20250129829", "126", 1⟩, ⟨"§ 27, stk. 3", "A20250129829", "126", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20190163405
