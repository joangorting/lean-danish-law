import DkLaw.Basic
import DkLaw.D.A20210006329

namespace DkLaw.C.B20250092705
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210006329", "21 a", 1⟩, ⟨"§ 7, stk. 1", "A20210006329", "20", 1⟩, ⟨"§ 8", "A20210006329", "20", 1⟩, ⟨"§ 9", "A20210006329", "20", 1⟩, ⟨"§ 10, stk. 1", "A20210006329", "21 a", 7⟩, ⟨"§ 11, stk. 1", "A20210006329", "21 c", 1⟩, ⟨"§ 11, stk. 2", "A20210006329", "21 a", 2⟩, ⟨"§ 11, stk. 2", "A20210006329", "21 c", 1⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21 a", 5⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21 a", 6⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21 a", 8⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21 c", 3⟩, ⟨"Indledning (hjemmel)", "A20210006329", "21 c", 4⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

end DkLaw.C.B20250092705
