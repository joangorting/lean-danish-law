import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.B20160092405

namespace DkLaw.C.B20160084205
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 5", "A20240092729", "36", 1⟩, ⟨"§ 5", "A20240092729", "37", 1⟩, ⟨"§ 6, stk. 3", "A20240092729", "37", 6⟩, ⟨"§ 8", "A20240092729", "38 a", 0⟩, ⟨"§ 9, stk. 1", "A20240092729", "40", 2⟩, ⟨"§ 9, stk. 2", "A20240092729", "40", 0⟩, ⟨"§ 9, stk. 2", "A20240092729", "37 a", 1⟩, ⟨"§ 9, stk. 2", "A20240092729", "37 a", 3⟩, ⟨"§ 9, stk. 4", "A20240092729", "35", 11⟩, ⟨"§ 9, stk. 4", "A20240092729", "49", 3⟩, ⟨"§ 11, stk. 2", "A20240092729", "86", 0⟩, ⟨"§ 11, stk. 3", "A20240092729", "87", 7⟩, ⟨"Indledning (hjemmel)", "A20240092729", "35", 10⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 9⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 10⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_B20160092405_0 : List ExtParaRef := [⟨"§ 12", "B20160092405", "1", 1⟩, ⟨"§ 12", "B20160092405", "10", 1⟩]
def expectedExtFaults_B20160092405_0 : List ParaFault := [⟨"§ 12", "B20160092405 § 10", "missing_para"⟩]
theorem ext_verified_B20160092405_0 : checkExtParaRefsTo DkLaw.D.B20160092405.law extRefs_B20160092405_0 = expectedExtFaults_B20160092405_0 := by decide +kernel

end DkLaw.C.B20160084205
