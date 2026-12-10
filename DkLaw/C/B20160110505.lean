import DkLaw.Basic
import DkLaw.D.A20230069029
import DkLaw.D.A20240092729

namespace DkLaw.C.B20160110505
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230069029", "17", 1⟩, ⟨"§ 1, stk. 2", "A20230069029", "17", 2⟩, ⟨"§ 2, stk. 1", "A20230069029", "17", 3⟩, ⟨"§ 2, stk. 5", "A20230069029", "17", 3⟩, ⟨"§ 3, stk. 1", "A20230069029", "17", 3⟩, ⟨"§ 3, stk. 1", "A20230069029", "18", 0⟩, ⟨"§ 3, stk. 1", "A20230069029", "21", 0⟩, ⟨"§ 4, stk. 3", "A20230069029", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "17", 5⟩, ⟨"Indledning (hjemmel)", "A20230069029", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "46", 2⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240092729", "19 b", 1⟩, ⟨"§ 1, stk. 1", "A20240092729", "19 b", 3⟩, ⟨"§ 2, stk. 1", "A20240092729", "19 b", 4⟩, ⟨"§ 2, stk. 5", "A20240092729", "19 b", 4⟩, ⟨"§ 3, stk. 1", "A20240092729", "19 b", 4⟩, ⟨"§ 3, stk. 1", "A20240092729", "19 c", 0⟩, ⟨"§ 3, stk. 1", "A20240092729", "19 f", 0⟩, ⟨"§ 4, stk. 3", "A20240092729", "19 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "19 b", 6⟩, ⟨"Indledning (hjemmel)", "A20240092729", "71", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20160110505
