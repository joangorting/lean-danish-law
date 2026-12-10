import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260011829
import DkLaw.D.B20260073105

namespace DkLaw.C.B20260071805
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 51, stk. 6", "A20250129429", "78", 2⟩, ⟨"§ 51, stk. 8", "A20250129429", "78", 3⟩, ⟨"§ 56, stk. 3", "A20250129429", "78", 3⟩, ⟨"§ 79, stk. 7", "A20250129429", "163", 0⟩, ⟨"§ 82, stk. 2", "A20250129429", "11", 0⟩, ⟨"§ 88, stk. 6", "A20250129429", "78", 3⟩, ⟨"§ 91, stk. 2", "A20250129429", "79", 0⟩, ⟨"§ 92, stk. 5", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 72, stk. 1", "A20260011829", "63", 2⟩, ⟨"§ 84, stk. 1", "A20260011829", "60 d", 0⟩, ⟨"§ 84, stk. 1", "A20260011829", "63", 7⟩, ⟨"§ 84, stk. 1", "A20260011829", "66 a", 4⟩, ⟨"§ 84, stk. 1", "A20260011829", "129 b", 5⟩, ⟨"§ 88, stk. 5", "A20260011829", "66", 3⟩, ⟨"§ 94, stk. 1", "A20260011829", "54", 1⟩, ⟨"§ 94, stk. 1", "A20260011829", "54", 2⟩, ⟨"§ 94, stk. 1", "A20260011829", "126", 1⟩, ⟨"§ 94, stk. 4", "A20260011829", "55", 3⟩, ⟨"§ 98, stk. 4", "A20260011829", "60 b", 1⟩, ⟨"§ 99, stk. 1", "A20260011829", "129 a", 1⟩, ⟨"§ 100, stk. 1", "A20260011829", "127", 0⟩, ⟨"§ 100, stk. 1", "A20260011829", "60 c", 0⟩, ⟨"§ 101, stk. 1", "A20260011829", "127", 0⟩, ⟨"§ 101, stk. 2", "A20260011829", "60 c", 2⟩, ⟨"§ 102, stk. 2", "A20260011829", "60 a", 2⟩, ⟨"§ 102, stk. 2", "A20260011829", "129", 4⟩, ⟨"§ 102, stk. 3", "A20260011829", "129 b", 0⟩, ⟨"§ 107, stk. 1", "A20260011829", "129", 4⟩, ⟨"§ 107, stk. 1", "A20260011829", "129", 6⟩, ⟨"§ 107, stk. 2", "A20260011829", "60 c", 3⟩, ⟨"§ 107, stk. 2", "A20260011829", "129", 4⟩, ⟨"§ 108, stk. 1", "A20260011829", "129", 4⟩, ⟨"§ 108, stk. 4", "A20260011829", "60 a", 3⟩, ⟨"§ 108, stk. 5", "A20260011829", "132 a", 1⟩, ⟨"§ 109, stk. 1", "A20260011829", "129 b", 1⟩, ⟨"§ 109, stk. 1", "A20260011829", "129 a", 1⟩, ⟨"§ 109, stk. 2", "A20260011829", "129 b", 0⟩, ⟨"§ 128, stk. 5", "A20260011829", "60 d", 0⟩, ⟨"§ 128, stk. 5", "A20260011829", "63", 7⟩, ⟨"§ 128, stk. 5", "A20260011829", "66 a", 4⟩, ⟨"§ 128, stk. 5", "A20260011829", "129 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "56", 7⟩, ⟨"Indledning (hjemmel)", "A20260011829", "56 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "56 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "59", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "59", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "59 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "60 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "61", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "63", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "64", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "66", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "66", 6⟩, ⟨"Indledning (hjemmel)", "A20260011829", "88 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩, ⟨"Indledning (hjemmel)", "A20260011829", "124 q", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "130", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 c", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_B20260073105_0 : List ExtParaRef := [⟨"§ 66, stk. 3", "B20260073105", "54", 4⟩, ⟨"§ 134, stk. 1", "B20260073105", "16", 0⟩, ⟨"§ 134, stk. 1", "B20260073105", "37", 0⟩, ⟨"§ 135, stk. 1", "B20260073105", "16", 0⟩, ⟨"§ 135, stk. 1", "B20260073105", "37", 0⟩]
def expectedExtFaults_B20260073105_0 : List ParaFault := []
theorem ext_verified_B20260073105_0 : checkExtParaRefsTo DkLaw.D.B20260073105.law extRefs_B20260073105_0 = expectedExtFaults_B20260073105_0 := by decide +kernel

end DkLaw.C.B20260071805
