import DkLaw.Basic
import DkLaw.D.A20060066729
import DkLaw.D.A20240039629

namespace DkLaw.C.B20260031205
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20060066729", "13 b", 0⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := [⟨"§ 19, stk. 3", "A20060066729 § 13 b", "missing_para"⟩]
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"§ 4, stk. 7", "A20240039629", "26", 1⟩, ⟨"Indledning (hjemmel)", "A20240039629", "7 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240039629", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20240039629", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20240039629", "22", 4⟩, ⟨"Indledning (hjemmel)", "A20240039629", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20240039629", "29", 0⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

end DkLaw.C.B20260031205
