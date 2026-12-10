import DkLaw.Basic
import DkLaw.D.A20230104129
import DkLaw.D.A20240092729

namespace DkLaw.C.B20230006005
open DkLaw

def extRefs_A20230104129_0 : List ExtParaRef := [⟨"§ 1", "A20230104129", "4", 0⟩, ⟨"§ 2", "A20230104129", "4", 0⟩, ⟨"§ 3, stk. 1", "A20230104129", "5", 1⟩, ⟨"§ 4, stk. 1", "A20230104129", "5", 2⟩, ⟨"§ 4, stk. 1", "A20230104129", "5", 1⟩, ⟨"§ 4, stk. 2", "A20230104129", "5", 1⟩, ⟨"§ 4, stk. 3", "A20230104129", "5", 2⟩, ⟨"§ 6, stk. 1", "A20230104129", "5", 3⟩, ⟨"§ 8, stk. 1", "A20230104129", "6", 0⟩, ⟨"§ 9, stk. 1", "A20230104129", "7", 2⟩, ⟨"§ 9, stk. 1", "A20230104129", "5", 1⟩, ⟨"§ 9, stk. 3", "A20230104129", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20230104129", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20230104129", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20230104129", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20230104129", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20230104129", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20230104129", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20230104129", "18", 2⟩]
def expectedExtFaults_A20230104129_0 : List ParaFault := []
theorem ext_verified_A20230104129_0 : checkExtParaRefsTo DkLaw.D.A20230104129.law extRefs_A20230104129_0 = expectedExtFaults_A20230104129_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20230006005
