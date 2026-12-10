import DkLaw.Basic
import DkLaw.D.A20230054229
import DkLaw.D.A20250129429
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250052105
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 1, stk. 3", "A20230054229", "1", 1⟩, ⟨"§ 2, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 2, stk. 2", "A20230054229", "1", 1⟩, ⟨"§ 3, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 4, stk. 1", "A20230054229", "14", 1⟩, ⟨"§ 4, stk. 2", "A20230054229", "14", 1⟩, ⟨"§ 5", "A20230054229", "13", 1⟩, ⟨"§ 5", "A20230054229", "14", 1⟩, ⟨"§ 6, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 7, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 8", "A20230054229", "1", 1⟩, ⟨"§ 10, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 11, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 16, stk. 1", "A20230054229", "20 a", 1⟩, ⟨"§ 16, stk. 1", "A20230054229", "20 a", 2⟩, ⟨"§ 17, stk. 1", "A20230054229", "20 a", 3⟩, ⟨"§ 18, stk. 1", "A20230054229", "20 a", 4⟩, ⟨"§ 22, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 22, stk. 2", "A20230054229", "12", 0⟩, ⟨"§ 22, stk. 2", "A20230054229", "13", 0⟩, ⟨"§ 23, stk. 1", "A20230054229", "1", 1⟩, ⟨"§ 23, stk. 1", "A20230054229", "18", 2⟩, ⟨"§ 23, stk. 2", "A20230054229", "18 a", 1⟩, ⟨"§ 24", "A20230054229", "9", 2⟩, ⟨"§ 24", "A20230054229", "9", 3⟩, ⟨"§ 24", "A20230054229", "18", 2⟩, ⟨"§ 25", "A20230054229", "9", 2⟩, ⟨"§ 25", "A20230054229", "9", 4⟩, ⟨"§ 25", "A20230054229", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20230054229", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20230054229", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20230054229", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20230054229", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20230054229", "20 a", 5⟩, ⟨"Indledning (hjemmel)", "A20230054229", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20230054229", "22", 5⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5", "A20250129429", "78", 2⟩, ⟨"§ 23, stk. 3", "A20250129429", "152", 0⟩, ⟨"§ 23, stk. 3", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "83", 0⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 13⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250052105
