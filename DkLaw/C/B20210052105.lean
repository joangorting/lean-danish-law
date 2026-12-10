import DkLaw.Basic
import DkLaw.D.A20230063929
import DkLaw.D.A20240092729

namespace DkLaw.C.B20210052105
open DkLaw

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 30, stk. 2", "A20230063929", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20230063929", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "6", 7⟩, ⟨"Indledning (hjemmel)", "A20230063929", "6 a", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩, ⟨"Indledning (hjemmel)", "A20230063929", "52", 2⟩, ⟨"Indledning (hjemmel)", "A20230063929", "54", 3⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 14, stk. 5", "A20240092729", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "71", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20210052105
