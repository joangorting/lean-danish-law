import DkLaw.Basic
import DkLaw.D.A20230109329

namespace DkLaw.C.B20140114605
open DkLaw

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230109329", "75 h", 0⟩, ⟨"§ 2", "A20230109329", "75 j", 0⟩, ⟨"§ 2", "A20230109329", "65", 0⟩, ⟨"§ 2", "A20230109329", "71", 0⟩, ⟨"§ 3, stk. 4", "A20230109329", "75 m", 0⟩, ⟨"§ 4", "A20230109329", "65", 0⟩, ⟨"§ 4", "A20230109329", "71", 0⟩, ⟨"§ 4", "A20230109329", "75 m", 0⟩, ⟨"Indledning (hjemmel)", "A20230109329", "75 j", 8⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

end DkLaw.C.B20140114605
