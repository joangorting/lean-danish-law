import DkLaw.Basic
import DkLaw.D.A19880027929

namespace DkLaw.C.B20030061305
open DkLaw

def extRefs_A19880027929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A19880027929", "3", 0⟩, ⟨"§ 1, stk. 2", "A19880027929", "4", 0⟩, ⟨"§ 1, stk. 2", "A19880027929", "6", 0⟩]
def expectedExtFaults_A19880027929_0 : List ParaFault := []
theorem ext_verified_A19880027929_0 : checkExtParaRefsTo DkLaw.D.A19880027929.law extRefs_A19880027929_0 = expectedExtFaults_A19880027929_0 := by decide +kernel

end DkLaw.C.B20030061305
