import DkLaw.Basic
import DkLaw.D.A20200079830

namespace DkLaw.C.B20200093405
open DkLaw

def extRefs_A20200079830_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200079830", "6", 2⟩, ⟨"§ 1, stk. 2", "A20200079830", "6", 0⟩, ⟨"§ 2, stk. 2", "A20200079830", "6", 4⟩, ⟨"§ 7, stk. 1", "A20200079830", "4", 1⟩, ⟨"§ 8, stk. 4", "A20200079830", "7", 2⟩, ⟨"§ 12, stk. 1", "A20200079830", "15", 2⟩, ⟨"§ 17, stk. 1", "A20200079830", "16", 0⟩, ⟨"§ 18, stk. 2", "A20200079830", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20200079830", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20200079830", "6", 5⟩, ⟨"Indledning (hjemmel)", "A20200079830", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20200079830", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200079830", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20200079830", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20200079830", "15", 3⟩, ⟨"Indledning (hjemmel)", "A20200079830", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20200079830", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20200079830", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20200079830", "21", 2⟩]
def expectedExtFaults_A20200079830_0 : List ParaFault := []
theorem ext_verified_A20200079830_0 : checkExtParaRefsTo DkLaw.D.A20200079830.law extRefs_A20200079830_0 = expectedExtFaults_A20200079830_0 := by decide +kernel

end DkLaw.C.B20200093405
