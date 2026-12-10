import DkLaw.Basic
import DkLaw.D.A20130010029

namespace DkLaw.C.B20130010305
open DkLaw

def extRefs_A20130010029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20130010029", "20", 1⟩, ⟨"§ 6", "A20130010029", "20", 1⟩, ⟨"§ 7, stk. 1", "A20130010029", "20", 1⟩, ⟨"§ 7, stk. 2", "A20130010029", "20", 1⟩, ⟨"§ 8", "A20130010029", "22", 1⟩, ⟨"§ 9, stk. 1", "A20130010029", "23", 1⟩, ⟨"§ 9, stk. 3", "A20130010029", "3", 0⟩, ⟨"§ 10, stk. 1", "A20130010029", "13", 2⟩, ⟨"§ 10, stk. 1", "A20130010029", "13", 3⟩, ⟨"§ 11", "A20130010029", "13", 2⟩, ⟨"§ 11", "A20130010029", "13", 3⟩, ⟨"§ 12, stk. 1", "A20130010029", "27", 1⟩, ⟨"§ 15, stk. 1", "A20130010029", "31", 0⟩, ⟨"§ 15, stk. 2", "A20130010029", "31", 0⟩, ⟨"§ 15, stk. 2", "A20130010029", "21", 0⟩, ⟨"§ 15, stk. 2", "A20130010029", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20130010029", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20130010029", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20130010029", "20", 6⟩, ⟨"Indledning (hjemmel)", "A20130010029", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20130010029", "23", 2⟩, ⟨"Indledning (hjemmel)", "A20130010029", "27", 2⟩, ⟨"Indledning (hjemmel)", "A20130010029", "31", 3⟩]
def expectedExtFaults_A20130010029_0 : List ParaFault := []
theorem ext_verified_A20130010029_0 : checkExtParaRefsTo DkLaw.D.A20130010029.law extRefs_A20130010029_0 = expectedExtFaults_A20130010029_0 := by decide +kernel

end DkLaw.C.B20130010305
