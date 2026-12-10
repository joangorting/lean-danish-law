import DkLaw.Basic
import DkLaw.D.A20230040630

namespace DkLaw.C.B20230076905
open DkLaw

def extRefs_A20230040630_0 : List ExtParaRef := [⟨"§ 1", "A20230040630", "2", 0⟩, ⟨"§ 2, stk. 1", "A20230040630", "3", 1⟩, ⟨"§ 2, stk. 2", "A20230040630", "3", 2⟩, ⟨"§ 2, stk. 2", "A20230040630", "3", 3⟩, ⟨"§ 3", "A20230040630", "3", 2⟩, ⟨"§ 3", "A20230040630", "3", 3⟩, ⟨"§ 5", "A20230040630", "26", 1⟩, ⟨"Indledning (hjemmel)", "A20230040630", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20230040630", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20230040630", "16", 6⟩, ⟨"Indledning (hjemmel)", "A20230040630", "26", 1⟩]
def expectedExtFaults_A20230040630_0 : List ParaFault := []
theorem ext_verified_A20230040630_0 : checkExtParaRefsTo DkLaw.D.A20230040630.law extRefs_A20230040630_0 = expectedExtFaults_A20230040630_0 := by decide +kernel

end DkLaw.C.B20230076905
