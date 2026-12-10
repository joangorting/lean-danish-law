import DkLaw.Basic
import DkLaw.D.A20230076230

namespace DkLaw.C.B20230105805
open DkLaw

def extRefs_A20230076230_0 : List ExtParaRef := [⟨"§ 1", "A20230076230", "1", 1⟩, ⟨"§ 3", "A20230076230", "1", 1⟩, ⟨"§ 25", "A20230076230", "1", 1⟩, ⟨"§ 31", "A20230076230", "1", 1⟩, ⟨"§ 40", "A20230076230", "1", 1⟩, ⟨"§ 47, stk. 1", "A20230076230", "1", 1⟩, ⟨"§ 69", "A20230076230", "1", 1⟩, ⟨"§ 77, stk. 1", "A20230076230", "3", 0⟩, ⟨"§ 78, stk. 1", "A20230076230", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230076230", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20230076230", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230076230", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230076230", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20230076230", "5", 3⟩]
def expectedExtFaults_A20230076230_0 : List ParaFault := []
theorem ext_verified_A20230076230_0 : checkExtParaRefsTo DkLaw.D.A20230076230.law extRefs_A20230076230_0 = expectedExtFaults_A20230076230_0 := by decide +kernel

end DkLaw.C.B20230105805
