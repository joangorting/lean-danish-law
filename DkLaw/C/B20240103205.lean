import DkLaw.Basic
import DkLaw.D.A20250110729
import DkLaw.D.A20250116529

namespace DkLaw.C.B20240103205
open DkLaw

def extRefs_A20250110729_0 : List ExtParaRef := [⟨"§ 1", "A20250110729", "2 a", 1⟩, ⟨"§ 1", "A20250110729", "2 b", 1⟩, ⟨"§ 1", "A20250110729", "2 b", 2⟩, ⟨"§ 1", "A20250110729", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20250110729", "5 a", 3⟩]
def expectedExtFaults_A20250110729_0 : List ParaFault := []
theorem ext_verified_A20250110729_0 : checkExtParaRefsTo DkLaw.D.A20250110729.law extRefs_A20250110729_0 = expectedExtFaults_A20250110729_0 := by decide +kernel

def extRefs_A20250116529_0 : List ExtParaRef := [⟨"§ 1", "A20250116529", "7 d", 1⟩, ⟨"§ 1", "A20250116529", "10 b", 1⟩, ⟨"§ 1", "A20250116529", "10 b", 3⟩, ⟨"§ 1", "A20250116529", "10 c", 1⟩, ⟨"§ 1", "A20250116529", "10 c", 2⟩, ⟨"§ 1", "A20250116529", "11 d", 1⟩, ⟨"§ 1", "A20250116529", "11 d", 3⟩, ⟨"§ 2, stk. 1", "A20250116529", "2", 1⟩, ⟨"§ 2, stk. 2", "A20250116529", "2", 2⟩, ⟨"§ 3", "A20250116529", "3", 1⟩, ⟨"§ 4", "A20250116529", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250116529", "12 a", 3⟩]
def expectedExtFaults_A20250116529_0 : List ParaFault := []
theorem ext_verified_A20250116529_0 : checkExtParaRefsTo DkLaw.D.A20250116529.law extRefs_A20250116529_0 = expectedExtFaults_A20250116529_0 := by decide +kernel

end DkLaw.C.B20240103205
