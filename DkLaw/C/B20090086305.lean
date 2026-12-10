import DkLaw.Basic
import DkLaw.D.A20230104129

namespace DkLaw.C.B20090086305
open DkLaw

def extRefs_A20230104129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230104129", "2", 0⟩, ⟨"§ 6, stk. 2", "A20230104129", "13", 2⟩, ⟨"§ 9, stk. 2", "A20230104129", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20230104129", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20230104129", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20230104129", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20230104129", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20230104129", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20230104129", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20230104129", "18", 2⟩]
def expectedExtFaults_A20230104129_0 : List ParaFault := []
theorem ext_verified_A20230104129_0 : checkExtParaRefsTo DkLaw.D.A20230104129.law extRefs_A20230104129_0 = expectedExtFaults_A20230104129_0 := by decide +kernel

end DkLaw.C.B20090086305
