import DkLaw.Basic
import DkLaw.D.A20250124329
import DkLaw.D.A20260084229

namespace DkLaw.C.B20150137505
open DkLaw

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250124329", "2 a", 9⟩, ⟨"Indledning (hjemmel)", "A20250124329", "2 a", 13⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260084229", "28", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20150137505
