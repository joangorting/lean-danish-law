import DkLaw.Basic
import DkLaw.D.A20230038629
import DkLaw.D.A20230072230

namespace DkLaw.C.B20230097405
open DkLaw

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20230038629", "6", 2⟩, ⟨"§ 23", "A20230038629", "7", 1⟩, ⟨"§ 24, stk. 2", "A20230038629", "7", 2⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_A20230072230_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20230072230", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20230072230", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20230072230", "1", 3⟩]
def expectedExtFaults_A20230072230_0 : List ParaFault := []
theorem ext_verified_A20230072230_0 : checkExtParaRefsTo DkLaw.D.A20230072230.law extRefs_A20230072230_0 = expectedExtFaults_A20230072230_0 := by decide +kernel

end DkLaw.C.B20230097405
