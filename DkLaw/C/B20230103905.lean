import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230069029

namespace DkLaw.C.B20230103905
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 30, stk. 3", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20230069029", "39", 0⟩, ⟨"§ 11, stk. 2", "A20230069029", "4", 0⟩, ⟨"§ 12, stk. 1", "A20230069029", "3", 0⟩, ⟨"§ 12, stk. 1", "A20230069029", "4", 0⟩, ⟨"§ 12, stk. 3", "A20230069029", "4", 0⟩, ⟨"§ 25", "A20230069029", "50", 0⟩, ⟨"§ 25", "A20230069029", "56", 2⟩, ⟨"§ 25", "A20230069029", "59", 0⟩, ⟨"§ 31", "A20230069029", "62", 0⟩, ⟨"§ 31", "A20230069029", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20230103905
