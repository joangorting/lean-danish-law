import DkLaw.Basic
import DkLaw.D.A20230109329

namespace DkLaw.C.B20210265905
open DkLaw

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230109329", "41", 1⟩, ⟨"§ 1, stk. 1", "A20230109329", "39", 1⟩, ⟨"§ 1, stk. 3", "A20230109329", "40", 1⟩, ⟨"§ 2, stk. 1", "A20230109329", "43", 1⟩, ⟨"§ 2, stk. 2", "A20230109329", "43", 1⟩, ⟨"§ 2, stk. 3", "A20230109329", "43", 1⟩, ⟨"§ 2, stk. 4", "A20230109329", "43", 1⟩, ⟨"§ 2, stk. 6", "A20230109329", "43", 1⟩, ⟨"§ 2, stk. 7", "A20230109329", "43", 1⟩, ⟨"§ 3, stk. 1", "A20230109329", "43", 1⟩, ⟨"§ 4, stk. 1", "A20230109329", "44", 1⟩, ⟨"§ 4, stk. 2", "A20230109329", "44", 1⟩, ⟨"§ 5, stk. 1", "A20230109329", "45", 1⟩, ⟨"§ 7, stk. 2", "A20230109329", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20230109329", "42", 4⟩, ⟨"Indledning (hjemmel)", "A20230109329", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20230109329", "44", 2⟩, ⟨"Indledning (hjemmel)", "A20230109329", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20230109329", "79", 0⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

end DkLaw.C.B20210265905
