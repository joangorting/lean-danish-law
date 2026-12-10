import DkLaw.Basic
import DkLaw.D.A20240039129
import DkLaw.D.A20240039629
import DkLaw.D.A20260073029

namespace DkLaw.C.B20260031105
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20240039129", "4", 1⟩, ⟨"§ 21, stk. 1", "A20240039129", "4 b", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20240039629", "3 a", 0⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := [⟨"§ 24, stk. 1", "A20240039629 § 3 a", "missing_para"⟩]
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20260073029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260073029", "3", 5⟩, ⟨"§ 4, stk. 2", "A20260073029", "9", 1⟩, ⟨"§ 18, stk. 1", "A20260073029", "19", 0⟩, ⟨"§ 19, stk. 3", "A20260073029", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20260073029", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260073029", "9", 5⟩, ⟨"Indledning (hjemmel)", "A20260073029", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20260073029", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20260073029", "18", 5⟩, ⟨"Indledning (hjemmel)", "A20260073029", "18", 6⟩, ⟨"Indledning (hjemmel)", "A20260073029", "18 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260073029", "18 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260073029", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20260073029", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20260073029", "22", 2⟩]
def expectedExtFaults_A20260073029_0 : List ParaFault := []
theorem ext_verified_A20260073029_0 : checkExtParaRefsTo DkLaw.D.A20260073029.law extRefs_A20260073029_0 = expectedExtFaults_A20260073029_0 := by decide +kernel

end DkLaw.C.B20260031105
