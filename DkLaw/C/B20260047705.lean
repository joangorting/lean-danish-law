import DkLaw.Basic
import DkLaw.D.A20230054229
import DkLaw.D.A20240032729

namespace DkLaw.C.B20260047705
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20230054229", "21 c", 2⟩, ⟨"Indledning (hjemmel)", "A20230054229", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20230054229", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20230054229", "21", 5⟩, ⟨"Indledning (hjemmel)", "A20230054229", "21 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230054229", "21 c", 3⟩, ⟨"Indledning (hjemmel)", "A20230054229", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20230054229", "22 c", 1⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240032729", "6 g", 2⟩, ⟨"Indledning (hjemmel)", "A20240032729", "6 d", 3⟩, ⟨"Indledning (hjemmel)", "A20240032729", "6 d", 4⟩, ⟨"Indledning (hjemmel)", "A20240032729", "6 d", 5⟩, ⟨"Indledning (hjemmel)", "A20240032729", "6 e", 2⟩, ⟨"Indledning (hjemmel)", "A20240032729", "6 g", 3⟩, ⟨"Indledning (hjemmel)", "A20240032729", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20240032729", "17 c", 1⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

end DkLaw.C.B20260047705
