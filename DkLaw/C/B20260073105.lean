import DkLaw.Basic
import DkLaw.D.A20260011829
import DkLaw.D.B20260071805

namespace DkLaw.C.B20260073105
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 27, stk. 3", "A20260011829", "64", 4⟩, ⟨"§ 30, stk. 3", "A20260011829", "55 a", 3⟩, ⟨"§ 30, stk. 4", "A20260011829", "55 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "56", 7⟩, ⟨"Indledning (hjemmel)", "A20260011829", "56 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "56 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "57", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "63", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "64", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 c", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_B20260071805_0 : List ExtParaRef := [⟨"§ 39, stk. 2", "B20260071805", "42", 1⟩, ⟨"§ 39, stk. 2", "B20260071805", "43", 1⟩, ⟨"§ 39, stk. 2", "B20260071805", "20", 2⟩, ⟨"§ 41, stk. 1", "B20260071805", "20", 2⟩, ⟨"§ 54, stk. 4", "B20260071805", "71", 1⟩, ⟨"§ 70, stk. 2", "B20260071805", "9", 1⟩, ⟨"§ 70, stk. 2", "B20260071805", "9", 2⟩, ⟨"§ 70, stk. 4", "B20260071805", "9", 1⟩, ⟨"§ 70, stk. 4", "B20260071805", "9", 2⟩]
def expectedExtFaults_B20260071805_0 : List ParaFault := []
theorem ext_verified_B20260071805_0 : checkExtParaRefsTo DkLaw.D.B20260071805.law extRefs_B20260071805_0 = expectedExtFaults_B20260071805_0 := by decide +kernel

end DkLaw.C.B20260073105
